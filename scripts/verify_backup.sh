#!/usr/bin/env bash
# Перевірка цілісності та повноти останньої резервної копії у тимчасовій БД
set -euo pipefail
cd "$(dirname "$0")/.."
source .env

DB="${MYSQL_DATABASE:-TechShop}"
VERIFY_DB="${DB}_verify"
BACKUP_DIR="${BACKUP_DIR:-./backups}"

BACKUP_FILE="${1:-$(ls -1t "$BACKUP_DIR"/${DB}_*.sql.gz 2>/dev/null | head -n 1)}"

if [[ -z "$BACKUP_FILE" || ! -f "$BACKUP_FILE" ]]; then
  echo "Помилка: файл резервної копії не знайдено."
  exit 1
fi

echo "Перевірка копії: $BACKUP_FILE"

docker compose exec -T -e MYSQL_PWD="$MYSQL_ROOT_PASSWORD" primary mysql -uroot -e "DROP DATABASE IF EXISTS ${VERIFY_DB}; CREATE DATABASE ${VERIFY_DB};"
gunzip -c "$BACKUP_FILE" | docker compose exec -T -e MYSQL_PWD="$MYSQL_ROOT_PASSWORD" primary mysql -uroot "${VERIFY_DB}"

TABLES=$(docker compose exec -T -e MYSQL_PWD="$MYSQL_ROOT_PASSWORD" primary mysql -N -uroot -e "SHOW TABLES FROM ${DB};" | tr -d '\r')

printf "%-18s %10s %10s   %s\n" "TABLE" "ORIGINAL" "RESTORED" "RESULT"
MISMATCH=0

for TBL in $TABLES; do
  ORIG_CNT=$(docker compose exec -T -e MYSQL_PWD="$MYSQL_ROOT_PASSWORD" primary mysql -N -uroot -e "SELECT COUNT(*) FROM ${DB}.${TBL};" | tr -d '\r')
  REST_CNT=$(docker compose exec -T -e MYSQL_PWD="$MYSQL_ROOT_PASSWORD" primary mysql -N -uroot -e "SELECT COUNT(*) FROM ${VERIFY_DB}.${TBL};" | tr -d '\r')

  if [[ "$ORIG_CNT" == "$REST_CNT" ]]; then
    STATUS="OK"
  else
    STATUS="MISMATCH"
    MISMATCH=1
  fi
  printf "%-18s %10s %10s   %s\n" "$TBL" "$ORIG_CNT" "$REST_CNT" "$STATUS"
done

docker compose exec -T -e MYSQL_PWD="$MYSQL_ROOT_PASSWORD" primary mysql -uroot -e "DROP DATABASE IF EXISTS ${VERIFY_DB};"

if [[ "$MISMATCH" -eq 0 ]]; then
  echo "Копія придатна до відновлення."
  exit 0
else
  echo "УВАГА: виявлено розбіжності у кількості записів!"
  exit 1
fi