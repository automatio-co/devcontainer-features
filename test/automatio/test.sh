#!/bin/bash
# Run by "devcontainer features test" as the user of the container.
set -e
# shellcheck source=/dev/null
source dev-container-features-test-lib
check "the command runs" automatio --version
check "it is on the path of every user" test "$(command -v automatio)" = /usr/local/bin/automatio
check "bash completion" test -s /etc/bash_completion.d/automatio
check "a made-up key reaches the API" bash -c "AUTOMATIO_API_KEY=aut_FAKE_madeUp automatio search hello 2>&1 | grep 'does not know this API key'"
reportResults
