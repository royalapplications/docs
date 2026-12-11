# Royal Apps Documentation
## Table of Contents
- [Royal Apps Documentation](#royal-apps-documentation)
  - [Table of Contents](#table-of-contents)
  - [Introduction](#introduction)
  - [Preview locally](#preview-locally)
  - [How to contribute](#how-to-contribute)
    - [Create an Issue](#create-an-issue)
    - [Use 'Improve this Doc'](#use-improve-this-doc)

## Introduction
Royal Apps Documentation is the one place where all the help content for almost all our products can be found. You can find documentation for:
- Royal TS for Windows
- Royal Server
- Royal TS for Mobile
- Royal Passwords
- Scripting
  - PowerShell Cmdlets
  - Object and Properties Reference
  - RoyalJSON (rJSON) for Dynamic Folders and Credentials

All content is written in markdown and the generated web site content is automatically created by [DocFX](https://dotnet.github.io/docfx/).

## Preview locally

With PowerShell 7 and DocFX on your PATH, run this from the repository root.

```powershell
pwsh -NoProfile -File ./src/products/docfx.ps1 -Serve
```

Open [http://localhost:8080/](http://localhost:8080/). The home page opens the current docs, and the Version dropdown lets you browse the two archived releases. Press Ctrl+C to stop the server.

## How to contribute
### Create an Issue
If you find a typo or have suggestions to improve our documentation, feel free to open a new github issue.

### Use 'Improve this Doc'
Click on the 'Improve this Doc' link on the page you want to improve. You will be redirected to the corresponding markdown page on the github repository. Edit the .md file by clicking on the Edit button and propose your changes using a pull request.
