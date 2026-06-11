# AWS EC2 Linux instance Infrastructure Monitoring & Automated Alerting Pipeline

A lightweight, automated DevOps infrastructure monitoring ecosystem built natively in Bash. This project implements a dual-layered monitoring strategy on an AWS EC2 instance: combining long-term macro analytical summaries with real-time, proactive micro threshold alerts.

## 🚀 Features

*   **Macro Health Summaries (`systemcheck.sh`)**: Aggregates vital system performance telemetry—including CPU utilization headers, active memory (RAM) ceilings, live storage disk volumes, and standard system uptime.
*   **Micro Threshold Alerting (`cpu_alert.sh`)**: Runs an automated 5-minute background check parsing process data streams to detect unauthorized resource consumption spikes.
*   **Secure Mail Relay Routing**: Standardizes and forwards critical alert payloads directly to stakeholder endpoints utilizing an encrypted `msmtp` SMTP relay with TLS authentication.
*   **Decoupled Logging Architecture**: Implements advanced standard I/O streams and error handling (`2>&1`) to isolate raw software configurations from persistent operational logging directories.

---

## 📐 Architecture & Telemetry Mapping

The system relies on high-accuracy data mapping using text parsing utilities like `awk` and `cut`. Because structural grids vary between dynamic scoreboards and static reporting snapshots, the scripts target columns based on strict utility specifications:

### 1. Static Snapshot Parsing (`ps aux`)
Used in automated threshold calculations due to its predictable telemetry indexing layout:
*   `$3`: Extracted for real-time `%CPU` whole-integer mapping.
*   `$11`: Targeted for binary path application naming.

### 2. Interactive Real-Time Scoping (`top`)
Utilized explicitly for manual terminal cross-examination, placing active monitoring values at index `$9` (`%CPU`) and index `$12` (`COMMAND`).

---

## 🛠️ Installation & Configuration

### Prerequisites
Install the required secure mail routing packages based on your Linux distribution:

```bash
# For RHEL / Amazon Linux 2023 / CentOS
sudo dnf install msmtp s-nail -y

# For Ubuntu / Debian
sudo apt update && sudo apt install msmtp s-nail -y
```

### 1. Configure the SMTP Relay
Create a secure account runtime environment mapping configuration profile:

```bash
nano ~/.msmtprc
```

Populate the file with the secure profile settings below (ensure you use a secure **App Password**, not your primary account password):

```text
defaults
auth           on
tls            on
tls_trust_file /etc/pki/tls/certs/ca-bundle.crt

account        gmail
host           ://gmail.com
port           587
from           your-email@gmail.com
user           your-email@gmail.com
password       your_16_character_secure_app_password

account default : gmail
```
*(Note: If deploying on Ubuntu systems, update the certificate path value to `/etc/ssl/certs/ca-certificates.crt`)*.

Secure the configuration file permissions so other system users cannot read your credentials:
```bash
chmod 600 ~/.msmtprc
```

### 2. Deploy the Script Automation Matrix
Clone the scripts into your preferred directory (e.g., `/home/ec2-user/SCRIPTS/`) and grant executable system permissions:

```bash
chmod +x /home/ec2-user/SCRIPTS/systemcheck.sh
chmod +x /home/ec2-user/SCRIPTS/cpu_alert.sh
```

---

## ⏱️ Orchestration Schedule (`cron`)

To mitigate alert fatigue while retaining proactive security constraints, the operational automated orchestration layout separates tasks cleanly inside your `crontab -e` configuration:

```text
# 🚨 Real-time Micro Threshold Alerts (Executes every 5 minutes - Silent unless breached)
*/5 * * * * /home/ec2-user/SCRIPTS/cpu_alert.sh > /dev/null 2>&1

# 📊 Macro Infrastructure Health Summaries (Executes every Monday morning at 8:00 AM)
0 8 * * 1 /home/ec2-user/SCRIPTS/systemcheck.sh > /home/ec2-user/SCRIPTS/scripts.log/searches 2>&1 ; mailx -s "Weekly Infrastructure Health Summary" stakeholder@email.com < /home/ec2-user/SCRIPTS/scripts.log/searches
```

---

## 🧠 Key Competencies Demonstrated

*   **Linux System Administration & Architecture**: Core performance tracking across kernel threads, storage nodes, and isolated hardware parameters.
*   **Pipeline Data Engineering**: Structural text parsing, regex reduction, and handling logical execution chains (`&&` vs. `;`) based on application exit status codes.
*   **Security & Encryption Management**: Implementing safe SMTP mail relays using decoupled application profiles, custom encryption wrappers, and localized permission lockdown boundaries (`chmod 600`).

