#!/bin/bash
# Risk Radar 360: creates the read-only API key that the app needs. For macOS and Linux.
# Uses only bash and curl, which are part of macOS. Nothing has to be installed.
#
# What it does
#   1. Asks for an API client that has only the permission "API Client Management" (Read and Write).
#   2. Reads which permissions your Falcon account can grant.
#   3. Shows the list and asks for your approval.
#   4. Creates one API client with these permissions and shows its secret once.
#   5. Offers to delete the API client from step 1, and checks that it no longer works.
#
# It runs only on this computer, talks only to the CrowdStrike API and saves nothing to disk.
# Run it in Terminal:   bash ~/Downloads/new-riskradar-key.sh
# Written for bash 3.2, the version in macOS.

# permission | area in the report | name in Support and resources > API clients and keys
wanted=(
  'alerts:read|Threats and alerts|Alerts: Read'
  'cases:read|Threats and alerts|Cases: Read'
  'spotlight-vulnerabilities:read|Exposure|Vulnerabilities: Read'
  'cloud-security-risks:read|Cloud|Cloud Security API Risks: Read'
  'cloud-security-assets:read|Cloud|Cloud Security API Assets: Read'
  'cloud-security-detections:read|Cloud|Cloud Security API Detections: Read'
  'cloud-security-policies:read|Cloud|Cloud Security Policies: Read'
  'kubernetes-protection:read|Cloud|Kubernetes Protection: Read'
  'falcon-container-image:read|Cloud|Falcon Container Image: Read'
  'saas-security:read|SaaS|SaaS Security (Falcon Shield): Read'
  'identity-graphql:write|Identity|Identity Protection GraphQL: Write'
  'identity-entities:read|Identity|Identity Protection Entities: Read'
  'identity-assessment:read|Identity|Identity Protection Assessment: Read'
  'devices:read|Protection settings|Hosts: Read'
  'prevention-policies:read|Protection settings|Prevention policies: Read'
  'response-policies:read|Protection settings|Response policies: Read'
  'device-control-policies:read|Protection settings|Device control policies: Read'
  'data-protection:read|Protection settings|Data Protection: Read'
  'correlation-rules:read|Protection settings|Correlation Rules: Read'
  'ngsiem-data-connections:read|Protection settings|NGSIEM Data Connections API: Read'
  'firewall-management:read|Firewall and custom rules|Firewall management: Read'
  'ioc:read|Firewall and custom rules|IOC Management: Read'
  'custom-ioa:read|Firewall and custom rules|Custom IOA rules: Read'
  'ml-exclusions:read|Firewall and custom rules|Machine Learning Exclusions: Read'
  'sensor-visibility-exclusions:read|Firewall and custom rules|Sensor Visibility Exclusions: Read'
  'self-service-ioa-exclusions:read|Firewall and custom rules|IOA Exclusions: Read'
  'aidr-events:read|AI agents (Guardian)|AIDR Read Agent Inventory: Read'
  'discover:read|Devices without Falcon|Assets: Read'
  'usermgmt:read|Falcon users|User management: Read'
  'falconx-actors:read|Threat intelligence|Actors (Falcon Intelligence): Read'
  'recon-monitoring-rules:read|Threat intelligence|Monitoring rules (Falcon Intelligence Recon): Read'
)
clouds=('US-1|api.crowdstrike.com' 'US-2|api.us-2.crowdstrike.com' 'US-3|api.us-3.crowdstrike.com' 'EU-1|api.eu-1.crowdstrike.com')
clients='/api-clients/entities/api-clients/v1'
nl=$'\n'
code='' body='' token='' base='' admin_id='' admin_secret=''

say()  { printf '%s\n' "$1"; }
red()  { printf '\033[31m%s\033[0m\n' "$1"; }
good() { printf '\033[32m%s\033[0m\n' "$1"; }
note() { printf '\033[33m%s\033[0m\n' "$1"; }

# A value inside a curl config file. Secrets go to curl through its input, so they never appear in the process list.
quoted() { printf '%s' "$1" | sed -e 's/\\/\\\\/g' -e 's/"/\\"/g' -e '1s/^/"/' -e '$s/$/"/'; }

