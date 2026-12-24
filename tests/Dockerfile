# The environment the reference images in tests/expected/ are rendered in.
# GitHub Actions runs the tests in it, and tests/run_in_docker.sh runs them
# in it locally.
FROM ubuntu:24.04
# Without this, apt-get waits for an answer to questions like the time zone.
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        'openscad=2021.01-*' imagemagick xvfb xauth python3 \
    && rm -rf /var/lib/apt/lists/*
