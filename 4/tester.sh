#!/bin/sh
set -eu

nginx_url=http://localhost:8084/
cache_url=http://localhost:8085/
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

curl -fsS "$nginx_url" > "$tmp/nginx.html"
curl -fsS -D "$tmp/headers" "$cache_url" > "$tmp/cache.html"

# проверяем HTTP-ответ и заголовки кэша
grep -Eq '^HTTP/[^ ]+ 200' "$tmp/headers"
grep -iq '^x-cache-status: HIT' "$tmp/headers"
grep -iq '^x-cache-updated-at: [0-9]' "$tmp/headers"
cmp "$tmp/nginx.html" "$tmp/cache.html"

cat "$tmp/headers"
echo "Тест пройден: Tarantool вернул страницу Nginx из кэша."
