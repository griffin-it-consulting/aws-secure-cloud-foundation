#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
tool=${1:?Expected checkov, trivy, gitleaks, actionlint or terraform-docs}
scratch=$(mktemp -d)
trap 'rm -rf -- "$scratch"' EXIT
fetch() {
  curl --fail --show-error --silent --location --proto '=https' "$1" -o "$scratch/tool.tar.gz"
  printf '%s  %s\n' "$2" "$scratch/tool.tar.gz" | sha256sum --check
  tar -xzf "$scratch/tool.tar.gz" -C "$scratch" "$tool"
}
case "$tool" in
  checkov)
    python -m venv "$scratch/venv"
    "$scratch/venv/bin/pip" install --disable-pip-version-check 'checkov==3.4.14'
    "$scratch/venv/bin/checkov" --directory terraform --framework terraform --compact --skip-download \
      --skip-check CKV_AWS_145 --skip-check CKV_AWS_144 --skip-check CKV_AWS_18 \
      --skip-check CKV2_AWS_252 --skip-check CKV2_AWS_10 --skip-check CKV2_AWS_11 \
      --skip-check CKV2_AWS_3 --skip-check CKV2_AWS_48 --skip-check CKV2_AWS_5 \
      --skip-check CKV2_AWS_61 --skip-check CKV2_AWS_62
    ;;
  trivy)
    fetch https://github.com/aquasecurity/trivy/releases/download/v0.77.0/trivy_0.77.0_Linux-64bit.tar.gz c9504e6ff8184b91e8e7266c84ad8538f76347f1e5488e07cb083855883cd9a6
    "$scratch/trivy" config --cache-dir "$scratch/cache" --severity HIGH,CRITICAL --exit-code 1 terraform
    ;;
  gitleaks)
    fetch https://github.com/gitleaks/gitleaks/releases/download/v8.30.1/gitleaks_8.30.1_linux_x64.tar.gz 551f6fc83ea457d62a0d98237cbad105af8d557003051f41f3e7ca7b3f2470eb
    "$scratch/gitleaks" dir --no-banner --redact --exit-code 1 .
    ;;
  actionlint)
    fetch https://github.com/rhysd/actionlint/releases/download/v1.7.12/actionlint_1.7.12_linux_amd64.tar.gz 8aca8db96f1b94770f1b0d72b6dddcb1ebb8123cb3712530b08cc387b349a3d8
    "$scratch/actionlint"
    ;;
  terraform-docs)
    fetch https://github.com/terraform-docs/terraform-docs/releases/download/v0.25.1/terraform-docs-v0.25.1-linux-amd64.tar.gz 246f1a3211c9dbbed4c4af82b856dbd40acda78816ac8cdb5203c2869b659c76
    for module in terraform/bootstrap terraform/environments terraform/modules/*; do
      "$scratch/terraform-docs" markdown table --output-file REFERENCE.md --output-mode replace --output-check "$module"
    done
    ;;
  *) exit 2 ;;
esac
