#!/usr/bin/env bash
set -euo pipefail

ARCHIVE_URL="https://d2ol7oe51mr4n9.cloudfront.net/user_38o4ausLRpfREYkItaa1ufzOf2y/a915aff9-9762-41ed-a4ff-d5f5f7a0d832.zip"
ARCHIVE="anurag-biotech-cloudflare-deployment.zip"

echo "Installing Bun for the portfolio build..."
npm install --global bun

echo "Downloading the prepared portfolio source..."
curl --fail --location --silent --show-error "$ARCHIVE_URL" --output "$ARCHIVE"
unzip -q -o "$ARCHIVE"

cd anurag-biotech-cloudflare-deployment/app
bun install
bun run build

echo "Portfolio build finished. Deploy command should run from this directory:"
echo "npx wrangler deploy"
