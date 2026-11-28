helm repo add prometheus-community \
  https://prometheus-community.github.io/helm-charts

helm upgrade --install monitoring \
  prometheus-community/kube-prometheus-stack \
  --version 94.2.0 \
  --namespace monitoring \
  --create-namespace \
  -f values.yaml