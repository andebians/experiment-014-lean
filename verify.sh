#!/bin/sh
set -eu
cd "$(dirname "$0")"
lean --version
lake build
lake env lean Audit.lean
lake env leanchecker -v IntersectionCounts
echo "leanchecker IntersectionCounts exited successfully"
