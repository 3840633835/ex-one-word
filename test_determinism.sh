#!/bin/sh
# Determinism check: running main.py twice into two fresh output dirs
# must produce byte-identical entry.txt files.
set -e
cd "$(dirname "$0")"
rm -rf /tmp/eow-det-a /tmp/eow-det-b
mkdir -p /tmp/eow-det-a /tmp/eow-det-b
MAKEFUN_OUTPUT_DIR=/tmp/eow-det-a python3 main.py
MAKEFUN_OUTPUT_DIR=/tmp/eow-det-b python3 main.py
cmp /tmp/eow-det-a/entry.txt /tmp/eow-det-b/entry.txt
cmp /tmp/eow-det-a/entry.txt entry.txt
echo "determinism PASS"
