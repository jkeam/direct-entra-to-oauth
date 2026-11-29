# Optional Cleanup

We can do some cleanup to remove the previous configs from the direct OIDC connect.  Don't do this cleanup until the OAuth works first though.

## Secret

From the instructions in [backing_up](../backing_up/README.md) you would have backed up the secret into a file named `entra-console-secret.yaml`.  Let's delete this now.

```shell
oc delete -f entra-console-secret.yaml
```

## Old RBAC

All previous ClusterRoleBindings will have a prefix of `entra:`, here's an example:

```yaml
kind: ClusterRoleBinding
apiVersion: rbac.authorization.k8s.io/v1
metadata:
  name: jpkeam-cluster-admin
subjects:
  - kind: User
    apiGroup: rbac.authorization.k8s.io
    name: 'entra:jpkeam@gmail.com'
roleRef:
  apiGroup: rbac.authorization.k8s.io
  kind: ClusterRole
  name: cluster-admin
```

Find those and delete them.  I've included an example bash script you can use named [./cleanup-rbac.sh](./cleanup-rbac.sh)
