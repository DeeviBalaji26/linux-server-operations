# Linux User and Group Management

## Objective
Simulate an organizational Linux environment by creating department-specific users and groups.

## Environment
BOSS Linux

## Group Configuration
| Department | Group | Users |
|---|---|---|
| Operations | lab_ops | ops01, ops02 |
| Development | lab_dev | dev01, dev02 |
| Support | lab_support | support01, support02 |

## Implementation

```bash
sudo groupadd lab_ops
sudo groupadd lab_dev
sudo groupadd lab_support
sudo useradd -m -s /bin/bash -g lab_ops ops01
sudo useradd -m -s /bin/bash -g lab_ops ops02
sudo useradd -m -s /bin/bash -g lab_dev dev01
sudo useradd -m -s /bin/bash -g lab_dev dev02
sudo useradd -m -s /bin/bash -g lab_support support01
sudo useradd -m -s /bin/bash -g lab_support support02
```

## Verification
Used getent, id and ls to verify groups, user memberships and home directories.

## Security Considerations
- Dedicated lab accounts were created.
- No administrative privileges were granted to the lab users.
- Password-based login was left disabled.

## Outcome
Created six Linux users organized into three department-specific groups.

## Skills Demonstrated
Linux user administration, group management, account verification and technical documentation.

