<p align="center"><img src="images/logo.png" width="110" alt="Risk Radar 360 logo"></p>

<h1 align="center">Risk Radar 360</h1>

<p align="center"><strong>Thousands of findings. A few real ways in. Three changes to make first.</strong><br>A Falcon Foundry app that shows how an attacker could connect your findings, and what stops them.</p>

![Risk Radar 360 in 30 seconds: it reads 11 areas, connects the findings, AI agents attack and defend, and the report shows what to fix first](images/demo.gif)

![Risk Radar 360 overview: 1,894 findings become 4 attack paths and 3 changes to make first](images/overview.png)

<sub>All screenshots use invented data.</sub>

## What it does

An alert on a laptop. A domain administrator who signs in there. A flaw that attackers already use. Each one looks like just another line in a list. Together they are a way to your whole domain.

Risk Radar 360 reads your Falcon data, connects these findings, and turns them into one report that a CISO can read and a security team can act on. You choose how deep it goes: a quick report, or a deep analysis in which AI agents attack, defend and judge.

- **Attack paths built on evidence.** Every step of a path is checked against your Falcon data. What the data does not show is marked "not proven".
- **Deep analysis.** Attack agents look for more ways in, a defence agent looks for what stops them, a challenger tries to get around the defence, and a judge rejects what does not hold.
- **Three changes to make first.** Each one shows how many paths or findings it closes, and which team owns it.
- **Try a fix before you make it.** Select a fix and watch the paths go dark. It is a simulation and changes nothing in Falcon.
- **AI that gets checked.** Statements that cite missing evidence, or numbers that are not in it, are removed and listed.
- **Progress you can follow.** See what is new, what is closed, what came back, and how long each finding has been open.
- **Ready to share.** Download a designed PDF, or let the app create reports on a schedule.

![Fix simulation: two of three attack paths are closed](images/simulate-a-fix.png)

![Deep analysis: attack agents, a defender, a challenger and a judge work on the same paths](images/deep-analysis.png)

### Quick report or deep analysis

| | Quick report | Deep analysis |
|---|---|---|
| **Who finds the paths** | Code | Code and AI agents, checked by code |
| **Time after the data is collected** | About 1 minute | About 4 to 8 minutes |
| **Charlotte AI credits** | About 0.3 | About 2 |
| **Good for** | A regular weekly report | A thorough review before a decision |

<sub>Credits measured in a small environment. A large one uses more. You see an estimate for both before you choose.</sub>

### Eleven areas, one picture

Threats and alerts · Exposure (ExPRT) · Cloud · SaaS · Identity · Protection settings · Firewall, IOCs, custom IOAs and exclusions · AI agents (Guardian) · Devices without Falcon · Falcon users · Threat intelligence

The report uses the Falcon modules you have. A missing module does not stop the report. It is shown as a gap, never as a clean result.

### Your API key, your control

The app reads Falcon with an API key that you create, so you decide what it can see. The key stays inside your Falcon tenant.

