---
uid: scripting_docs_samples_workingwithcredentials
name: Working with Credentials
order: 8970
---

# Working with Credentials

You can specify credentials for a connection or folder in several ways.

1. Do not use any credentials - no credentials are defined and the 
connection might ask for credentials (See example 1)
2. Use credentials from parent folder - this delegates the lookup for a 
credential to a parent folder in the current document
3. Specify username and password - stores the information directly on the connection
object (see example 3)
4. Use an existing credential - this references another credential via ID. This
ID is searched in all open documents in the current Royal Store.  (see example 4)
5. Specify a credential name - this references another credential via name. This
name is searched in all open documents in the current Royal Store. (see example 5)


Start with an open document in `$RoyalDocument`. Create a connection, then choose one of the five alternatives below.

```powershell
$exampleRDPConnection = New-RoyalObject -Folder $RoyalDocument -Type RoyalRDSConnection -Name 'Example'
```

In V26, scripts that use a [credential object](../../objects/organization/royalcredential.md) for time-based one-time passwords should use `RoyalCredential.MfaTotpSecret`. The module migrates the deprecated `MfaTotpGeneratorSecret` value when opening the document.

```powershell
################################################################################
# example 1: Do not specify any credentials
################################################################################
$exampleRDPConnection.CredentialMode = 0

################################################################################
# example 2: Use Credential from parent folder
################################################################################
$exampleRDPConnection.CredentialFromParent = $true

################################################################################
# Example 3. Specify credentials on the connection
################################################################################
$credential = Get-Credential
$exampleRDPConnection.CredentialFromParent = $false
$exampleRDPConnection.CredentialMode = 2
$exampleRDPConnection.CredentialUsername = $credential.UserName
$exampleRDPConnection.CredentialPassword = $credential.GetNetworkCredential().Password
$exampleRDPConnection.CredentialAutologon = $true

################################################################################
# example 4: Use another Credential object (=reference it, it has to be open in 
# Royal TS/X / a RoyalStore)
################################################################################
$exampleRDPConnection.CredentialMode = 3
$exampleRDPConnection.CredentialId = "12345678-d89a-434e-b42d-ae3985f2ceb1"
# Keep the domain portion of the username
$exampleRDPConnection.CredentialOmitDomain = $false 
# Royal TSX will use it to logon automatically
$exampleRDPConnection.CredentialAutologon = $true 

################################################################################
# example 5: Specify a credential Name (=reference it, it has to be open in 
# Royal TS/X aka a RoyalStore)
################################################################################
$exampleRDPConnection.CredentialMode = 4
#any Name from a credential object
$exampleRDPConnection.CredentialName = "credential-name" 
# Keep the domain portion of the username
$exampleRDPConnection.CredentialOmitDomain = $false
# Royal TSX will use it to logon automatically 
$exampleRDPConnection.CredentialAutologon = $true 
```