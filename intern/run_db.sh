#!/bin/sh
# Mục 4.1.3 – chạy PostgreSQL bằng image có sẵn. Viết lệnh bên dưới.
# Script phải chạy được nhiều lần liên tiếp mà không lỗi.
set -e

docker rm -f db-thu >/dev/null 2>&1 || true

docker run -d \
  --name db-thu \
  --restart unless-stopped \
  -e POSTGRES_DB=khuyenmai \
  -e POSTGRES_USER=km \
  -e POSTGRES_PASSWORD=km2026 \
  -p 5432:5434 \
  -v pgdata-thu:/var/lib/postgresql/data \
  postgres:16-alpine