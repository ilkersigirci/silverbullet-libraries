#!/usr/bin/env bash
# Throwaway SilverBullet without accounts, for visual checks. The space folder is mounted read-only.
#
#   preview.sh start <space-dir> [--port 3399] [--prefix /notes] [--image IMAGE] [--name sb-theme-preview]
#   preview.sh stop  [--name sb-theme-preview]
#
# Match production: same --image tag (version) and --prefix (URL prefix). On success, prints the base URL.
# SilverBullet 3 always runs with spaces: a users.json of `{}` means no accounts, and the space's
# `access: write` lets anonymous visitors in (docs: Administration/Server/Dashboard#Servers without accounts).
set -euo pipefail

cmd=${1:-}
shift || true
name=sb-theme-preview
port=3399
prefix=""
image=${SB_IMAGE:-ghcr.io/silverbulletmd/silverbullet:latest}
space=""
while [ $# -gt 0 ]; do
  case $1 in
    --port) port=$2; shift 2 ;;
    --prefix) prefix=${2%/}; shift 2 ;;
    --image) image=$2; shift 2 ;;
    --name) name=$2; shift 2 ;;
    *) space=$1; shift ;;
  esac
done

[ -z "$prefix" ] || [ "${prefix#/}" != "$prefix" ] || prefix="/$prefix"   # ensure a leading slash

# Remove the container and the throwaway data folder recorded on it.
remove() {
  local old
  old=$(docker inspect -f '{{index .Config.Labels "sb-preview.data"}}' "$name" 2>/dev/null) || return 1
  docker rm -f "$name" >/dev/null
  case $old in */sb-preview-data.*) rm -rf "$old" ;; esac
}

case $cmd in
  start)
    [ -d "$space" ] || { echo "usage: $0 start <space-dir> [...]" >&2; exit 2; }
    remove || true
    data=$(mktemp -d -t sb-preview-data.XXXXXX)
    echo '{}' >"$data/users.json"
    cat >"$data/spaces.json" <<EOF
{ "preview": { "name": "Preview", "folder": "/space", "binding": { "prefix": "${prefix:-/}" }, "access": "write" } }
EOF
    chmod 600 "$data"/*.json   # the server runs as the data folder's owner and warns about wider modes
    docker run -d --name "$name" --label "sb-preview.data=$data" -p "127.0.0.1:$port:3000" \
      -e SB_DISABLE_SERVICE_WORKER=1 -e SB_UPDATE_CHECK=0 \
      -v "$data":/data -v "$(cd "$space" && pwd)":/space:ro \
      "$image" >/dev/null
    url="http://127.0.0.1:$port$prefix"
    for _ in $(seq 60); do
      if curl -sf -o /dev/null "$url/.client/main.css"; then echo "$url"; exit 0; fi
      sleep 1
    done
    echo "SilverBullet did not come up at $url" >&2
    docker logs --tail 30 "$name" >&2
    exit 1
    ;;
  stop)
    remove && echo "removed $name"
    ;;
  *)
    sed -n '2,7p' "$0" >&2
    exit 2
    ;;
esac
