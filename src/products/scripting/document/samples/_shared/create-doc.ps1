Import-Module RoyalDocument.PowerShell

$RoyalStore = New-RoyalStore -UserName ([Environment]::UserName)
$RoyalDocumentPath = Join-Path $HOME 'RoyalDocument-example.rtsz'
$RoyalDocument = New-RoyalDocument -Store $RoyalStore -Name 'Example' -FileName $RoyalDocumentPath
