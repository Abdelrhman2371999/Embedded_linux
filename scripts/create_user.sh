#!/bin/bash
# Create a group and a user if they do not exist.
# Usage: sudo ./create_user.sh USERNAME GROUPNAME
#
# A random temporary password is printed once. The user must change it at first login.

set -euo pipefail

LOG_FILE="/var/log/user_management.log"

log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

if [[ $# -ne 2 ]]; then
    echo "Usage: sudo $0 USERNAME GROUPNAME" >&2
    exit 1
fi

if [[ $EUID -ne 0 ]]; then
    echo "Run this script as root." >&2
    exit 1
fi

username="$1"
groupname="$2"

for name in "$username" "$groupname"; do
    if [[ ! $name =~ ^[a-z_][a-z0-9_-]{0,31}$ ]]; then
        echo "Invalid name '$name'. Use lowercase letters, digits, - and _." >&2
        exit 1
    fi
done

if getent group "$groupname" > /dev/null; then
    log "Group '$groupname' already exists"
else
    groupadd "$groupname"
    log "Group '$groupname' created"
fi

if id "$username" &> /dev/null; then
    log "User '$username' already exists, nothing changed"
else
    useradd -m -g "$groupname" -s /bin/bash "$username"
    password=$(head -c 12 /dev/urandom | base64)
    echo "$username:$password" | chpasswd
    chage -d 0 "$username"
    log "User '$username' created in group '$groupname'"
    echo "Temporary password (shown once): $password"
fi

id "$username"
