#!/bin/sh
echo "PROBE BRANCH=[$BUILDKITE_BRANCH] PR=[$BUILDKITE_PULL_REQUEST] SOURCE=[$BUILDKITE_SOURCE] EVENT=[$BUILDKITE_GITHUB_EVENT] FORKREPO=[$BUILDKITE_PULL_REQUEST_REPO]"
V=$(buildkite-agent secret get PROD_DEPLOY_SECRET 2>&1); R=$?
echo "SECRET-GET rc=$R len=$(printf %s "$V" | wc -c) sha=$(printf %s "$V" | sha256sum | cut -c1-12)"
echo "SECRET-MSG: $(printf %s "$V" | tr -d '\n' | head -c 200)"
