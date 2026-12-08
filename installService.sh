#!/bin/bash

# copyright Mark McIntyre, 2023-

# install WU service to read from my bresser

here="$( cd "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"
cd $here

cp .env AMQDIR/
mkdir -p ~/.config/systemd/user/
cp ankermq.service ~/.config/systemd/user/
systemctl --user daemon-reload
systemctl --user enable ankermq
systemctl --user start ankermq
systemctl --user status ankermq

echo Now running as a user systemd service. Check status with 
echo   systemctl --user status ankermq

