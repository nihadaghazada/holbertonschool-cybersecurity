#!/bin/bash
sudo mkdir -p "$1" && sudo chgrp "$2" "$1" && sudo chmod 3775 "$1"
