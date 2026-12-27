
#!/bin/bash

set -Eeuo pipefail

# On the project root
PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$PROJECT_DIR"

BACKUP_DIR="$PROJECT_DIR/backups"
DATE=$(date +"%Y-%m-%d_%H-%M-%S")

mkdir -p "$BACKUP_DIR"

BACKUP_FILE="$BACKUP_DIR/green_goodies_$DATE.sql"

echo "Starting backup..."

docker compose --env-file .env.local exec -T database \
    sh -c 'pg_dump -U "$POSTGRES_USER" "$POSTGRES_DB"' \
    > "$BACKUP_FILE"

echo "Save completed : $BACKUP_FILE"

# Keep the seven latest backups
find "$BACKUP_DIR" -maxdepth 1 -name '*.sql' \
    -type f -print0 |
    xargs -0 ls -t |
    tail -n +8 |
    while IFS= read -r file; do
        rm -- "$file"
    done

echo "Oldest backups removed."
