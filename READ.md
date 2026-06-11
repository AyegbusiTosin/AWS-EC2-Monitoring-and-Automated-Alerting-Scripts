# AWS EC2 Linux instance System Monitor & Automated Alerting Pipeline

A lightweight, automated system monitoring project built natively with Bash scripts. This project sets up a dual-layered monitoring strategy on an AWS EC2 instance: combining weekly health summaries with real-time, proactive CPU threshold alerts.
##  Features

*   **Weekly Health Summaries (`systemcheck.sh`)**: Collects core server performance data—including CPU usage, memory (RAM) capacity, available disk storage space, and system uptime.
*   **Real-Time Threshold Alerts (`cpu_alert.sh`)**: Runs an automated background check every 5 minutes, parsing active processes to instantly detect if any application is spiking and overloading the server.
*   **Secure Email Notifications**: Automatically logs into Gmail and forwards critical alert reports straight to your inbox using an encrypted `msmtp` mail relay with TLS security.
*   **Clean Logging Setup**: Uses Linux data streams and error handling (`2>&1`) to keep your script files neat and organized inside a dedicated logging folder.


---

##  Understanding the Script Layout (Column Mapping)

This project uses text tools like `awk` and `cut` to pull out specific numbers from long lists of system data. 

Because different Linux commands lay out their data columns differently, the scripts are hardcoded to look at specific index numbers depending on the tool being used:

### 1. Script Automation (`ps aux`)
We use the `ps aux` command inside the automated scripts because its layout never shifts. If you count the text blocks from left to right:
*   `$3`: This is the 3rd column, which holds the raw **%CPU** number.
*   `$11`: This is the 11th column, which holds the **Application Name** causing the spike.

### 2. Manual Testing (`top`)
When checking the server live in the terminal using the `top` command, the data moves to different columns:
*   `$9`: The **%CPU** number moves down to the 9th column.
*   `$12`: The **Application Name** moves down to the 12th column.

*Note: Keeping track of these column shifts is exactly how the script avoids grabbing timestamps by mistake and calculates math thresholds perfectly.*


---

##  Installation & Configuration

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

Configure the file with the secure profile settings below (ensure you use a secure **App Password**, not your primary account password):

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

### 2. Deploy the Script Automation
Clone the scripts into your preferred directory (e.g., `/home/ec2-user/SCRIPTS/`) and grant executable system permissions:

```bash
chmod +x /home/ec2-user/SCRIPTS/systemcheck.sh
chmod +x /home/ec2-user/SCRIPTS/cpu_alert.sh
```

---

## ⏱️ Schedule the script  (`cron`)

To mitigate alert fatigue while retaining proactive security constraints, the scheduled scripts are layed out separately  inside your `crontab -e` configuration:

```text
#  Real-time Micro Threshold Alerts (Executes every 5 minutes - Silent unless breached)
*/5 * * * * /home/ec2-user/SCRIPTS/cpu_alert.sh > /dev/null 2>&1

#  Macro Infrastructure Health Summaries (Executes every Monday morning at 8:00 AM)
0 8 * * 1 /home/ec2-user/SCRIPTS/systemcheck.sh > /home/ec2-user/SCRIPTS/scripts.log/searches 2>&1 ; mailx -s "Weekly Infrastructure Health Summary" stakeholder@email.com < /home/ec2-user/SCRIPTS/scripts.log/searches
```

---

## 🧠 Key Competencies Demonstrated

*   **Linux System Administration & Architecture**: Core performance tracking across kernel threads, storage nodes, and isolated hardware parameters.
*   **Pipeline Data Engineering**: Structural text parsing, regex reduction, and handling logical execution chains (`&&` vs. `;`) based on application exit status codes.
*   **Security & Encryption Management**: Implementing safe SMTP mail relays using decoupled application profiles, custom encryption wrappers, and localized permission lockdown boundaries (`chmod 600`).

