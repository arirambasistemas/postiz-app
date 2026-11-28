# Environment variable catalog

The authoritative catalog is [`.env.example`](../.env.example). It contains
every variable read by the application source, grouped by feature, with safe
defaults or empty placeholders. Values prefixed with `NEXT_PUBLIC_` are public
and are embedded in the browser bundle during `docker build`; secrets must
never use that prefix.

For Docker Compose, copy [`.env.docker.example`](../.env.docker.example) to
`.env.docker`. It contains only the variables required to start the complete
local stack. Optional integrations can be copied from `.env.example` as they
are enabled.

Run `pnpm run env:check` after adding or renaming an environment variable. The
check scans `apps/` and `libraries/` and fails when a variable used by source
code is absent from the catalog.

## Running locally without login

Add the `docker-compose.local-no-login.yaml` override to skip the sign up and
login screens. It sets `LOCAL_AUTO_LOGIN=true`, binds the port to `127.0.0.1`
and signs you in as a built-in `local@postiz.local` account, created on the
first visit:

```bash
docker compose --env-file .env.docker -f docker-compose.yaml -f docker-compose.local-no-login.yaml up --build -d
```

The backend refuses the shortcut unless `FRONTEND_URL` is a loopback address.
Never use it on a server: anyone who can reach the app gets a session.

## Precedence

1. Variables passed directly to the container override all other values.
2. Compose loads runtime values from `POSTIZ_ENV_FILE` (default:
   `.env.docker`).
3. `NEXT_PUBLIC_*` build arguments come from the file passed to Compose with
   `--env-file`; changing one requires rebuilding the image.

Do not commit `.env` or `.env.docker`. Both are excluded from Git and from the
Docker build context.

The production frontend build is memory intensive. Allocate at least 6 GB to
the Docker VM/host. `NODE_MAX_OLD_SPACE_SIZE` controls the Node.js heap used by
the build and defaults to 4096 MB.
