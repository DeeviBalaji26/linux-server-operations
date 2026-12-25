# Linux Server Operations — Troubleshooting Runbook

## 1. Overview

This runbook provides operational troubleshooting procedures for maintaining the Linux Server Operations, Monitoring & Runbook Suite.

**Environment:** BOSS Linux

**Infrastructure workspace:** `/srv/infra-lab/`

**Monitoring report directory:** `/srv/infra-lab/reports/`

**Components covered:**

- User and group administration
- Filesystem ownership and permissions
- Firewall configuration
- System health monitoring
- Disk usage monitoring
- System log analysis
- Systemd service management
- Automated report generation
- Cron scheduling

The following procedures describe potential operational incidents and their recommended diagnostic and recovery actions.

---

## 2. User Unable to Access Department Directory

### Symptom

An authorized user receives a permission denied error while accessing their department directory.

### Possible Causes

- Incorrect group membership.
- Missing group permissions.
- Group membership changes not reflected in the current login session.

### Diagnosis

```bash
id ops01
groups ops01
getent group lab_ops
sudo ls -ld /srv/infra-lab/operations
```

Verify that the user belongs to the appropriate department group.

### Resolution

If the authorized user is missing the required group membership:

```bash
sudo usermod -aG lab_ops ops01
```

Start a new login session to apply the updated group membership.

### Verification

```bash
sudo -u ops01 ls /srv/infra-lab/operations
```

The authorized user should be able to access the directory. Unauthorized users must remain restricted.

---

## 3. Incorrect Directory Ownership or Permissions

### Symptom

Authorized department members cannot create files, or newly created files do not inherit the expected department group.

### Possible Causes

- Incorrect directory ownership.
- Missing write or execute permissions.
- Missing setgid permission.

### Diagnosis

```bash
sudo ls -ld /srv/infra-lab/operations
sudo ls -l /srv/infra-lab/operations
```

### Resolution

Restore the intended ownership and permissions:

```bash
sudo chown root:lab_ops /srv/infra-lab/operations
sudo chmod 2770 /srv/infra-lab/operations
```

Apply the corresponding department group when troubleshooting the development or support directory.

### Verification

```bash
sudo -u ops01 touch /srv/infra-lab/operations/permission_test.txt
sudo ls -l /srv/infra-lab/operations/permission_test.txt
```

Verify that the file belongs to the expected department group.

Remove the temporary test file:

```bash
sudo rm /srv/infra-lab/operations/permission_test.txt
```

---

## 4. Firewall Blocking Required Network Connections

### Symptom

An authorized network connection cannot reach a required service.

### Possible Causes

- Missing firewall allow rule.
- Incorrect firewall rule.
- Service not running or listening on the expected port.

### Diagnosis

```bash
sudo ufw status verbose
sudo ufw status numbered
sudo ss -tuln
```

Inspect the firewall rules and confirm that the required service is listening.

### Resolution

If an authorized service requires incoming access, configure an allow rule restricted to the required source, port and protocol.

Example syntax:

```bash
sudo ufw allow from <trusted-source-IP> to any port <required-port> proto tcp
```

Replace the placeholders with approved values before executing the command.

Do not disable the firewall or change the default incoming policy merely to restore connectivity.

### Verification

```bash
sudo ufw status verbose
```

Test connectivity from the authorized source.

The existing Telnet restriction must remain in place unless an authorized configuration change requires otherwise.

---

## 5. High CPU or Memory Utilization

### Symptom

The system becomes slow or unresponsive, or the health report indicates unusually high resource utilization.

### Possible Causes

- Resource-intensive processes.
- Excessive background applications.
- Insufficient available memory.
- Abnormal process behaviour.

### Diagnosis

```bash
uptime
top
free -h
ps aux --sort=-%cpu | head -n 10
ps aux --sort=-%mem | head -n 10
```

Review the existing health report:

```bash
sudo tail -n 50 /srv/infra-lab/reports/health-report.txt
```

