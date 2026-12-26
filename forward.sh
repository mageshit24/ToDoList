#!/usr/bin/env bash
trap 'kill 0' EXIT
forward() {
  while true; do
    kubectl -n todolist port-forward "svc/$1" "$2"
    echo "$1 forward stopped, retrying..."
    sleep 2
  done
}
forward backend 8000:8000 &
forward frontend 3001:3001 &
wait
