# RoyalDocument PowerShell Module
## about_RoyalDocument.PowerShell

# SHORT DESCRIPTION

Describes how to use PowerShell to create and modify Royal TS/X documents (.rtsz files).

# LONG DESCRIPTION

The PowerShell module can be used on Windows, macOS and Linux (using PowerShell Core). There is no need to install Royal TS/X or to apply a license in order to use the PowerShell module. Simply install the module and import it in your scripts.

# EXAMPLES

## SETUP
The PowerShell module is available for free on the PowerShell Gallery:
https://www.powershellgallery.com/packages/RoyalDocument.PowerShell

Install the latest module on your system using this command:
```powershell
Install-Module -Name RoyalDocument.PowerShell
```
Import the module into your PowerShell session.
```powershell
Import-Module RoyalDocument.PowerShell
```

## FIRST STEPS
A RoyalStore keeps track of open Royal TS/X documents. Create a store, then create a document in memory and give it a path in your home directory.

```powershell
$store = New-RoyalStore -UserName ([Environment]::UserName)
$newDocumentPath = Join-Path $HOME 'RoyalDocument-example.rtsz'
$newDocument = New-RoyalDocument -Store $store -Name 'Example' -FileName $newDocumentPath
```

## WORKING WITH OBJECTS
Add a folder and a Windows Events connection to the document.

```powershell
$folder = New-RoyalObject -Folder $newDocument -Type RoyalFolder -Name 'DMZ'
$events = New-RoyalObject -Folder $folder -Type RoyalWindowsEventsConnection -Name 'Windows Events'
$events.URI = 'events.example.com'
```

Use tab completion with -Type for the built-in list. For other classes, such as RoyalProxmoxConnection, pass the class name to -TypeString.

## SAVING A DOCUMENT
Out-RoyalDocument requires -FileName in V26, even when the document already has a path. Choose an existing folder. Close the document after saving it.

```powershell
Out-RoyalDocument -Document $newDocument -FileName $newDocument.FileName
Close-RoyalDocument -Document $newDocument
```

## UPGRADING TO V26
Set-RoyalDocumentPassword uses -NewPassword for unattended changes. Use -Interactive to enter passwords and confirm the change at the prompt.

Get-RoyalObjectCustomProperty returns IDs as strings. Use the original ID when reading, removing or reordering a property. Set-RoyalObjectCustomProperty -Id still expects a GUID. For other IDs, pass the property object to -CustomProperty.

Use RoyalCredential.MfaTotpSecret in place of the deprecated RoyalCredential.MfaTotpGeneratorSecret. Existing values migrate when you open the document.

# SEE ALSO
Use Get-Help New-RoyalObject -Examples for more examples and Get-RoyalPropertyHelp to find connection settings.
