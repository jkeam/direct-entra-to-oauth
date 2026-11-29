# OpenShift Config

Now we can create the OpenShift config.

## Client Secret

From the instructions in [microsoft_config](../microsoft_config/README.md), grab the `ENTRA_OAUTH_CLIENT_SECRET` and update [01-client-secret.yaml](./01-client-secret.yaml)

```shell
# after replacing the value, create the secret
oc apply -f ./01-client-secret.yaml
```

## Authentication

Reset the authentication that OpenShift is using back to OAuth.

```shell
oc apply -f ./02-authentication.yaml
```

Then wait 10 minutes.  You can periodically check on it:

```shell
oc get co kube-apiserver
```

## OAuth

From the instructions in [microsoft_config](../microsoft_config/README.md), grab the `ENTRA_OAUTH_CLIENT_ID` and `ENTRA_TENANT_ID` and update [client-secret.yaml](./client-secret.yaml)

```shell
# after replacing the values, update the oauth object
oc apply -f ./03-oauth.yaml
```

Then wait 10 minutes.  You can watch the progress:

```shell
oc get pods -n openshift-authentication -w
```

## RBAC

Look at [04-rbac.yaml](./04-rbac.yaml) and replace

1. line 4: `name: yourname-cluster-admin` with your own username
2. line 12: `youremail@example.com` with your own email

So for example, if your email was `jkeam@redhat.com`, the values would be

1. line 4: `name: jkeam-cluster-admin`
2. line 12: `jkeam@redhat.com`

```shell
# after replacing the values, update the oauth object
oc apply -f ./04-rbac.yaml
```
