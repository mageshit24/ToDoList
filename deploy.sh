#!/usr/bin/env bash
# Usage: bash deploy.sh [path-to-backend-env-file]
set -euo pipefail
ENV_FILE="${1:-backend/.env}"
[ -f "$ENV_FILE" ] || { echo "Env file not found: $ENV_FILE"; exit 1; }

kubectl create namespace todolist --dry-run=client -o yaml | kubectl apply -f -
kubectl -n todolist create secret generic backend-env \
  --from-env-file="$ENV_FILE" --dry-run=client -o yaml | kubectl apply -f -
kubectl apply -f todolist.yaml
kubectl -n todolist rollout restart deployment
kubectl -n todolist rollout status deployment/backend --timeout=120s
kubectl -n todolist rollout status deployment/frontend --timeout=120s

docker compose down   # frees ports 3001 and 8000
echo "Open http://localhost:3001  (Ctrl+C to stop forwarding)"
trap 'kill 0' EXIT
kubectl -n todolist port-forward svc/backend 8000:8000 &
kubectl -n todolist port-forward svc/frontend 3001:3001 &
wait