### Resolution

Identify the process responsible for excessive resource consumption.

Close unnecessary applications or gracefully stop the affected process when appropriate.

```bash
kill <PID>
```

Replace the placeholder with the identified process ID.

Do not terminate critical system processes without investigating their purpose and dependencies.

### Verification

```bash
free -h
top -bn1
sudo systemctl start infra-health.service
```

Confirm that resource utilization has returned to an acceptable level.

---

## 6. High Disk Utilization

### Symptom

The disk-monitoring report indicates that a filesystem has reached or exceeded the configured warning threshold of 80%.

### Possible Causes

- Accumulated monitoring reports.
- Excessive system logs.
- Large temporary files.
- Unnecessary applications or user files.

### Diagnosis

```bash
df -h
sudo du -x -h --max-depth=1 /var
sudo du -h --max-depth=1 /srv/infra-lab
sudo journalctl --disk-usage
```

Review the disk-monitoring report:

```bash
sudo tail -n 50 /srv/infra-lab/reports/disk-report.txt
```

### Resolution

Identify directories consuming excessive disk space.

Remove unnecessary files only after confirming that they are safe to delete.

Archive or remove outdated monitoring reports according to the required retention policy.

If downloaded package caches are consuming excessive space:

```bash
sudo apt clean
```

Do not delete active system logs or essential system files indiscriminately.

### Verification

```bash
df -h
sudo /usr/local/bin/disk-monitor.sh
```

Confirm that sufficient disk space is available and that the warning condition has been resolved.

---

## 7. Repeated System Errors or Warnings

### Symptom

The log-summary report indicates repeated errors or warning messages.

### Possible Causes

- Failed system services.
- Hardware or driver problems.
- Network connectivity failures.
- Incorrect system configuration.

### Diagnosis

```bash
sudo journalctl -p err --since today --no-pager
sudo journalctl -p warning..warning --since today --no-pager
sudo systemctl --failed
```

Inspect the generated log summary:

```bash
sudo tail -n 50 /srv/infra-lab/reports/log-summary.txt
```

### Resolution

Identify the affected component from the journal messages.

For a failed service, inspect its status and logs:

```bash
sudo systemctl status <service-name>
sudo journalctl -u <service-name> --no-pager
```

Correct the underlying configuration or operational problem before restarting the affected service.

### Verification

```bash
sudo systemctl --failed
sudo /usr/local/bin/log-summary.sh
```

Confirm that the affected component is functioning correctly and that the same errors are not recurring.

Historical error entries may remain visible until they fall outside the report's time range.

---

## 8. Health-Monitoring Service Failure

### Symptom

The `infra-health.service` fails to execute or returns a non-zero exit status.

### Possible Causes

- Missing health-check script.
- Incorrect executable permissions.
- Invalid service configuration.
- Missing report directory.
- Script execution failure.

### Diagnosis

```bash
sudo systemctl status infra-health.service
sudo journalctl -u infra-health.service --no-pager
sudo systemctl cat infra-health.service
ls -l /usr/local/bin/health-check.sh
sudo ls -ld /srv/infra-lab/reports
```

Test the script using the configured service account:

```bash
sudo -u ops01 /usr/local/bin/health-check.sh
```

### Resolution

If the deployed script is missing or damaged, restore it from the project repository:

```bash
cd ~/linux-server-operations
sudo install -m 755 scripts/health-check.sh /usr/local/bin/health-check.sh
```

If the service configuration is incorrect, restore the approved service file:

```bash
sudo cp services/infra-health.service /etc/systemd/system/
sudo systemctl daemon-reload
```

Start the service:

```bash
sudo systemctl start infra-health.service
```

### Verification

```bash
sudo systemctl status infra-health.service
sudo journalctl -u infra-health.service -n 10 --no-pager
sudo tail -n 50 /srv/infra-lab/reports/health-report.txt
```

Successful execution and updated report contents confirm recovery.