| | |
|---|---|
| **Where you enter it** | In Falcon's own installation form |
| **Who keeps it** | Falcon. CrowdStrike states that Falcon Foundry asks for these credentials during the installation and [stores them securely](https://www.crowdstrike.com/en-us/resources/tech-hub/ng-siem/dive-into-falcon-foundry-functions-with-python/). |
| **What the app gets** | Only the answers to its reads. Its code does not receive the secret. |
| **Where it is not** | Not in this repository, the app package, the reports or the PDF, and not in anything that is sent to the AI |
| **How you stop it** | Delete the API client in Falcon. The app can then no longer read anything. |

## Requirements

| What | Details |
|---|---|
| **Falcon subscription** | One that lets you install Foundry apps: Falcon Insight, Falcon Next-Gen SIEM, Falcon Foundry or Charlotte Agentic SOAR. Other modules are optional, and each one adds its area to the report. |
| **Charlotte AI credits** | Needed for the AI analysis. **A quick report uses about 0.3 to 0.7 credits, a deep analysis about 2 to 4.** The app shows an estimate and asks for your approval before it uses any. |
| **AI models** | Claude Sonnet 5.5 and Claude Opus 5.5 must be available in your Charlotte AI. If one is missing, the import can fail. |
| **API key** | A Falcon API client with read permissions, see [step 2](#2-create-the-api-key) |
| **Role to install** | Falcon Administrator |
| **Role to use the app** | Falcon Administrator or **Risk Radar 360 Reader** |

No servers and no connections to other products are needed.

### Foundry limits: you will barely notice this app

| Base Foundry allowance | What Risk Radar 360 uses |
|---|---|
| **10,000 action executions a month** | 15 for a quick report, 27 for a deep analysis. A weekly deep analysis with the schedule uses fewer than 300 a month, about 3%. |
| **1 GB of collection storage** | About 16 MB for the last 52 reports of a large environment, less than 2%. |

<sub>Our estimate, counting each workflow step as one execution. Other Foundry apps in your account may share the same allowance. CrowdStrike no longer limits the number of installed apps. Subscriptions and limits as published by CrowdStrike in December 2026: [subscriptions](https://github.com/CrowdStrike/foundry-sample-charlotte-toolkit/blob/main/app_docs/README.md#prerequisites), [limits](https://github.com/CrowdStrike/foundry-tutorial-quickstart#prerequisites).</sub>

## Installation

**Download → API key → Import → Release → Install → First report**

### 1. Download the app

Download **[risk-radar-360.tar.gz](https://github.com/HawkLab1811/Risk-Radar-360/raw/main/risk-radar-360.tar.gz)**. Do not unpack or edit it.

> [!IMPORTANT]
> Do not use **Code > Download ZIP** for the import. That file holds the whole repository, and Falcon then reports that the manifest is missing.

### 2. Create the API key

**Option A: with the tool (recommended).** It finds the permissions that your account can grant, so you do not have to select them yourself.

1. In Falcon, open **Support and resources > API clients and keys**. Create a **temporary** API client that has only **API Client Management**, Read and Write. Do not use a key that something else needs, because the tool offers to delete it.
2. Download the tool for your computer: open the link and select **Download raw file**.

   **Windows:** [New-RiskRadarKey.ps1](https://github.com/HawkLab1811/Risk-Radar-360/blob/main/New-RiskRadarKey.ps1). Open PowerShell in the download folder and run:

   ```powershell
   Set-ExecutionPolicy -Scope Process RemoteSigned
   Unblock-File .\New-RiskRadarKey.ps1
   .\New-RiskRadarKey.ps1
   ```

   The first line applies only to this PowerShell window.

   **macOS:** [new-riskradar-key.sh](https://github.com/HawkLab1811/Risk-Radar-360/blob/main/new-riskradar-key.sh). Open Terminal and run:

   ```bash
   bash ~/Downloads/new-riskradar-key.sh
   ```

   Nothing has to be installed. It also works on Linux.
3. Review the list of permissions and approve it. The tool creates the key and shows its secret once.
4. Let the tool delete the temporary API client. It checks that the client no longer works.

The tool runs on your computer, talks only to the CrowdStrike API and saves nothing to disk. It is a readable script, so you can check it first.

**Option B: by hand.** Create an API client with the permissions below. Leave out the ones you do not see. The app skips what the key cannot read.

<details>
<summary>All permissions</summary>

| Area | Permissions |
|---|---|
| **Threats and alerts** | Alerts: Read<br>Cases: Read |
| **Exposure** | Vulnerabilities: Read |
| **Cloud** | Cloud Security API Risks: Read<br>Cloud Security API Assets: Read<br>Cloud Security API Detections: Read<br>Cloud Security Policies: Read<br>Kubernetes Protection: Read<br>Falcon Container Image: Read |
| **SaaS** | SaaS Security (Falcon Shield): Read |
| **Identity** | Identity Protection GraphQL: Write<br>Identity Protection Entities: Read<br>Identity Protection Assessment: Read |
| **Protection settings** | Hosts: Read<br>Prevention policies: Read<br>Response policies: Read<br>Device control policies: Read<br>Data Protection: Read<br>Correlation Rules: Read<br>NGSIEM Data Connections API: Read |
| **Firewall and custom rules** | Firewall management: Read<br>IOC Management: Read<br>Custom IOA rules: Read<br>Machine Learning Exclusions: Read<br>Sensor Visibility Exclusions: Read<br>IOA Exclusions: Read |
| **AI agents (Guardian)** | AIDR Read Agent Inventory: Read |
| **Devices without Falcon** | Assets: Read |
| **Falcon users** | User management: Read |
| **Threat intelligence** | Actors (Falcon Intelligence): Read<br>Monitoring rules (Falcon Intelligence Recon): Read |

Every permission is Read, except **Identity Protection GraphQL: Write**. CrowdStrike requires Write there even for queries that only read. The app sends no command that changes anything. Without this permission, the report has no identity section.

</details>

### 3. Import and release it

1. In the Falcon console, open **Foundry > App manager** and select **Import app**.
2. Select **Upload file** and choose the `.tar.gz` file. Keep the name **Risk Radar 360** and select **Import**.
3. Wait for the message that the deployment is complete.
4. Open the menu (three dots) of the new deployment and select **Release**. For the change type, select **Major**, and enter a note such as `First release of Risk Radar 360`.

### 4. Install it and enter the key

1. Open **Foundry > App catalog**, select **Risk Radar 360** and then **Install now**.
2. Enter the API key:

   | Field | What to enter |
   |---|---|
   | **Name** | Any name, for example `Risk Radar` |
   | **Base URL** | The API address of your Falcon cloud. `api.crowdstrike.com` is US-1. |
   | **Client ID** and **Secret** | From the key you created in step 2 |

3. Select **Save and install**.

### 5. Check the connection and create your first report

1. When the installation is complete, select **Open app**.
2. Select **Connection > Check connection**. The table shows which areas the key can read, and which permission is missing for the others. The check uses no credits.

   ![Connection screen: connected areas, and the permission that is missing for the others](images/connection.png)

3. Optional, but worth a minute: select **Organisation** and enter your industry, country and most important systems. The report then puts what matters to you first.
4. Select **Create report now** and watch the radar work.
5. Compare the credit estimates and select **Create quick report** or **Start deep analysis**.
6. Your report opens by itself. Start with **Overview**, then go to **Attack paths**.

![Live progress: the radar points at the area that is read now](images/live-progress.png)

You can stop a report at any time with **Cancel report**.

### 6. Give others access

Assign the role **Risk Radar 360 Reader** to people who are not Falcon Administrators. Everyone with this role can also create reports, change the schedule and accept risks.

## Good to know

- **It changes nothing in your environment.** The app reads and reports. It does not contain devices, change policies or fix findings.
- **You can change the key at any time.** Edit its permissions in Falcon and check the connection again. To enter another key, open **Foundry > App catalog > Risk Radar 360** and select **Modify settings** in its menu. The reports stay.
- **Use the key only for this app.** Falcon Administrators and App Developers manage the app and its connection, so give these roles only to people you trust with the data that the key can read.
- **Your data stays in Falcon.** Reports are stored in the app inside your tenant, and the analysis runs on a Falcon AI agent.
- **Scheduled reports do not ask for approval.** The schedule is off by default. When it is on, each report uses credits by itself.
- **An attack path is not an attack.** It shows what an attacker could connect. Review the conclusions before you act.

## Update to a new version

An imported app does not update itself. Uninstall and delete the old copy, then import the new package. **This deletes the stored reports**, so download the PDFs you want to keep first.

## Troubleshooting

| Problem | What to do |
|---|---|
| The import fails because the manifest is missing | You uploaded the ZIP of the repository, or a file that was unpacked. Use the `.tar.gz` file from step 1. |
| The import fails with "include only auth scopes permitted for your CID" | The package is older than version 7. Download the current one. |
| Falcon does not accept the API key | Check the client ID, the secret and the Base URL under **Modify settings**. |
| An area is not connected | Select **Connection** to see the missing permission. If you cannot select it in Falcon, the module is probably not part of your subscription. |
| The import is refused because of the name | An older copy exists. Remove it first, see [Update to a new version](#update-to-a-new-version). |
| The app is not in the App catalog | The deployment was not released. Repeat the release in step 3. |
| The logo is missing in the catalog | An import may not include it. Upload `images/logo.png` in the app's catalog details. |
| The import fails with a message about an AI model | Your Charlotte AI does not offer Claude Sonnet 5.5 or Claude Opus 5.5 yet. |
| The page stays white right after an install or update | The first opening can take up to a minute. Wait, then reload the page. |
| The report has no AI analysis | Check that Charlotte AI is active and has credits, then create the report again. |
| An area shows "No data" or "Not available" | The key has no permission for it, or the module is not licensed, not connected or has no data. See **Connection** and **Coverage and data**. |

The full guide is in the app's documentation in Falcon.

---

<sub>Risk Radar 360 is an independent project. It is not a CrowdStrike product and CrowdStrike does not support it. CrowdStrike, Falcon and Charlotte AI are trademarks of CrowdStrike, Inc.</sub>
