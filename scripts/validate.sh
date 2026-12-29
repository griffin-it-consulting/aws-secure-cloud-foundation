#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
export AWS_EC2_METADATA_DISABLED=true CHECKPOINT_DISABLE=1
terraform fmt -check -recursive .
for root in terraform/bootstrap terraform/environments tests/alarm; do
  terraform -chdir="$root" init -backend=false -input=false -lockfile=readonly
  terraform -chdir="$root" validate -no-color
  terraform -chdir="$root" test -no-color
done
python3 scripts/check_repo.py
