# Linux File Ownership and Permissions

## Objective
Implement department-based access control in a simulated Linux server environment.

## Directory Structure
- /srv/infra-lab/operations
- /srv/infra-lab/development
- /srv/infra-lab/support

## Implementation
```bash
sudo mkdir -p /srv/infra-lab/operations
sudo mkdir -p /srv/infra-lab/development
sudo mkdir -p /srv/infra-lab/support
sudo chown root:lab_ops /srv/infra-lab/operations
sudo chown root:lab_dev /srv/infra-lab/development
sudo chown root:lab_support /srv/infra-lab/support
sudo chmod 755 /srv/infra-lab
sudo chmod 2770 /srv/infra-lab/operations
sudo chmod 2770 /srv/infra-lab/development
sudo chmod 2770 /srv/infra-lab/support
```

## Permission Model
- Owner: root
- Group: respective departmental group
- Directory permissions: 2770
- Setgid ensures group ownership inheritance.
- Unauthorized users have no access.

## Access Control Testing
| Test | Expected Result |
|---|---|
| Department member creates a file in own directory | Allowed |
| Department member lists own directory | Allowed |
| Development user accesses operations directory | Denied |
| Operations user accesses support directory | Denied |
| Support user accesses development directory | Denied |

## Verification Commands
```bash
ls -ld /srv/infra-lab/*
sudo -u ops01 touch /srv/infra-lab/operations/ops-report.txt
sudo -u dev01 touch /srv/infra-lab/development/dev-report.txt
sudo -u support01 touch /srv/infra-lab/support/support-report.txt
sudo -u dev01 ls /srv/infra-lab/operations
sudo -u ops01 ls /srv/infra-lab/support
sudo -u support01 ls /srv/infra-lab/development
sudo -u ops02 ls /srv/infra-lab/operations
sudo -u dev02 ls /srv/infra-lab/development
sudo -u support02 ls /srv/infra-lab/support
```

## Outcome
Department-level directory access control implemented and tested. Authorized users can access their departmental workspace while unauthorized users are denied access.

## Skills Demonstrated
Linux file ownership, permissions, setgid, group-based access control, security testing and technical documentation.
 
