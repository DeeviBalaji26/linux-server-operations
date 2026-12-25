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

## Testing and Verification

### Test 1: Service Execution

Command:

`sudo systemctl start infra-health.service`

Expected result: The health-check script executes successfully.

Result: Passed.

### Test 2: Service Status

Command:

`sudo systemctl status infra-health.service`

Observed results:
- Service loaded successfully.
- Service deactivated successfully after execution.
- Status returned to inactive (dead), as expected for a oneshot service.

Result: Passed.

### Test 3: Report Generation

Command:

`sudo cat /srv/infra-lab/reports/health-report.txt`

Observed result: System health information was successfully recorded in the report file.

Result: Passed.

### Test 4: Repeated Execution

Command:

`sudo grep -c "End of the report" /srv/infra-lab/reports/health-report.txt`

Observed result: Six report endings were recorded following repeated service executions.

Result: Passed.

## Troubleshooting

### Incorrect Report Count

**Issue:** The initial grep command returned zero despite successful service execution.

**Root cause:** The search pattern did not match the actual report heading.

**Resolution:** Used the existing report-ending text, "End of the report", as the search pattern.

**Outcome:** Successfully identified multiple completed reports without modifying the service or script.

## Scheduling

Boot-time execution is disabled because periodic execution will be managed through cron.

## Result

The systemd service executes the health-check script on demand and appends its output to the health report file.
