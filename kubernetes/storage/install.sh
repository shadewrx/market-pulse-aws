#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

helm repo add aws-ebs-csi-driver \
  https://kubernetes-sigs.github.io/aws-ebs-csi-driver

helm repo update

helm upgrade --install aws-ebs-csi-driver \
  aws-ebs-csi-driver/aws-ebs-csi-driver \
  --namespace kube-system \
  --version 2.69.0 \
  -f values.yaml

kubectl patch deployment ebs-csi-controller \
  -n kube-system \
  --type=strategic \
  --patch-file controller-patch.yaml

kubectl rollout status deployment/ebs-csi-controller \
  -n kube-system --timeout=180s

kubectl apply -f storageclass.yaml
