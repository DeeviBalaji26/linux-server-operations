# Linux Server Operations, Monitoring & Runbook Suite

![Linux](https://img.shields.io/badge/Linux-BOSS-FCC624?logo=linux&logoColor=black)
![Bash](https://img.shields.io/badge/Bash-Scripting-4EAA25?logo=gnubash&logoColor=white)
![Systemd](https://img.shields.io/badge/Systemd-Service_Management-blue)
![UFW](https://img.shields.io/badge/UFW-Firewall-orange)
![Cron](https://img.shields.io/badge/Cron-Automation-green)

## Project Overview

A practical Linux systems and infrastructure engineering project that integrates system administration, access control, firewall security, automated resource monitoring, log analysis, service management and operational troubleshooting.

The project simulates a departmental Linux server environment with restricted user access and automated monitoring using native Linux tools.

## Project Objectives

- Implement multi-user Linux administration.
- Establish secure group-based access control.
- Configure host-level firewall policies.
- Automate system health and disk utilization monitoring.
- Generate system log summaries.
- Manage monitoring services using systemd.
- Schedule recurring operational tasks using cron.
- Document operational troubleshooting and recovery procedures.

## Key Features

| Component | Implementation |
|---|---|
| User administration | Six users across three departmental groups |
| Access control | Group ownership, restricted permissions and setgid |
| Firewall | Default-deny incoming and default-allow outgoing policies |
| Health monitoring | CPU, memory, uptime and filesystem information |
| Disk monitoring | Utilization monitoring with an 80% warning threshold |
| Log analysis | System error and warning summaries |
| Service management | Systemd oneshot health-monitoring service |
| Automation | Three recurring monitoring tasks using cron |
| Troubleshooting | Operational diagnostic and recovery runbook |

## System Architecture

```mermaid
flowchart TD
    A[Root Cron Scheduler] -->|Every 15 minutes| B[Systemd Health Service]
    A -->|Every 30 minutes| C[Disk Monitoring Script]
    A -->|Every hour| D[Log Summary Script]

    B --> E[Health Check Script]

    E --> F[Health Report]
    C --> G[Disk Report]
    D --> H[Log Summary Report]

    F --> I[Monitoring Report Directory]
    G --> I
    H --> I

    I --> J[Administrator]
    K[Troubleshooting Runbook] --> J
```

Detailed architecture: [System Architecture](docs/architecture.md)

## Technology Stack

| Technology | Application |
|---|---|
| BOSS Linux | Operating environment |
| Bash | Shell scripting and automation |
| UFW | Firewall configuration |
| systemd | Service lifecycle management |
| Cron | Scheduled task execution |
| Journalctl | System log analysis |
| Git | Version control |
| GitHub | Project documentation and source management |

## Repository Structure

```text
linux-server-operations/
├── administration/
│   ├── users-and-groups.md
│   └── permissions.md
├── security/
│   └── firewall.md
├── scripts/
│   ├── health-check.sh
│   ├── disk-monitor.sh
│   └── log-summary.sh
├── services/
│   ├── infra-health.service
│   └── service-management.md
├── scheduling/
│   └── cron-setup.md
├── reports/
│   ├── sample-health-report.txt
│   ├── sample-disk-report.txt
│   └── sample-log-summary.txt
├── runbooks/
│   └── troubleshooting.md
├── docs/
│   ├── architecture.md
│   └── setup-guide.md
├── README.md
└── .gitignore
```

## User and Access Management

| Department | Group | Users |
|---|---|---|
| Operations | lab_ops | ops01, ops02 |
| Development | lab_dev | dev01, dev02 |
| Support | lab_support | support01, support02 |

Department directories are configured with group-based ownership and permission mode 2770 to restrict unauthorized access and maintain group inheritance.

## Automated Monitoring

| Monitoring task | Execution method | Frequency |
|---|---|---|
| System health | Systemd and cron | Every 15 minutes |
| Disk utilization | Bash and cron | Every 30 minutes |
| System log analysis | Bash and cron | Every hour |

Monitoring reports are generated and appended to the operational report directory:

`/srv/infra-lab/reports/`

## Sample Monitoring Reports

- [System Health Report](reports/sample-health-report.txt)
- [Disk Monitoring Report](reports/sample-disk-report.txt)
- [System Log Summary](reports/sample-log-summary.txt)

## Installation and Setup

### Prerequisites

- BOSS Linux or a compatible Debian-based Linux distribution.
- Administrative privileges.
- Bash, systemd, UFW, cron and Git.

Clone the repository:

```bash
git clone https://github.com/DeeviBalaji26/linux-server-operations.git
cd linux-server-operations
```

Follow the [Installation and Setup Guide](docs/setup-guide.md) to configure and deploy the infrastructure.

## Project Validation

The following components were validated during implementation:

- Department-level access restrictions.
- Group ownership inheritance.
- Firewall configuration and status.
- Monitoring script execution.
- Systemd service execution.
- Automated cron task execution at temporary one-minute testing intervals.
- Monitoring report generation and updates.

The final production-style scheduling intervals were configured after automation testing.

## Operational Documentation

| Documentation | Reference |
|---|---|
| User and group administration | [View documentation](administration/users-and-groups.md) |
| Filesystem permissions | [View documentation](administration/permissions.md) |
| Firewall configuration | [View documentation](security/firewall.md) |
| Service management | [View documentation](services/service-management.md) |
| Automated scheduling | [View documentation](scheduling/cron-setup.md) |
| Troubleshooting and recovery | [View runbook](runbooks/troubleshooting.md) |
| System architecture | [View architecture](docs/architecture.md) |
| Installation and setup | [View setup guide](docs/setup-guide.md) |

## Skills Demonstrated

- Linux system administration
- User and group management
- Filesystem security and access control
- Firewall administration
- Bash scripting
- Resource utilization monitoring
- System log analysis
- Systemd service management
- Task scheduling and automation
- Infrastructure troubleshooting
- Technical documentation
- Git-based version control

## Project Limitations

- Implemented in a local Linux lab environment.
- Scheduled tasks require the operating system to be running.
- Monitoring reports are stored locally and require periodic maintenance.
- Firewall policies were validated through configuration inspection rather than external network traffic testing.
- Not all documented recovery scenarios were deliberately reproduced.

## Project Status

Completed — all nine planned infrastructure requirements have been implemented and documented.

## Author

**Deevi Balaji**

B.Tech — Computer Science and Engineering

GitHub: [DeeviBalaji26](https://github.com/DeeviBalaji26)
