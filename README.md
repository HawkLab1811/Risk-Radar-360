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

The report uses the Falcon modules you have. A missing module is shown as a gap, never as a clean result.

## Requirements

| What | Details |
|---|---|
| **Falcon subscription** | **Falcon Insight is enough** to install the app. Falcon Next-Gen SIEM, Falcon Foundry or Charlotte Agentic SOAR also work. You need only one of them. |
| **Charlotte AI credits** | Needed for the AI analysis. **A quick report uses about 0.3 to 0.7 credits, a deep analysis about 2 to 4.** The app shows an estimate and asks for your approval before it uses any. |
| **AI models** | Claude Sonnet 5.5 and Claude Opus 5.5 must be available in your Charlotte AI. If one is missing, the import can fail. |
| **Role to install** | Falcon Administrator |
| **Role to use the app** | Falcon Administrator or **Risk Radar 360 Reader** |

No API keys, servers or connections to other products are needed.

### Foundry limits: you will barely notice this app

| Base Foundry allowance | What Risk Radar 360 uses |
|---|---|
| **10,000 action executions a month** | 15 for a quick report, 27 for a deep analysis. A weekly deep analysis with the schedule uses fewer than 300 a month, about 3%. |
| **1 GB of collection storage** | About 16 MB for the last 52 reports of a large environment, less than 2%. |

<sub>Our estimate, counting each workflow step as one execution. Other Foundry apps in your account may share the same allowance. CrowdStrike no longer limits the number of installed apps. Subscriptions and limits as published by CrowdStrike in December 2026: [subscriptions](https://github.com/CrowdStrike/foundry-sample-charlotte-toolkit/blob/main/app_docs/README.md#prerequisites), [limits](https://github.com/CrowdStrike/foundry-tutorial-quickstart#prerequisites).</sub>

## Installation

**Import → Release → Install → Open → First report**

### 1. Download the app

Download the app package (`.tar.gz`) from this repository. Do not unpack or edit it, because Falcon may then refuse the file.

### 2. Import it

1. In the Falcon console, open **Foundry > App manager**.
2. Select **Import app**.
3. Select **Upload file** and choose the package.
4. Keep the name **Risk Radar 360** and select **Import**.
5. Wait for the message that the deployment is complete.

### 3. Release it

1. In **App manager**, open the menu (three dots) of the new deployment and select **Release**.
2. For the change type, select **Major**.
3. In the notes, enter:

   ```text
   First release of Risk Radar 360
   ```

4. Select **Release**.

### 4. Install it

1. Open **Foundry > App catalog** and select **Risk Radar 360**.
2. Select **Install now**.
3. Review the permissions and select **Save and install**.

All permissions are read only, except `identity-graphql:write`. CrowdStrike requires this one even for queries that only read identity data. The app sends no command that changes anything.

### 5. Open it and create your first report

1. When the installation is complete, select **Open app**.
2. Optional, but worth a minute: select **Organisation** and enter your industry, country and most important systems. The report then puts what matters to you first.
3. Select **Create report now** and watch the radar work.
4. Compare the credit estimates and select **Create quick report** or **Start deep analysis**.
5. Your report opens by itself. Start with **Overview**, then go to **Attack paths**.

![Live progress: the radar points at the area that is read now](images/live-progress.png)

You can stop a report at any time with **Cancel report**.

### 6. Give others access

Assign the role **Risk Radar 360 Reader** to people who are not Falcon Administrators. Everyone with this role can also create reports, change the schedule and accept risks.

## Good to know

- **It changes nothing in your environment.** The app reads and reports. It does not contain devices, change policies or fix findings.
- **Your data stays in Falcon.** Reports are stored in the app inside your tenant, and the analysis runs on a Falcon AI agent.
- **Scheduled reports do not ask for approval.** The schedule is off by default. When it is on, each report uses credits by itself.
- **An attack path is not an attack.** It shows what an attacker could connect. Review the conclusions before you act.

## Update to a new version

An imported app does not update itself. Uninstall and delete the old copy, then import the new package. **This deletes the stored reports**, so download the PDFs you want to keep first.

## Troubleshooting

| Problem | What to do |
|---|---|
| The import is refused because of the name | An older copy exists. Remove it first, see [Update to a new version](#update-to-a-new-version). |
| The app is not in the App catalog | The deployment was not released. Repeat step 3. |
| The logo is missing in the catalog | An import may not include it. Upload `images/logo.png` in the app's catalog details. |
| The import fails with a message about an AI model | Your Charlotte AI does not offer Claude Sonnet 5.5 or Claude Opus 5.5 yet. |
| The page stays white right after an install or update | The first opening can take up to a minute. Wait, then reload the page. |
| The report has no AI analysis | Check that Charlotte AI is active and has credits, then create the report again. |
| An area shows "No data" or "Not available" | The module is not licensed, not connected or has no data. See **Coverage and data** in the report. |

The full guide is in the app's documentation in Falcon.

---

<sub>Risk Radar 360 is an independent project. It is not a CrowdStrike product and CrowdStrike does not support it. CrowdStrike, Falcon and Charlotte AI are trademarks of CrowdStrike, Inc.</sub>
