#!/bin/bash
# Render's persistent disk is mounted as root, so fix ownership first
chown -R coder:coder /home/coder
export HOME=/home/coder
exec runuser -u coder -- /usr/bin/entrypoint.sh \
  --bind-addr 0.0.0.0:8080 --auth password /home/coder
