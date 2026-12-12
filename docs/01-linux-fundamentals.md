# 01. Linux Fundamentals

## Filesystem Hierarchy

| Directory | Purpose |
|---|---|
| `/` | Root of the filesystem |
| `/home` | User home directories |
| `/root` | Home of the root user |
| `/etc` | System configuration files (`/etc/passwd`, `/etc/shadow`) |
| `/var/log` | Log files (auth, syslog) |
| `/tmp` | Temporary files, world-writable |
| `/bin`, `/usr/bin` | User commands |
| `/sbin`, `/usr/sbin` | System administration commands |
| `/dev` | Device files |
| `/proc` | Virtual filesystem for processes and kernel info |

## Navigation and File Commands

```bash
pwd                      # current directory
ls -la                   # list all files with details
cd /var/log              # change directory
cat file.txt             # print file
less file.txt            # page through a file
head -n 5 file.txt       # first lines
tail -f /var/log/syslog  # follow a log live
cp a.txt b.txt           # copy
mv a.txt /tmp/           # move or rename
rm file.txt              # delete
mkdir -p lab/scans       # create directories
find / -name "*.conf" 2>/dev/null
grep -rn "password" /etc 2>/dev/null
```

## Permissions

Output of `ls -l`:

```
-rwxr-xr--  1 yash students 1024 Dec 11 10:00 script.sh
 │└┬┘└┬┘└┬┘
 │ │  │  └─ others: r--  (4)
 │ │  └──── group:  r-x  (5)
 │ └─────── owner:  rwx  (7)
 └───────── file type (- file, d directory, l link)
```

| Symbol | Value | Meaning |
|---|---|---|
| r | 4 | read |
| w | 2 | write |
| x | 1 | execute |

```bash
chmod 750 script.sh          # rwx r-x ---
chmod u+x,g-w script.sh      # symbolic form
chown yash:students file     # change owner and group
umask                        # default permission mask
```

### Special Permissions

| Bit | Effect | Security note |
|---|---|---|
| SUID (`4xxx`) | Runs with the file owner's privileges | Common privilege-escalation target |
| SGID (`2xxx`) | Runs with the group's privileges / inherits group on directories | Audit regularly |
| Sticky (`1xxx`) | Only owner can delete files in directory | Used on `/tmp` |

```bash
find / -perm -4000 -type f 2>/dev/null     # list SUID binaries
```

## Users and Groups

```bash
whoami                       # current user
id                           # uid, gid, groups
cat /etc/passwd              # user accounts (no passwords)
sudo cat /etc/shadow         # password hashes (root only)
sudo adduser analyst         # create a user
sudo usermod -aG sudo analyst
sudo passwd analyst
groups analyst
sudo deluser analyst
```

| File | Contains |
|---|---|
| `/etc/passwd` | username:x:UID:GID:comment:home:shell |
| `/etc/shadow` | Hashed passwords and ageing info |
| `/etc/group` | Group definitions and members |
| `/etc/sudoers` | Who may use sudo (edit with `visudo`) |

## Processes

```bash
ps aux                       # all processes
top                          # live view (htop if installed)
pstree                       # process tree
kill 1234                    # terminate PID 1234 (SIGTERM)
kill -9 1234                 # force kill (SIGKILL)
jobs; bg; fg                 # job control
ss -tulnp                    # listening sockets and owning processes
```

## Services and Logs

```bash
systemctl status ssh
sudo systemctl enable --now ssh
sudo systemctl stop apache2
journalctl -u ssh --since "1 hour ago"
sudo tail /var/log/auth.log          # login attempts (Debian/Kali)
last                                  # recent logins
lastb                                 # failed logins (root)
```

## Security Basics

- **Least privilege:** use a normal account and `sudo` only when needed.
- **Strong authentication:** SSH keys instead of passwords; disable root SSH login.
- **Patching:** `sudo apt update && sudo apt upgrade`.
- **Minimise services:** disable anything not required (smaller attack surface).
- **Firewall:** `sudo ufw enable`, `sudo ufw allow 22/tcp`, `sudo ufw status`.
- **Logging and monitoring:** review `/var/log/auth.log` regularly.
- **File integrity:** verify downloads with `sha256sum`.

```bash
sha256sum kali.iso
ssh-keygen -t ed25519
sudo ufw default deny incoming && sudo ufw allow 22/tcp && sudo ufw enable
```

## Practice Tasks

1. Create a user `analyst`, add to a group `labteam`, and give the group read-only access to a directory.
2. Find all SUID files on your VM and note any unusual ones.
3. Identify which process listens on each open port using `ss -tulnp`.
4. Review `auth.log` after a failed SSH login and record the entry.