An inactive (dead) status after successful execution is normal for this oneshot service.

---

## 9. Monitoring Reports Missing or Not Updating

### Symptom

One or more monitoring reports are missing, empty or contain outdated information.

### Possible Causes

- Monitoring scripts failed to execute.
- Incorrect report directory permissions.
- Insufficient disk space.
- Incorrect output paths.
- Scheduled tasks failed to run.

### Diagnosis

```bash
sudo ls -lh /srv/infra-lab/reports/
sudo ls -ld /srv/infra-lab/reports/
df -h
sudo crontab -l
sudo journalctl -u cron --since today --no-pager
```

### Resolution

If the report directory is missing, recreate it:

```bash
sudo mkdir -p /srv/infra-lab/reports
sudo chown root:lab_ops /srv/infra-lab/reports
sudo chmod 2770 /srv/infra-lab/reports
```

If the directory already exists, correct its ownership or permissions only when they differ from the approved configuration.

Test report generation manually:

```bash
sudo systemctl start infra-health.service
sudo bash -c '/usr/local/bin/disk-monitor.sh >> /srv/infra-lab/reports/disk-report.txt'
sudo bash -c '/usr/local/bin/log-summary.sh >> /srv/infra-lab/reports/log-summary.txt'
```

### Verification

```bash
sudo ls -lh /srv/infra-lab/reports/
sudo bash -c 'wc -l /srv/infra-lab/reports/*.txt'
```

Confirm that all three reports contain valid output and continue updating during subsequent scheduled executions.

---

## 10. Scheduled Monitoring Tasks Not Executing

### Symptom

Monitoring reports are not updated according to their configured schedules.

### Possible Causes

- Cron service is inactive.
- Missing or incorrect crontab entries.
- Incorrect script paths.
- Script execution failures.
- System shutdown or suspension during scheduled execution.

### Diagnosis

```bash
sudo systemctl is-active cron
sudo crontab -l
sudo journalctl -u cron --since today --no-pager
ls -l /usr/local/bin/health-check.sh
ls -l /usr/local/bin/disk-monitor.sh
ls -l /usr/local/bin/log-summary.sh
```

### Resolution

If cron is inactive:

```bash
sudo systemctl enable --now cron
```

If scheduled entries are missing or incorrect:

```bash
sudo crontab -e
```

Restore the approved monitoring schedule without removing unrelated scheduled tasks:

```cron
*/15 * * * * /usr/bin/systemctl start infra-health.service
*/30 * * * * /usr/local/bin/disk-monitor.sh >> /srv/infra-lab/reports/disk-report.txt
0 * * * * /usr/local/bin/log-summary.sh >> /srv/infra-lab/reports/log-summary.txt
```

### Verification

```bash
sudo systemctl is-active cron
sudo crontab -l
sudo journalctl -u cron --since today --no-pager
sudo ls -lh /srv/infra-lab/reports/
```

Verify that cron invokes the tasks at their scheduled times and that the corresponding reports are updated.

---

## 11. Troubleshooting Workflow

1. Identify the affected component.
2. Examine the current system state.
3. Review relevant logs and configuration.
4. Identify the underlying cause.
5. Apply the minimum necessary corrective action.
6. Verify successful recovery.
7. Record the incident and resolution.

## 12. Operational Precautions

- Maintain least-privilege access.
- Avoid unnecessary permission changes.
- Do not disable security controls as a general troubleshooting measure.
- Inspect files before deleting them.
- Investigate service failures before restarting services.
- Monitor report storage consumption periodically.
- Verify system behaviour after configuration changes.

## 13. Validation Scope

The project's access controls, service execution, report generation and cron automation were tested during implementation.

The recovery procedures described in this runbook are intended for potential operational incidents. Not every failure scenario has been deliberately reproduced or tested.

## 14. Conclusion

This runbook provides structured diagnostic, recovery and verification procedures for maintaining the Linux server environment and its automated monitoring components.
