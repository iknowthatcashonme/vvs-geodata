#!/usr/bin/env bash
set -euo pipefail
mkdir -p dist
cp domains/vvs-* data/
dlc -datapath data -datprofile geosite.json -outputdir dist
geoip -c geoip.json
