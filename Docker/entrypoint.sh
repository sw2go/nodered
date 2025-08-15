#!/bin/sh
echo "entrypoint"

# exit shell if any following command returns non-zero exit-status
set -e

# start ssh-server
/usr/bin/sudo /usr/sbin/sshd

# replace current shell and run node-red start script (see package.json)
exec npm start