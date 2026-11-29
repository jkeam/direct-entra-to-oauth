# Microsoft Config

We need to create a new Entra config.

## App registration

1. Navigate to [portal.azure.com](https://portal.azure.com) and log in
2. In the accordian nav on the left, navigate to `Microsoft Entra ID`
3. In `Overview`, take note of the `Tenant ID`, copy and save it in a save place.  I will reference this value as `ENTRA_TENANT_ID`.
4. In the left nav, go to `Manage` -> `App Registrations`
5. At the top of the main page, click `+ New registration`
6. Fill out the form as follows:
    ```
    Name: openshift-oauth-entra
    Supported account types: Single tenant only
    Redirect URI (optional): Select a platform -> Web, URI -> https://oauth-openshift.apps.<domain_name>/oauth2callback/entra
    ```
7. Click `Register`
8. Click `Overview` and take note of the `Application (client) ID`.  I will refer to this value as `ENTRA_OAUTH_CLIENT_ID`

## Certificates & secrets

1. In the left nav, go to `Manage` -> `Certificates & secrets`
2. On the top of the main page, click `Client secrets`
3. Then click `+ New client secret`
4. Put whatever `Description` and `Expires` you want
5. Copy the `Value` and keep in a safe place.  I will reference this value as `ENTRA_OAUTH_CLIENT_SECRET` in the future.

## Token configuration

1. In the left nav, go to `Manage` -> `Token configuration`
2. On the top of the main page, click `+ Add optional claim`
3. In the wizard, fill out as follows:
    ```
    Token type: ID
    Check: email, family_name, given_name, preferred_username
    ```
4. Click `Add` to save

## API permissions

1. In the left nav, go to `Manage` -> `API permissions`
2. On the top of the main page, click `+ Add a permission`
3. Click `Microsoft Graph`
4. Click `Delegated permissions`
5. Select the following permissions
    ```
    Openid permissions: email, openid, profile
    User: User.Read
    ```
6. Click `Add permissions` to save
7. Click `Grand admin consent for <yourname>`
