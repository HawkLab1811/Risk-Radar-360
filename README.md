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
- **Ready to share.** Download a designed PDF, or copy any part of the report into Slack, Teams, WhatsApp or an email. Tick several parts, and they become one message.
- **Reports on a schedule.** Every day, every week, every 2 weeks or every 4 weeks.

![Fix simulation: two of three attack paths are closed](images/simulate-a-fix.png)

![Deep analysis: attack agents, a defender, a challenger and a judge work on the same paths](images/deep-analysis.png)

![Selected events, copied as one message for a chat](images/copy-to-chat.png)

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

### It connects itself, and you approve first

You do not have to build an API key with 31 permissions. You give the app a temporary setup key once. The app finds the permissions that your account has, shows them to you, and creates its own key after you approve. Then it deletes the setup key.

| | |
|---|---|
| **What the key can do** | Read the areas of the report. One permission is Write, because [CrowdStrike requires it](https://www.crowdstrike.com/en-us/resources/tech-hub/ng-siem/working-with-graphql-apis-in-falcon-foundry/) even for identity queries that only read. |
| **Where it is kept** | Inside your Falcon tenant, in a separate storage of the app that only its administrators can open |
| **Where it is not** | Not in this repository, the app package, the reports, the PDF or the log, and not in anything that is sent to the AI |
| **The setup key** | Used once, not stored, and deleted after the connection. The app tells you if the deletion could not be confirmed. |
| **How you stop it** | Select **Disconnect** in the app, or delete the API client in Falcon |

![The permissions that you approve before the app creates its key](images/approve-key.png)

## Requirements

| What | Details |
|---|---|
| **Falcon subscription** | One that lets you install Foundry apps: Falcon Insight, Falcon Next-Gen SIEM, Falcon Foundry or Charlotte Agentic SOAR. Other modules are optional, and each one adds its area to the report. |
| **Charlotte AI credits** | Needed for the AI analysis. **A quick report uses about 0.3 to 0.7 credits, a deep analysis about 2 to 4.** The app shows an estimate and asks for your approval before it uses any. |
| **AI models** | Claude Sonnet 5.5 and Claude Opus 5.5 must be available in your Charlotte AI. If one is missing, the import can fail. |
| **Temporary setup key** | A Falcon API client with only **API Client Management**, Read and Write, see [step 4](#4-connect-it-to-falcon) |
| **Role to install and connect** | Falcon Administrator |
| **Role to use the app** | Falcon Administrator or **Risk Radar 360 Reader** |

No servers and no connections to other products are needed.

### Foundry limits: you will barely notice this app

| Base Foundry allowance | What Risk Radar 360 uses |
|---|---|
| **10,000 action executions a month** | About 16 for a quick report, 28 for a deep analysis. A weekly deep analysis with the schedule uses fewer than 300 a month, about 3%. |
| **1 GB of collection storage** | About 16 MB for the last 52 reports of a large environment, less than 2%. |

<sub>Our estimate, counting each workflow step as one execution. Other Foundry apps in your account may share the same allowance. CrowdStrike no longer limits the number of installed apps. Subscriptions and limits as published by CrowdStrike in December 2026: [subscriptions](https://github.com/CrowdStrike/foundry-sample-charlotte-toolkit/blob/main/app_docs/README.md#prerequisites), [limits](https://github.com/CrowdStrike/foundry-tutorial-quickstart#prerequisites).</sub>

## Installation

**Download → Import → Release → Install → Connect → First report**

### 1. Download the app

Download **[risk-radar-360.tar.gz](https://github.com/HawkLab1811/Risk-Radar-360/raw/main/risk-radar-360.tar.gz)**. Do not unpack or edit it.

> [!IMPORTANT]
> Do not use **Code > Download ZIP** for the import. That file holds the whole repository, and Falcon then reports that the manifest is missing.

### 2. Import and release it

1. In the Falcon console, open **Foundry > App manager** and select **Import app**.
2. Select **Upload file** and choose the `.tar.gz` file. Keep the name **Risk Radar 360** and select **Import**.
3. Wait for the message that the deployment is complete.
4. Open the menu (three dots) of the new deployment and select **Release**. For the change type, select **Major**, and enter a note such as `First release of Risk Radar 360`.

### 3. Install it

1. Open **Foundry > App catalog**, select **Risk Radar 360** and then **Install now**.
2. Confirm the installation. There is no key or address to enter here.
3. When the installation is complete, select **Open app**. The first opening can take up to a minute.

### 4. Connect it to Falcon

The app guides you through this in three steps, and you approve the permissions before anything is created.

1. **Open Client Management.** In the app, select the red button **Open Client Management**. The page opens in a new tab. There, select **Create API client**.

   <sub>You can also open it from the Falcon menu: Support and resources > Client Management (called **API clients and keys** in some accounts).</sub>
2. **Create a temporary key.** Enter a name, for example `Risk Radar setup`. In the list, search for **API Client Management** and select **Read** and **Write**. Select nothing else. Then select **Create**.

   > **Warning:** Make a new key for this. The app deletes it at the end, so never use a key that something else needs.

3. **Paste it into the app.** Copy the client ID and the secret. Falcon shows the secret only once. Go back to the app, paste both and select **Continue**.

   ![The setup page: three steps with a button that opens Client Management, and the form for the key](images/connect-setup-key.png)

4. Review the permissions and select **Create key and connect**.
5. Keep the page open. Falcon needs a short time to activate a new key in all its services. The app shows the progress, which can take up to 3 minutes.
6. The table shows which areas are connected. The app skips an area that is not part of your subscription.

   ![Connection screen: connected areas, and the permission that is missing for the others](images/connection.png)

<details>
<summary>All permissions that the app can ask for</summary>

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

Every permission is Read, except **Identity Protection GraphQL: Write**. CrowdStrike requires Write there even for queries that only read. The app sends no command that changes anything. If you do not want this permission, remove it from the API client in Falcon after the connection. The report then has no identity section.

</details>

### 5. Create your first report

1. Optional, but worth a minute: select **Organisation** and enter your industry, country and most important systems. The report then puts what matters to you first.
2. Select **Create report now** and watch the radar work.
3. Compare the credit estimates and select **Create quick report** or **Start deep analysis**.
4. Your report opens by itself. Start with **Overview**, then go to **Attack paths**.

![Live progress: the radar points at the area that is read now](images/live-progress.png)

You can stop a report at any time with **Cancel report**.

### 6. Give others access

Assign the role **Risk Radar 360 Reader** to people who are not Falcon Administrators. Everyone with this role can also create reports, change the schedule and accept risks. They cannot connect or disconnect the app, or open its key.

## Good to know

- **It changes nothing in your environment.** The app reads and reports. It does not contain devices, change policies or fix findings.
- **Bought a new Falcon module, or want a fresh key?** Select **Connection > Connect again** and use a new temporary setup key. The app replaces its key and deletes the earlier one. The reports stay.
- **Know who can reach the key.** Its secret is stored as data of the app. Falcon Administrators, people with the role **Risk Radar 360 Administrator**, people who can change the code of the app, and API clients with the **Custom Storage** permission can reach it. Give these rights only to people and systems you trust.
- **Your data stays in Falcon.** Reports are stored in the app inside your tenant, and the analysis runs on a Falcon AI agent.
- **Copied text is not protected.** It holds names of devices, accounts and weaknesses. Paste it only where everybody may see them.
- **Scheduled reports do not ask for approval.** The schedule is off by default. When it is on, each report uses credits by itself.
- **An attack path is not an attack.** It shows what an attacker could connect. Review the conclusions before you act.

## Update to a new version

An imported app does not update itself. To change to a new version:

1. Download the PDFs you want to keep. **The next steps delete the stored reports.**
2. From version 8 on, select **Connection > Disconnect** and enter a temporary setup key, so that the key of the app is deleted in Falcon too.
3. Uninstall and delete the old copy, import the new package, and connect it again.

If you come from version 7, also delete the API client that you made for it. Version 8 does not use it.

## Troubleshooting

| Problem | What to do |
|---|---|
| The import fails because the manifest is missing | You uploaded the ZIP of the repository, or a file that was unpacked. Use the `.tar.gz` file from step 1. |
| The import fails with "include only auth scopes permitted for your CID" | The package is older than version 7. Download the current one. |
| **Open Client Management** opens no tab | Your browser blocks it. Allow pop-ups for Falcon, or open **Support and resources > Client Management** from the Falcon menu. |
| Falcon does not accept the setup key | Check the client ID and the secret. The key needs **API Client Management**, Read and Write. |
| "Falcon is still activating the new key" | Wait a few minutes, then select **Connection > Check again**. |
| "Falcon no longer accepts the key of the app" | Somebody deleted the API client. Select **Connection > Connect again**. |
| "Only a Falcon Administrator can connect or disconnect the app" | Ask an administrator to connect it. Everyone with access can use it afterwards. |
| An area is not connected | Select **Connection** to see the reason. The module is probably not part of your subscription. If you added it later, select **Connect again**. |
| The import is refused because of the name | An older copy exists. Remove it first, see [Update to a new version](#update-to-a-new-version). |
| The app is not in the App catalog | The deployment was not released. Repeat the release in step 2. |
| The logo is missing in the catalog | An import may not include it. Upload `images/logo.png` in the app's catalog details. |
| The import fails with a message about an AI model | Your Charlotte AI does not offer Claude Sonnet 5.5 or Claude Opus 5.5 yet. |
| The page stays white right after an install or update | The first opening can take up to a minute. Wait, then reload the page. |
| The report has no AI analysis | Check that Charlotte AI is active and has credits, then create the report again. |
| An area shows "No data" or "Not available" | The key has no permission for it, or the module is not licensed, not connected or has no data. See **Connection** and **Coverage and data**. |

The full guide is in the app's documentation in Falcon.

---

<sub>Risk Radar 360 is an independent project. It is not a CrowdStrike product and CrowdStrike does not support it. CrowdStrike, Falcon and Charlotte AI are trademarks of CrowdStrike, Inc.</sub>
