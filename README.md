# Anurag Biotech Portfolio: Cloudflare setup

This repository bootstraps the existing TanStack Start portfolio from a versioned source archive. The application source and its Bun lockfile are in the archive; Cloudflare visitors do not need GitHub accounts to view the deployed site.

## Cloudflare Workers Builds settings

In Cloudflare Dashboard, select **Workers & Pages → Create → Workers → Import a repository**, then choose this repository.

- Root directory: `/`
- Build command: `bash cloudflare-build.sh`
- Deploy command: `cd anurag-biotech-cloudflare-deployment/app && ./node_modules/.bin/wrangler deploy`

The build script installs Bun if needed, downloads and validates the source archive, installs the locked dependencies (including the pinned Wrangler CLI), builds the app, and verifies the Worker entry and asset directory. The deploy command explicitly enters the app directory and invokes the locally installed Wrangler instead of asking npm to download a missing CLI during deployment.

**Important:** Cloudflare must preserve the extracted app directory and `node_modules` between the build and deploy steps for the separate-command setup to work. If the platform runs those phases in isolated filesystems, use a single combined build/deploy command in the dashboard (if supported), or change the workflow to a supported Cloudflare build pipeline that keeps the artifacts available. Do not assume directory changes inside the shell script affect the separate deploy command.

## Public access

After deployment, use the exact `workers.dev` URL shown by Cloudflare. Leave Cloudflare Access and other authentication gates disabled on that public hostname if you want anyone to browse without signing in. The existing Higgsfield URL remains unchanged until you decide to retire it.

Never commit API tokens, passwords, or private keys. A custom domain is optional.
