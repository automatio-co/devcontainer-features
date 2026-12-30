#!/bin/bash
set -e
# shellcheck source=/dev/null
source dev-container-features-test-lib
check "the version asked for" bash -c "automatio --version | grep 1.0.0"
reportResults
