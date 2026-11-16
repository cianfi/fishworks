.PHONY: setup up down logs ps

setup:
	@command -v docker >/dev/null 2>&1 || { echo "Docker is required. Install Docker Desktop or Docker Engine first."; exit 1; }
	@docker compose version >/dev/null 2>&1 || { echo "Docker Compose V2 is required (docker compose)."; exit 1; }
	@mkdir -p config/jellyfin cache/jellyfin media
	@test -n "$$CLOUDFLARE_TUNNEL_TOKEN" || { echo "CLOUDFLARE_TUNNEL_TOKEN is not set. Add it to .envrc and run 'direnv allow'."; exit 1; }
	@docker compose up -d
	@echo "Jellyfin is starting at http://localhost:8080"

up:
	docker compose up -d

down:
	docker compose down

logs:
	docker compose logs -f

ps:
	docker compose ps
