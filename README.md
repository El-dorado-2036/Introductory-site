# Anurag Biotech Portfolio: Cloudflare setup

This repository is being used as a bootstrap for the portfolio source package. The source package is downloaded during the Cloudflare build, so visitors do not need a GitHub account to view the deployed site.

## Cloudflare Workers Builds settings

In Cloudflare Dashboard, open **Workers & Pages → Create → Workers → Import a repository**, then select this repository.

Set:
- **Build command:** `bash cloudflare-build.sh`
- **Deploy command:** `cd anurag-biotech-cloudflare-deployment/app && npx wrangler deploy`

The script installs Bun, downloads the prepared source package, installs its workspace dependencies, and builds the TanStack Start app. The deploy command then publishes the Worker.

If Cloudflare's build environment does not preserve the extracted directory between build and deploy commands, use a single build command instead:
```bash
bash cloudflare-build.sh && cd anurag-biotech-cloudflare-deployment/app && npx wrangler deploy
```
and leave the separate deploy command empty if the dashboard allows it.

## Public access

After the Worker deploys, Cloudflare will show a `workers.dev` URL. Leave Cloudflare Access and other authentication gates disabled for that hostname if you want anyone to open the portfolio without signing in. The current Higgsfield URL remains unchanged until you decide to stop using it.

## Important

- The first external build still needs to run successfully before the new URL can be considered live.
- Never put Cloudflare API tokens, passwords, or private keys into this repository.
- A custom domain is optional; the assigned `workers.dev` URL is enough for public viewing.
