# fishworks

Docker Compose configuration for the Content Management System at
https://cms.cianfish.co.uk. It runs Jellyfin and a Cloudflare Tunnel connector.

## First-time setup

1. Install Docker Desktop (or Docker Engine with the Compose V2 plugin).
2. In the Cloudflare Zero Trust dashboard, create a **remotely managed tunnel**
   and copy its token.
3. Add the token to `.envrc`:

   ```sh
   export CLOUDFLARE_TUNNEL_TOKEN="your-tunnel-token"
   ```

   Then run `direnv allow` from this directory so the variable is exported to
   your shell.
4. From this directory, run:

   ```sh
   make setup
   ```

   The command checks that the token is available, creates the local data
   directories, and starts both containers.
5. In the tunnel's Cloudflare dashboard, add a public hostname and set its
   service to `http://jellyfin:8096`. Both containers share the Compose network,
   so Cloudflare can reach Jellyfin by its service name.

Jellyfin is also available locally at http://localhost:8080. Put media files in
`media/`; the container mounts that directory read-only at `/media`. Jellyfin
configuration and cache are persisted under `config/jellyfin/` and
`cache/jellyfin/`.

## Useful commands

- `make up` — start the containers
- `make down` — stop and remove the containers
- `make logs` — follow container logs
- `make ps` — show container status
