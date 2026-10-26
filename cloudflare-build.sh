#!/usr/bin/env bash
set -Eeuo pipefail

ARCHIVE_URL="https://d2ol7oe51mr4n9.cloudfront.net/user_38o4ausLRpfREYkItaa1ufzOf2y/f4a1cfe9-bfc2-4e75-a547-a4c059b6a460.zip"
ARCHIVE="anurag-biotech-cloudflare-deployment.zip"
APP_DIR="anurag-biotech-cloudflare-deployment/app"

fail() {
  printf 'ERROR: %s\n' "$*" >&2
  exit 1
}

echo "Preparing Bun..."
if ! command -v bun >/dev/null 2>&1; then
  curl --fail --location --silent --show-error https://bun.sh/install | bash
  export BUN_INSTALL="${BUN_INSTALL:-$HOME/.bun}"
  export PATH="$BUN_INSTALL/bin:$PATH"
fi
command -v bun >/dev/null 2>&1 || fail "Bun installation did not provide a bun executable."

echo "Downloading the portfolio source archive..."
curl --fail --location --silent --show-error "$ARCHIVE_URL" --output "$ARCHIVE"
test -s "$ARCHIVE" || fail "Downloaded archive is missing or empty."
unzip -tq "$ARCHIVE" || fail "Portfolio archive is invalid."

echo "Extracting portfolio source..."
unzip -q -o "$ARCHIVE"
test -d "$APP_DIR" || fail "Expected application directory not found: $APP_DIR"
test -f "$APP_DIR/package.json" || fail "Application package.json is missing."
test -f "$APP_DIR/bun.lock" || fail "Application Bun lockfile is missing."
test -f "$APP_DIR/wrangler.jsonc" || fail "Cloudflare Worker configuration is missing."

cd "$APP_DIR"
echo "Installing locked dependencies..."
bun install --frozen-lockfile
test -x node_modules/.bin/wrangler || fail "Wrangler binary was not installed from the locked dependencies."

echo "Building production client and Worker bundles..."
bun run build
test -s dist/server/server.js || fail "Expected SSR Worker entry dist/server/server.js was not generated."
test -d dist/client || fail "Expected client assets directory dist/client was not generated."

echo "Portfolio build and deployment prerequisites completed."
echo "The Cloudflare deploy command must run from: $APP_DIR"
