Installation and lifecycle of argocd itself should be managed by external service to avoid any potential risks. argocd-values.yaml contains values of helm-managed installation, but DOES NOT used by argocd in cluster.

### Cluster reinstallation

In case of reinstallation of cluster those actions should be done manually:
1. Install argocd in new cluster with helm chart and given values
2. Install sealed secrets with helm-chart using `k8s/infra/argocd/Applications/sealed-secret-install.yaml` file as a reference to grant argocd access to repo. Because connection secret is sealed.



### WIP

Installation of argo and sealed secrets should be bootstrapped via cluster-creation process (e.g. OpenTofu module)