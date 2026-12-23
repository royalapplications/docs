# Save to the current path before closing the document.
Out-RoyalDocument -Document $RoyalDocument -FileName $RoyalDocument.FileName
Close-RoyalDocument -Document $RoyalDocument