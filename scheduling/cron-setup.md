# Automated Task Scheduling Using Cron

## Objective

Automate system health checks, disk usage monitoring and system log analysis using cron.

## Configuration

All monitoring tasks are scheduled using the root user's crontab.

| Task | Cron Expression | Frequency |
|---|---|---|
| System health check | `*/15 * * * *` | Every 15 minutes |
| Disk monitoring | `*/30 * * * *` | Every 30 minutes |
| Log summary | `0 * * * *` | Every hour |

## Execution

- Health monitoring is executed through infra-health.service.
- Disk monitoring is executed through disk-monitor.sh.
- Log analysis is executed through log-summary.sh.

## Report Storage

Reports are stored in `/srv/infra-lab/reports/`.

- health-report.txt
- disk-report.txt
- log-summary.txt

New results are appended to existing reports.

## Commands Used

- `sudo systemctl status cron`
- `sudo crontab -e`
- `sudo crontab -l`

## Testing and Verification

### Test 1: Scheduled Execution

All three tasks were initially scheduled at one-minute intervals.

Command:

`sudo journalctl -u cron --since "5 minutes ago" --no-pager`

Result: Repeated invocation of all three scheduled tasks was observed.

### Test 2: Report Generation

Command:

`sudo ls -lh /srv/infra-lab/reports/`

Result: All three report files were successfully generated.

### Test 3: Repeated Report Appending

Command:

`sudo bash -c 'wc -l /srv/infra-lab/reports/*.txt'`

Result: Report growth was verified across successive scheduled executions.

## Troubleshooting

### Ambiguous journalctl Option

Issue: The `--u` option produced an ambiguous option error.

Resolution: Used the correct `-u` option.

### Wildcard Expansion Failure

Issue: The wildcard in the report directory failed to expand because of restricted directory permissions.

Resolution: Executed the command inside a privileged Bash shell without modifying directory permissions.

## Result

All three monitoring tasks were successfully tested using cron. The testing intervals were subsequently replaced with the final monitoring schedule.

## Operational Limitations

Scheduled tasks execute while the Linux system is running. Reports accumulate over time and require periodic maintenance.

