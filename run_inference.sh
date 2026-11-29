#!/bin/bash
# Run from the repository root. Optional argument: configuration file.
set -e
net_segment inference -c "$(pwd)/${1:-config_inference.ini}"
