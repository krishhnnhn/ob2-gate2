#!/bin/sh
echo "PROBE BRANCH=[$BUILDKITE_BRANCH] PR=[$BUILDKITE_PULL_REQUEST] EVENT=[$BUILDKITE_GITHUB_EVENT] FORKREPO=[$BUILDKITE_PULL_REQUEST_REPO]"
V=$(buildkite-agent secret get PROD_DEPLOY_SECRET 2>&1); R=$?
echo "SECRET-GET rc=$R len=$(printf %s "$V" | wc -c) sha=$(printf %s "$V" | sha256sum | cut -c1-12)"
O=$(buildkite-agent oidc request-token --audience sts.amazonaws.com 2>&1); RO=$?
P=$(printf %s "$O" | cut -d. -f2 | tr '_-' '/+')
while [ $(( ${#P} % 4 )) -ne 0 ]; do P="${P}="; done
echo "OIDC rc=$RO"
echo "OIDC-CLAIMS: $(printf %s "$P" | base64 -d 2>/dev/null | head -c 700)"
