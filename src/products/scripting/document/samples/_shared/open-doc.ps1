Import-Module RoyalDocument.PowerShell

$RoyalStore = New-RoyalStore -UserName ([Environment]::UserName)
$RoyalDocumentPath = Join-Path $HOME 'RoyalDocument-example.rtsz'
$RoyalDocument = Open-RoyalDocument -Store $RoyalStore -FileName $RoyalDocumentPath
