# Logout

If logging out of the OpenShift web console doesn't work, this means that the log out, while clearing out the OpenShift session, doesn't clear the Microsoft session, causing you go log back in immediately.  We can fix this so the log out propagates correctly.

## General

Grab the OpenShift console URL and save it.  It will look something like `https://console-openshift-console.apps.cluster-name.yourdomain.com`.  I will reference this value as `OPENSHIFT_CONSOLE_URL`.

## Microsoft Config

We need to allow our OAuth client to be able to redirect to the `OPENSHIFT_CONSOLE_URL`.

1. In portal.azure.com, in the accordian menu, look for `Microsoft Entra ID`
2. In the left menu, `Manage` -> `App registrations`
3. Click `All applications` and click your app registration you created earlier
4. Click `Authentication (Preview)`
5. On the main page, click `+ Add Redirect URI`
6. Select `Web` and paste in your `OPENSHIFT_CONSOLE_URL`
7. Click `Configure` to save

## OpenShift Config

Now we need to set the Microsoft logout endpoint so OpenShift knows how to propagate the log out.

Edit [./console.yaml](./console.yaml), replace:

1. `ENTRA_TENANT_ID` which you can get from the instructions in [microsoft_config](../microsoft_config/README.md)
2. `OPENSHIFT_CONSOLE_URL`

Then apply the changes

```shell
oc apply -f ./console.yaml
```

Watch for the changes to rollout:

```shell
oc get pods -n openshift-console -w
```

## Test

Test logging out again and everything should work just fine now.
