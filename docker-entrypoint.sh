#!/bin/bash
set -x

TEAMPASS_DIR="/var/www/html"

# Only clone if directory is empty
if [ ! "$(ls -A $TEAMPASS_DIR)" ]; then
    git clone --branch 3.1.4.5 --depth 1 https://github.com/nilsteampassnet/TeamPass.git "$TEAMPASS_DIR"
fi

exec apache2-foreground