#!/bin/sh

mkdir -p /root/.ssh
chmod 700 /root/.ssh

if [ -f /tmp/lensora-aws ]; then
    cp /tmp/lensora-aws /root/.ssh/lensora-aws
    cp /tmp/staging_ed25519 /root/.ssh/staging_ed25519
    chmod 400 /root/.ssh/lensora-aws
    chmod 400 /root/.ssh/staging_ed25519
fi

exec "$@"