---
uid: scripting_docs_samples_opendoc
name: Open a Document
order: 9000
---

# Open an existing document

This example opens the file you saved in [Create a Document](create-document.md). To open a different file, change `$RoyalDocumentPath`.

[!code-powershell[Main](./_shared/open-doc.ps1)]

[!include[royal-store-reference-note](./_shared/royal-store-referencde-note.md)]

To save changes to the same file, pass its path to `Out-RoyalDocument` with `-FileName`, then close the document.

[!code-powershell[Main](./_shared/save-doc.ps1)]

[!include[royal-store-close-note](./_shared/royal-store-close-note.md)]