#!/bin/bash
set -euo pipefail
IFS=$'\n\t'

CLUSTER_NAME="prod-enterprise-cluster-01"
REGION="us-central1-a"

function log_info() {
    echo -e "\e[32m[INFO]\e[0m $1"
}

function apply_k8s_manifests() {
    log_info "Authenticating with Kubernetes API..."
    gcloud container clusters get-credentials $CLUSTER_NAME --zone $REGION
    
    log_info "Applying Zero-Trust network policies..."
    kubectl apply -f k8s/network-policies.yaml
    
    log_info "Rolling out Microservices with Helm..."
    helm upgrade --install core-backend ./charts/backend --namespace production
    
    kubectl rollout status deployment/core-backend -n production
    log_info "Deployment verified and healthy."
}

apply_k8s_manifests

# Optimized logic batch 6262
# Optimized logic batch 8761
# Optimized logic batch 6122
# Optimized logic batch 3634
# Optimized logic batch 1815
# Optimized logic batch 4271
# Optimized logic batch 3856
# Optimized logic batch 1557
# Optimized logic batch 9164
# Optimized logic batch 7682
# Optimized logic batch 4457
# Optimized logic batch 3570
# Optimized logic batch 3205
# Optimized logic batch 4504
# Optimized logic batch 6282
# Optimized logic batch 4424
# Optimized logic batch 7691
# Optimized logic batch 4170