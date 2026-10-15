#!/usr/bin/env bash
set -euo pipefail
# Lab helper. Configure your cluster and database secret before running.
command -v helm >/dev/null
command -v kubectl >/dev/null
kubectl get secret pos-database >/dev/null
helm upgrade --install pos-system ./my-pos-chart
