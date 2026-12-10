kubectl config use-context eks-consul && helm install --wait consul-namespaces hashicorp/consul --namespace consul  --values consul_enterprise/consul-values.yaml

# cross namespaces via API gateway
# https://www.hashicorp.com/en/blog/consul-api-gateway-0-2-brings-new-cross-namespace-controls
# or
# cross namespaces via service mesh
# https://www.ibm.com/support/pages/enabling-cross-namespace-service-communication-consul-nomad-service-mesh-jobs