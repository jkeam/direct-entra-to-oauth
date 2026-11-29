# Backing Up

Before doing anything, let's backup the current configuration.

```shell
mkdir backup && cd backup
```

## Authentication

```shell
oc get authentications/cluster -o yaml > authentication.yaml
```

## Secret

In `authentication.yaml` look for the secret that is currently configured `spec.oidcProviders[0].oidcClients[0].clientSecret`; let's say it's named `entra-console-secret`

```shell
oc get secrets/entra-console-secret -o yaml > entra-console-secret.yaml
```

## OAuth

```shell
oc get oauths/cluster -o yaml > oauth-cluster.yaml
```

## RBAC

For ease of this tutorial, we are skipping this and relying on you to recreate all RBAC as required.
