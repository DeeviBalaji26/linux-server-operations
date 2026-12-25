# Installation and Setup Guide

## 1. Overview

This guide provides instructions for reproducing the Linux Server Operations, Monitoring & Runbook Suite.

The project integrates Linux administration, access control, firewall management, resource monitoring, systemd services and automated task scheduling.

## 2. Prerequisites

- BOSS Linux or a compatible Debian-based Linux distribution.
- Administrative access through sudo.
- Bash shell.
- Systemd.
- Internet connectivity for installing required packages and cloning the repository.

Install the required packages:

```bash
sudo apt update
sudo apt install git ufw cron
```

## 3. Clone the Repository

```bash
git clone https://github.com/DeeviBalaji26/linux-server-operations.git
cd linux-server-operations
```

## 4. Create Users and Groups

Create the department groups:

```bash
sudo groupadd lab_ops
sudo groupadd lab_dev
sudo groupadd lab_support
```

Create the department users:

```bash
sudo useradd -m -s /bin/bash -g lab_ops ops01
sudo useradd -m -s /bin/bash -g lab_ops ops02

sudo useradd -m -s /bin/bash -g lab_dev dev01
sudo useradd -m -s /bin/bash -g lab_dev dev02

sudo useradd -m -s /bin/bash -g lab_support support01
sudo useradd -m -s /bin/bash -g lab_support support02
```

Verify group membership:

```bash
getent group lab_ops
getent group lab_dev
getent group lab_support
id ops01
id dev01
id support01
```

These accounts are intended for the local administration lab. Password-based login is not required for the monitoring service.

Refer to `administration/users-and-groups.md` for additional details.

## 5. Configure Directories and Permissions

Create the operational workspace:

```bash
sudo mkdir -p /srv/infra-lab/{operations,development,support,reports}
```

Configure ownership:

```bash
sudo chown root:root /srv/infra-lab
sudo chown root:lab_ops /srv/infra-lab/operations
sudo chown root:lab_dev /srv/infra-lab/development
sudo chown root:lab_support /srv/infra-lab/support
sudo chown root:lab_ops /srv/infra-lab/reports
```

Configure permissions:

```bash
sudo chmod 755 /srv/infra-lab
sudo chmod 2770 /srv/infra-lab/operations
sudo chmod 2770 /srv/infra-lab/development
sudo chmod 2770 /srv/infra-lab/support
sudo chmod 2770 /srv/infra-lab/reports
```

Verify the configuration:

```bash
sudo ls -ld /srv/infra-lab
sudo ls -l /srv/infra-lab
```

Test authorized access:

```bash
sudo -u ops01 touch /srv/infra-lab/operations/test.txt
```

Test unauthorized access:

```bash
sudo -u dev01 touch /srv/infra-lab/operations/unauthorized.txt
```

The authorized operation should succeed, while the unauthorized operation should be denied.

Remove the temporary test file:

```bash
sudo rm /srv/infra-lab/operations/test.txt
```

Refer to `administration/permissions.md` for additional details.

## 6. Configure the Firewall

Review existing firewall rules before making changes.

```bash
sudo ufw status verbose
```

Configure the firewall policies:

```bash
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw deny 23/tcp
sudo ufw enable
```

Verify:

```bash
sudo ufw status verbose
```

**Important:** If configuring a remote server, ensure that authorized remote administration connections are permitted before enabling the firewall.

Refer to `security/firewall.md` for additional details.

## 7. Deploy Monitoring Scripts

Install the monitoring scripts from the repository:

```bash
sudo install -m 755 scripts/health-check.sh /usr/local/bin/health-check.sh

sudo install -m 755 scripts/disk-monitor.sh /usr/local/bin/disk-monitor.sh

sudo install -m 755 scripts/log-summary.sh /usr/local/bin/log-summary.sh
```

Verify script availability:

```bash
ls -l /usr/local/bin/health-check.sh
ls -l /usr/local/bin/disk-monitor.sh
ls -l /usr/local/bin/log-summary.sh
```

Test the scripts:

```bash
sudo -u ops01 /usr/local/bin/health-check.sh
sudo /usr/local/bin/disk-monitor.sh
sudo /usr/local/bin/log-summary.sh
```

Verify that each script produces its expected monitoring output.

## 8. Configure the Systemd Service

Install the service configuration:

```bash
sudo cp services/infra-health.service /etc/systemd/system/
sudo systemctl daemon-reload
```

Start the service:

```bash
sudo systemctl start infra-health.service
```

Verify execution:

```bash
sudo systemctl status infra-health.service
sudo journalctl -u infra-health.service -n 10 --no-pager
```

Inspect the generated report:

```bash
sudo cat /srv/infra-lab/reports/health-report.txt
```

The service uses Type=oneshot and exits after completing the health check.

An inactive status following successful execution is expected.

The service does not need to be enabled at boot because cron manages its execution schedule.

Refer to `services/service-management.md` for additional details.

## 9. Configure Automated Scheduling

Enable and start the cron service:

```bash
sudo systemctl enable --now cron
```

Open the root crontab:

```bash
sudo crontab -e
```

Add the following entries without removing unrelated scheduled tasks:

```cron
*/15 * * * * /usr/bin/systemctl start infra-health.service
*/30 * * * * /usr/local/bin/disk-monitor.sh >> /srv/infra-lab/reports/disk-report.txt
0 * * * * /usr/local/bin/log-summary.sh >> /srv/infra-lab/reports/log-summary.txt
```

### Scheduling Summary

| Monitoring task | Frequency |
|---|---|
| System health check | Every 15 minutes |
| Disk monitoring | Every 30 minutes |
| Log summary | Every hour |

Verify the scheduling configuration:

```bash
sudo crontab -l
sudo systemctl is-active cron
```

Refer to `scheduling/cron-setup.md` for additional details.

## 10. Verify Report Generation

After the scheduled tasks have executed, inspect the report directory:

```bash
sudo ls -lh /srv/infra-lab/reports/
```

Expected report files:

- health-report.txt
- disk-report.txt
- log-summary.txt

Inspect the latest report contents:

```bash
sudo tail -n 30 /srv/infra-lab/reports/health-report.txt
sudo tail -n 30 /srv/infra-lab/reports/disk-report.txt
sudo tail -n 30 /srv/infra-lab/reports/log-summary.txt
```

Verify scheduled task execution:

```bash
sudo journalctl -u cron --since today --no-pager
```

Check report line counts:

```bash
sudo bash -c 'wc -l /srv/infra-lab/reports/*.txt'
```

Compare the report contents and line counts after subsequent scheduled executions to confirm continued report generation.

## 11. Installation Validation Checklist

- Department users and groups exist.
- Department directories have the intended ownership.
- Authorized department access succeeds.
- Unauthorized department access is denied.
- Firewall is active with the intended policies.
- All three monitoring scripts execute successfully.
- The systemd health-monitoring service executes successfully.
- Cron is active and contains the intended schedule.
- All three monitoring reports are generated and updated.

## 12. Troubleshooting

For operational failures, refer to:

`runbooks/troubleshooting.md`

For architectural information, refer to:

`docs/architecture.md`

## 13. Deployment Considerations

- This guide assumes a fresh, compatible Linux environment.
- Existing users, groups, directories and firewall rules should be reviewed before applying configuration changes.
- Monitoring reports accumulate over time and require periodic maintenance.
- Scheduled tasks execute while the operating system is running.
- The original implementation was completed on BOSS Linux. Compatibility with other distributions has not been independently tested.

## 14. Conclusion

Following this guide establishes the Linux administration environment, security configuration, monitoring scripts, systemd service and automated scheduling required by the project.
