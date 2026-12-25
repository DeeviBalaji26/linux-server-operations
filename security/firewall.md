# Firewall Configuration

## Objective
Configure and manage network access using UFW on BOSS Linux.

## Firewall Policies
- Default incoming traffic: Deny
- Default outgoing traffic: Allow
- Incoming TCP port 23 (Telnet): Deny

## Commands Used

- `sudo ufw status verbose`
- `sudo ufw default deny incoming`
- `sudo ufw default allow outgoing`
- `sudo ufw deny 23/tcp`
- `sudo ufw enable`
- `sudo ufw status numbered`
- `sudo ufw delete deny 23/tcp`

## Verification

- Firewall enabled successfully.
- Default policies configured.
- Individual firewall rule added, removed and restored.

## Result

The Linux system is configured to block unsolicited incoming connections while allowing outgoing connections.

