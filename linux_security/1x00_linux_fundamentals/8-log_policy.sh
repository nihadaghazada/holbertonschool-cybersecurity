#!/bin/bash
sudo mkdir -p "$1" && sudo chgrp "$2" "$1" && sudo chmod 2750 "$1" && printf '%s {\n    create 0640 root %s\n}\n' "$1" "$2" | sudo tee /etc/logrotate.d/app >/dev/null
