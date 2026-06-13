#!/usr/bin/env -S just --justfile

set quiet
set shell := ['bash', '-euo', 'pipefail', '-c']

run-vm host:
    nix run -L '.#nixosConfigurations.{{ host }}.config.system.build.vmWithDisko'
