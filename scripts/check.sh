#!/usr/bin/env bash
set -euo pipefail
terraform fmt -check -recursive
terraform init -backend=false -input=false > /dev/null
terraform validate
tflint --recursive
checkov -d . --quiet --compact
