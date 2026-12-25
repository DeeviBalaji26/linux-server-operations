# System Architecture

## 1. Project Overview

The Linux Server Operations, Monitoring & Runbook Suite is a Linux administration and automated monitoring project implemented on BOSS Linux.

The system combines user administration, access control, firewall security, resource monitoring, log analysis, service management and automated task scheduling.

## 2. Technology Stack

| Technology | Purpose |
|---|---|
| BOSS Linux | Operating environment |
| Bash | Monitoring scripts |
| UFW | Firewall management |
| systemd | Service management |
| Cron | Automated task scheduling |
| Journalctl | System log analysis |
| Git and GitHub | Version control and documentation |

## 3. System Architecture

```mermaid
flowchart TD
    A[Cron Scheduler] --> B[infra-health.service]
    A --> C[disk-monitor.sh]
    A --> D[log-summary.sh]

    B --> E[health-check.sh]

    E --> F[health-report.txt]
    C --> G[disk-report.txt]
    D --> H[log-summary.txt]

    F --> I[Monitoring Reports]
    G --> I
    H --> I

    I --> J[Administrator]
    K[Troubleshooting Runbook] --> J
```

## 4. User and Group Architecture

| Department | Group | Users |
|---|---|---|
| Operations | lab_ops | ops01, ops02 |
| Development | lab_dev | dev01, dev02 |
| Support | lab_support | support01, support02 |

Each department has a dedicated directory with group-based access control.

Department directories use permission mode 2770 to restrict unauthorized access and maintain group inheritance.

## 5. Operational Directory Structure

```text
/srv/infra-lab/
├── operations/
├── development/
├── support/
└── reports/
    ├── health-report.txt
    ├── disk-report.txt
    └── log-summary.txt

/usr/local/bin/
├── health-check.sh
├── disk-monitor.sh
└── log-summary.sh

/etc/systemd/system/
└── infra-health.service
```

## 6. Firewall Architecture

UFW controls network access using the following policies:

- Default incoming traffic: Deny
- Default outgoing traffic: Allow
- Incoming TCP port 23: Deny

## 7. Monitoring Components

### System Health Monitoring

The health-check script collects system uptime, CPU information, memory usage and filesystem usage.

The script is executed through a systemd oneshot service running under the ops01 account and lab_ops group.

### Disk Monitoring

The disk-monitoring script evaluates filesystem utilization and generates warnings when usage reaches or exceeds 80%.

### Log Analysis

The log-summary script collects system error and warning messages using journalctl and generates a summarized report.

## 8. Automation Schedule

| Task | Execution method | Frequency |
|---|---|---|
| Health monitoring | systemd service triggered by cron | Every 15 minutes |
| Disk monitoring | Bash script triggered by cron | Every 30 minutes |
| Log analysis | Bash script triggered by cron | Every hour |

Cron manages the execution schedule. The monitoring results are appended to their corresponding report files.

## 9. Security Architecture

- Department-level access isolation.
- Group-based filesystem permissions.
- Restricted monitoring report directory.
- Default-deny incoming firewall policy.
- Unprivileged execution of the health-monitoring service.
- Administrative execution of scheduled tasks requiring elevated privileges.

## 10. Operational Maintenance

The administrator reviews monitoring reports, investigates system logs and follows the troubleshooting runbook when operational problems occur.

## 11. System Limitations

- The system operates in a local Linux environment.
- Scheduled tasks require the operating system to be running.
- Monitoring reports accumulate and require periodic maintenance.
- Monitoring results are stored locally.
- Firewall configuration was verified through rule inspection rather than external network traffic testing.

## 12. Conclusion

The architecture integrates Linux administration, security, monitoring and automation into a unified operational environment with documented troubleshooting procedures.

