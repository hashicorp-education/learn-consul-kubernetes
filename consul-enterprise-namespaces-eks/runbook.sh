kubectl config use-context eks-consul && helm install --wait consul-namespaces hashicorp/consul --namespace consul  --values consul_enterprise/consul-values.yaml

# cross namespaces via API gateway
# https://www.hashicorp.com/en/blog/consul-api-gateway-0-2-brings-new-cross-namespace-controls
# or
# cross namespaces via service mesh
# https://www.ibm.com/support/pages/enabling-cross-namespace-service-communication-consul-nomad-service-mesh-jobs

$ kubectl get svc -n consul consul-namespaces-dns-proxy --output jsonpath='{.spec.clusterIP}'
172.20.141.13

$ kubectl edit configmap coredns --namespace kube-system
```
apiVersion: v1
data:
  Corefile: |
    .:53 {
        {...}
    }
    consul {
        errors
        cache 30
        forward . 172.20.141.13
    }
```

$ kubectl create namespace frontend
namespace/frontend created
$ kubectl create namespace backend
namespace/backend created

kubectl apply -f consul_enterprise/fakeservice

$ export CONSUL_HTTP_ADDR="https://$(kubectl get svc -n consul consul-namespaces-ui -o 'jsonpath={ .status.loadBalancer.ingress[0].hostname}'):443"

$ ACL_TOKEN=$(kubectl get secret consul-namespaces-bootstrap-acl-token --namespace consul --template '{{ .data.token | base64decode }}') && echo "${ACL_TOKEN}"
