#!/bin/sh
# Runs tests/run_tests.py in the same environment as GitHub Actions (see
# tests/Dockerfile), so the results match the reference images exactly.
# Needs Docker. Arguments are passed on, for example:
#
#   tests/run_in_docker.sh --check
#   tests/run_in_docker.sh --update test-pots
set -e
cd "$(dirname "$0")/.."
docker build --quiet --tag europanelmaker-tests - < tests/Dockerfile > /dev/null
exec docker run --rm --user "$(id -u):$(id -g)" --env HOME=/tmp \
    --volume "$PWD:/work" --workdir /work europanelmaker-tests \
    xvfb-run -a python3 tests/run_tests.py "$@"
