# Systemd Service Management

## Objective
Create and manage a systemd service that executes the system health-check script and stores its output.

## Service Configuration

- Service name: infra-health.service
- Service type: oneshot
- Execution user: ops01
- Execution group: lab_ops
- Script: /usr/local/bin/health-check.sh
- Report: /srv/infra-lab/reports/health-report.txt
- Error logging: systemd journal

## Commands Used

- `sudo systemctl daemon-reload`
- `sudo systemctl start infra-health.service`
- `sudo systemctl stop infra-health.service`
- `sudo systemctl restart infra-health.service`
- `sudo systemctl status infra-health.service`
- `sudo systemctl disable infra-health.service`
- `sudo journalctl -u infra-health.service`

## Verification

- Service installed successfully.
- Service execution completed successfully.
- Health reports generated and retained.
- Service returns to inactive state after execution.

## Scheduling

Boot-time execution is disabled because periodic execution will be managed through cron.

## Result

The systemd service executes the health-check script on demand and appends its output to the health report file.
