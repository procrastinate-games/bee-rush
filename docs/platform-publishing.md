# Publishing this game

The source repository is procrastinate-games/bee-rush. GitHub Actions is the only production publisher. Cloudflare Workers Builds is disconnected.

Push main to run the game-specific checks, build, validate public/game.json, and smoke-test the built dist/ directory. The same artifact is deployed to the existing pg-bee-rush Worker. A successful live verification triggers the private procrastinate-games/pg-website portal to refresh its catalog.

Cloudflare and portal notification credentials come from organization Actions secrets. No per-game token setup is needed. New games start from procrastinate-games/game-template. Never put secrets in code or logs.

The public address is https://bee-rush.procrastinate.games/ (`useCustomDomain: true` in public/game.json). The owner approved this move on 2026-11-30, with progress starting fresh on the new address. Player save keys and formats and the Worker name are unchanged, and the workers.dev origin stays enabled with its old saves. Do not rename storage keys during platform maintenance. Read AGENTS.md before changing the game.