# call <config lines>: sets code and body
call() {
  local out
  out=$(printf '%s\n' "$1" | curl -q -sS --proto '=https' --max-time 60 -w '\n%{http_code}' -K - 2>&1)
  code=${out##*"$nl"}
  body=${out%"$nl"*}
  case $code in [1-5][0-9][0-9]) ;; *) code=000 ;; esac
  case $code in 2*) return 0 ;; *) return 1 ;; esac
}
get_token() {
  call "url = \"$base/oauth2/token\"
data-urlencode = $(quoted "client_id=$admin_id")
data-urlencode = $(quoted "client_secret=$admin_secret")" || return 1
  token=$(field access_token)
  [ -n "$token" ]
}
# api <method> <path> [json]
api() {
  local c="url = \"$base$2\"
request = \"$1\"
header = $(quoted "Authorization: Bearer $token")"
  if [ -n "$3" ]; then
    c="$c
header = \"Content-Type: application/json\"
data = $(quoted "$3")"
  fi
  call "$c"
}
field() {
  printf '%s' "$body" | tr -d '\n' | grep -oE "\"$1\"[[:space:]]*:[[:space:]]*\"[^\"]*\"" | head -n 1 | sed -E -e 's/^"[^"]*"[[:space:]]*:[[:space:]]*"//' -e 's/"$//'
}
why() {
  if [ "$code" = 000 ]; then say "No answer from Falcon. $(printf '%s' "$body" | grep -v '^$' | tail -n 1)"; else say "Falcon answered $code. $(field message)"; fi
}
agree() {
  local a=''
  read -r -p "$1 (type yes to continue): " a || return 1
  [ "$(printf '%s' "$a" | tr -d '[:space:]')" = yes ]
}
# show <rows>: one line for each area. The rows are in the order of the areas.
show() {
  local row rest area last='' line=''
  for row in "$@"; do
    rest=${row#*|}; area=${rest%%|*}
    if [ "$area" = "$last" ]; then line="$line, ${rest#*|}"
    else
      [ -n "$last" ] && printf '  %-26s %s\n' "$last" "$line"
      last=$area; line=${rest#*|}
    fi
  done
  printf '  %-26s %s\n' "$last" "$line"
}

main() {
  local i pick='' host row scope scopes='' write=0 grant name json new_id new_secret gone=0 reason=''
  local yes no
  yes=(); no=()
  say ''
  say 'Risk Radar 360: create the API key'
  say ''
  say 'First create a temporary API client in Falcon: Support and resources > API clients and keys.'
  say 'Give it only "API Client Management", Read and Write. This tool can delete it at the end.'
  say ''
  for i in 0 1 2 3; do printf '  %s  %s  %s\n' "$((i + 1))" "${clouds[$i]%%|*}" "${clouds[$i]#*|}"; done
  while :; do
    read -r -p 'Your Falcon cloud, 1 to 4: ' pick || return 1
    case $pick in [1-4]) break ;; esac
  done
  host=${clouds[$((pick - 1))]#*|}
  base="https://$host"
  while :; do
    read -r -p 'Client ID of the temporary API client (32 characters): ' admin_id || return 1
    admin_id=$(printf '%s' "$admin_id" | tr -d '[:space:]')
    if printf '%s' "$admin_id" | grep -qE '^[0-9a-fA-F]{32}$'; then break; fi
  done
  read -r -s -p 'Its secret (hidden): ' admin_secret || return 1
  say ''

  if ! get_token; then red "Falcon did not accept this API client. $(why)"; say 'Nothing was created.'; return 1; fi
  if ! api GET /api-clients/entities/accessible-scopes/v1; then
    red "The permissions could not be read. $(why)"
    say 'Check that the API client has "API Client Management", Read and Write. Nothing was created.'
    return 1
  fi
  grant=" $(printf '%s' "$body" | grep -oE '"[a-z0-9-]+:(read|write)"' | tr -d '"' | tr '\n' ' ') "
  for row in "${wanted[@]}"; do
    scope=${row%%|*}
    case $grant in
      *" $scope "*)
        yes[${#yes[@]}]=$row
        scopes="$scopes,\"$scope\""
        case $scope in *:write) write=1 ;; esac ;;
      *) no[${#no[@]}]=$row ;;
    esac
  done
  if [ ${#yes[@]} -eq 0 ]; then red 'Your account cannot grant any of the permissions. Nothing was created.'; return 1; fi

  say ''
  say "The new API key gets these ${#yes[@]} permissions:"
  show "${yes[@]}"
  if [ $write -eq 1 ]; then note '  Write is needed for Identity Protection GraphQL, because CrowdStrike asks for it even for queries that only read.'; fi
  if [ ${#no[@]} -gt 0 ]; then say 'Not available in your account, so the report skips them:'; show "${no[@]}"; fi
  say ''
  if ! agree 'Create the API key with these permissions?'; then say 'Stopped. Nothing was created, and the temporary API client still exists.'; return 0; fi

  name="Risk Radar 360 $(date '+%Y-%m-%d %H:%M')"
  json="{\"name\":\"$name\",\"description\":\"Read access for the Falcon Foundry app Risk Radar 360\",\"scopes\":[${scopes#,}]}"
  if ! api POST "$clients" "$json"; then
    red "The API key could not be created. $(why)"
    say 'The temporary API client still exists. Delete it in Falcon if you no longer need it.'
    return 1
  fi
  new_id=$(field client_id)
  if [ -z "$new_id" ]; then new_id=$(field id); fi
  new_secret=$(field secret)
  body=''
  if [ -z "$new_id" ] || [ -z "$new_secret" ]; then red "Falcon created '$name' but did not return its secret. Delete it in Falcon and try again."; return 1; fi

  say ''
  good "Created: $name"
  say 'Enter these values in Falcon when you install Risk Radar 360. The secret is shown only now.'
  say ''
  say '  Name       Risk Radar'
  say "  Base URL   $host"
  say "  Client ID  $new_id"
  say "  Secret     $new_secret"
  say ''
  read -r -p 'Copy the values now, then press Enter: ' i

  say ''
  say "The temporary API client $admin_id can create keys with any permission, so it should not stay."
  if agree 'Delete it now?'; then
    if api DELETE "$clients?ids=$admin_id"; then
      for i in 0 1 2 3 4 5; do
        if [ "$i" -gt 0 ]; then sleep 5; fi
        if ! get_token; then case $code in 400|401|403) gone=1; break ;; esac; fi
      done
      reason='Falcon accepted the request, but it could not be confirmed that the API client no longer works.'
    else
      reason="It was not deleted. $(why)"
    fi
    if [ $gone -eq 1 ]; then good 'Deleted. The temporary API client no longer works.'
    else
      red "$reason"
      note "Check the API client $admin_id in Support and resources > API clients and keys, and delete it there."
    fi
  else
    note "It still exists. Delete the API client $admin_id in Support and resources > API clients and keys."
  fi
  token='' admin_secret='' new_secret='' body=''
  say ''
  say 'Done. Clear or close this window after you have entered the secret in Falcon.'
}

main
