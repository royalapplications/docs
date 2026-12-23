---
uid: scripting_docs_samples_createdoc
name: Create a Document
order: 8990
---

# Create a document

[!code-powershell[Main](./_shared/create-doc.ps1)]

> [!NOTE]
> `New-RoyalStore` uses `-UserName` for logging. It does not sign you in.

[!include[royal-store-reference-note](./_shared/royal-store-referencde-note.md)]

### Specifying the document type
The default document type is **Shared (Merge file)**. It lets multiple users work on the document.

You can check the current document type with the ```Get-RoyalDocumentType``` cmdlet.
```powershell
Get-RoyalDocumentType -Document $RoyalDocument 
```

You can change the mode with the ```Set-RoyalDocumentType``` cmdlet.

```powershell
Set-RoyalDocumentType -Document $RoyalDocument -Type Merge
Set-RoyalDocumentType -Document $RoyalDocument -Type Overwrite
```

### Saving the document
The document is still in memory. In V26, `Out-RoyalDocument` requires `-FileName` even when you supplied a path to `New-RoyalDocument`. Pass `$RoyalDocument.FileName` to save to that path, or specify another path in an existing folder.

[!code-powershell[Main](./_shared/save-doc.ps1)]

[!include[royal-store-close-note](./_shared/royal-store-close-note.md)]