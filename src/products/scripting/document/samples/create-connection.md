---
uid: scripting_docs_samples_createconnection
name: Create a Connection
order: 8980
---

# Create a new connection

[!code-powershell[Main](./_shared/create-doc.ps1)]

### Remote Desktop

```powershell
# Create a new folder for storing our demo server connection object
$Folder = New-RoyalObject -Folder $RoyalDocument -Type RoyalFolder -Name 'RoyalDocument.PowerShell example'

# Create a new Remote Desktop (RDP) Connection
$RDS = New-RoyalObject -Folder $Folder -Type RoyalRDSConnection -Name "name of the connection" -Description "demo server"

# Configure the connection URI (hostname) via cmdlet
Set-RoyalObjectValue -Object $RDS -Property URI -Value srv01.demo.local

# Configure the connection directly
$creator = "scriptuser"
$RDS.CreatedBy = $creator
$RDS.ModifiedBy = $creator
```

### Proxmox VE

Use `-TypeString` to create a [Proxmox VE management connection](../../objects/connections/royalproxmoxconnection.md). This class is not in the `-Type` list.

```powershell
$proxmox = New-RoyalObject -Folder $Folder -TypeString RoyalProxmoxConnection -Name 'Proxmox VE'
```

### Save the document

Save the document to its current path and close it.

[!code-powershell[Main](./_shared/save-doc.ps1)]