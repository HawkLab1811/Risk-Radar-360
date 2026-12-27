<#
Risk Radar 360: creates the read-only API key that the app needs.

What it does
  1. Asks for an API client that has only the permission "API Client Management" (Read and Write).
  2. Reads which permissions your Falcon account can grant.
  3. Shows the list and asks for your approval.
  4. Creates one API client with these permissions and shows its secret once.
  5. Offers to delete the API client from step 1, and checks that it no longer works.

It runs only on this computer, talks only to the CrowdStrike API and saves nothing to disk.
Run it in Windows PowerShell 5.1 or PowerShell 7:   .\New-RiskRadarKey.ps1
#>
[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

# permission, area in the report, name in Support and resources > API clients and keys
$Wanted = @(
  @('alerts:read', 'Threats and alerts', 'Alerts: Read'),
  @('cases:read', 'Threats and alerts', 'Cases: Read'),
  @('spotlight-vulnerabilities:read', 'Exposure', 'Vulnerabilities: Read'),
  @('cloud-security-risks:read', 'Cloud', 'Cloud Security API Risks: Read'),
  @('cloud-security-assets:read', 'Cloud', 'Cloud Security API Assets: Read'),
  @('cloud-security-detections:read', 'Cloud', 'Cloud Security API Detections: Read'),
  @('cloud-security-policies:read', 'Cloud', 'Cloud Security Policies: Read'),
  @('kubernetes-protection:read', 'Cloud', 'Kubernetes Protection: Read'),
  @('falcon-container-image:read', 'Cloud', 'Falcon Container Image: Read'),
  @('saas-security:read', 'SaaS', 'SaaS Security (Falcon Shield): Read'),
  @('identity-graphql:write', 'Identity', 'Identity Protection GraphQL: Write'),
  @('identity-entities:read', 'Identity', 'Identity Protection Entities: Read'),
  @('identity-assessment:read', 'Identity', 'Identity Protection Assessment: Read'),
  @('devices:read', 'Protection settings', 'Hosts: Read'),
  @('prevention-policies:read', 'Protection settings', 'Prevention policies: Read'),
  @('response-policies:read', 'Protection settings', 'Response policies: Read'),
  @('device-control-policies:read', 'Protection settings', 'Device control policies: Read'),
  @('data-protection:read', 'Protection settings', 'Data Protection: Read'),
  @('correlation-rules:read', 'Protection settings', 'Correlation Rules: Read'),
  @('ngsiem-data-connections:read', 'Protection settings', 'NGSIEM Data Connections API: Read'),
  @('firewall-management:read', 'Firewall and custom rules', 'Firewall management: Read'),
  @('ioc:read', 'Firewall and custom rules', 'IOC Management: Read'),
  @('custom-ioa:read', 'Firewall and custom rules', 'Custom IOA rules: Read'),
  @('ml-exclusions:read', 'Firewall and custom rules', 'Machine Learning Exclusions: Read'),
  @('sensor-visibility-exclusions:read', 'Firewall and custom rules', 'Sensor Visibility Exclusions: Read'),
  @('self-service-ioa-exclusions:read', 'Firewall and custom rules', 'IOA Exclusions: Read'),
  @('aidr-events:read', 'AI agents (Guardian)', 'AIDR Read Agent Inventory: Read'),
  @('discover:read', 'Devices without Falcon', 'Assets: Read'),
  @('usermgmt:read', 'Falcon users', 'User management: Read'),
  @('falconx-actors:read', 'Threat intelligence', 'Actors (Falcon Intelligence): Read'),
  @('recon-monitoring-rules:read', 'Threat intelligence', 'Monitoring rules (Falcon Intelligence Recon): Read')
)
$Clouds = @(@('US-1', 'api.crowdstrike.com'), @('US-2', 'api.us-2.crowdstrike.com'), @('US-3', 'api.us-3.crowdstrike.com'), @('EU-1', 'api.eu-1.crowdstrike.com'))
$Clients = '/api-clients/entities/api-clients/v1'

function ConvertTo-Plain([Security.SecureString]$s) { (New-Object Net.NetworkCredential('', $s)).Password }

# The text of a failed call. Never prints a request, because it can hold a secret.
function Get-Why($e) {
    $code = 0
    if ($e.Exception.Response) { $code = [int]$e.Exception.Response.StatusCode }
    $text = ''
    if ($e.ErrorDetails -and $e.ErrorDetails.Message) {
        try { $text = (($e.ErrorDetails.Message | ConvertFrom-Json).errors | ForEach-Object { $_.message }) -join '; ' } catch { $text = '' }
    }
    if ($code -eq 0) { return $e.Exception.Message }
    return ("Falcon answered $code. $text").Trim()
}

function Get-Token([string]$base, [string]$id, [string]$secret) {
    (Invoke-RestMethod -Method Post -Uri "$base/oauth2/token" -ContentType 'application/x-www-form-urlencoded' -Body @{ client_id = $id; client_secret = $secret }).access_token
}

function Confirm-Step([string]$question) { (Read-Host "$question (type yes to continue)").Trim() -eq 'yes' }

Write-Host ''
Write-Host 'Risk Radar 360: create the API key' -ForegroundColor Cyan
Write-Host ''
Write-Host 'First create a temporary API client in Falcon: Support and resources > API clients and keys.'
Write-Host 'Give it only "API Client Management", Read and Write. This tool can delete it at the end.'
Write-Host ''
for ($i = 0; $i -lt $Clouds.Count; $i++) { Write-Host ("  {0}  {1}  {2}" -f ($i + 1), $Clouds[$i][0], $Clouds[$i][1]) }
$pick = 0
while ($pick -lt 1 -or $pick -gt $Clouds.Count) { [void][int]::TryParse((Read-Host 'Your Falcon cloud, 1 to 4'), [ref]$pick) }
$hostName = $Clouds[$pick - 1][1]
$base = "https://$hostName"
$adminId = ''
while ($adminId -notmatch '^[0-9a-fA-F]{32}$') { $adminId = (Read-Host 'Client ID of the temporary API client (32 characters)').Trim() }
$adminSecret = Read-Host 'Its secret (hidden)' -AsSecureString

try { $token = Get-Token $base $adminId (ConvertTo-Plain $adminSecret) }
catch { Write-Host "Falcon did not accept this API client. $(Get-Why $_)" -ForegroundColor Red; Write-Host 'Nothing was created.'; return }
$auth = @{ Authorization = "Bearer $token" }

try { $grant = @((Invoke-RestMethod -Method Get -Uri "$base/api-clients/entities/accessible-scopes/v1" -Headers $auth).resources | ForEach-Object { if ($_ -is [string]) { $_ } else { $_.id } }) }
catch { Write-Host "The permissions could not be read. $(Get-Why $_)" -ForegroundColor Red; Write-Host 'Check that the API client has "API Client Management", Read and Write. Nothing was created.'; return }

$yes = @($Wanted | Where-Object { $grant -contains $_[0] })
$no = @($Wanted | Where-Object { $grant -notcontains $_[0] })
if ($yes.Count -eq 0) { Write-Host 'Your account cannot grant any of the permissions. Nothing was created.' -ForegroundColor Red; return }

Write-Host ''
Write-Host "The new API key gets these $($yes.Count) permissions:" -ForegroundColor Cyan
foreach ($g in ($yes | Group-Object { $_[1] })) { Write-Host ("  {0,-26} {1}" -f $g.Name, (($g.Group | ForEach-Object { $_[2] }) -join ', ')) }
if ($yes | Where-Object { $_[0] -like '*:write' }) { Write-Host '  Write is needed for Identity Protection GraphQL, because CrowdStrike asks for it even for queries that only read.' -ForegroundColor Yellow }
if ($no.Count) {
    Write-Host 'Not available in your account, so the report skips them:'
    foreach ($g in ($no | Group-Object { $_[1] })) { Write-Host ("  {0,-26} {1}" -f $g.Name, (($g.Group | ForEach-Object { $_[2] }) -join ', ')) }
}
Write-Host ''
if (-not (Confirm-Step 'Create the API key with these permissions?')) { Write-Host 'Stopped. Nothing was created, and the temporary API client still exists.'; return }

$name = "Risk Radar 360 $(Get-Date -Format 'yyyy-MM-dd HH:mm')"
$json = @{ name = $name; description = 'Read access for the Falcon Foundry app Risk Radar 360'; scopes = @($yes | ForEach-Object { $_[0] }) } | ConvertTo-Json
try { $new = @((Invoke-RestMethod -Method Post -Uri "$base$Clients" -Headers $auth -ContentType 'application/json' -Body $json).resources)[0] }
catch { Write-Host "The API key could not be created. $(Get-Why $_)" -ForegroundColor Red; Write-Host 'The temporary API client still exists. Delete it in Falcon if you no longer need it.'; return }
$newId = if ($new.client_id) { $new.client_id } else { $new.id }
if (-not $newId -or -not $new.secret) { Write-Host "Falcon created '$name' but did not return its secret. Delete it in Falcon and try again." -ForegroundColor Red; return }

Write-Host ''
Write-Host "Created: $name" -ForegroundColor Green
Write-Host 'Enter these values in Falcon when you install Risk Radar 360. The secret is shown only now.'
Write-Host ''
Write-Host "  Name       Risk Radar"
Write-Host "  Base URL   $hostName"
Write-Host "  Client ID  $newId"
Write-Host "  Secret     $($new.secret)"
Write-Host ''
[void](Read-Host 'Copy the values now, then press Enter')

Write-Host ''
Write-Host "The temporary API client $adminId can create keys with any permission, so it should not stay."
if (Confirm-Step 'Delete it now?') {
    $gone = $false
    $why = ''
    try {
        [void](Invoke-RestMethod -Method Delete -Uri "$base$Clients`?ids=$adminId" -Headers $auth)
        for ($i = 0; $i -lt 6 -and -not $gone; $i++) {
            if ($i) { Start-Sleep -Seconds 5 }
            try { [void](Get-Token $base $adminId (ConvertTo-Plain $adminSecret)) }
            catch { $code = 0; if ($_.Exception.Response) { $code = [int]$_.Exception.Response.StatusCode }; if ($code -in 400, 401, 403) { $gone = $true } }
        }
        if (-not $gone) { $why = 'Falcon accepted the request, but the API client still works.' }
    } catch { $why = Get-Why $_ }
    if ($gone) { Write-Host 'Deleted. The temporary API client no longer works.' -ForegroundColor Green }
    else { Write-Host "It was not deleted. $why" -ForegroundColor Red; Write-Host "Delete the API client $adminId yourself in Support and resources > API clients and keys." -ForegroundColor Yellow }
} else { Write-Host "It still exists. Delete the API client $adminId in Support and resources > API clients and keys." -ForegroundColor Yellow }

$token = $null; $auth = $null; $adminSecret = $null; $new = $null
Write-Host ''
Write-Host 'Done. Clear or close this window after you have entered the secret in Falcon.'
