# epub-render

Use this package when you need the text of the files inside an EPUB 3 publication: the container document (EPUB.Render.Container), the package document with its metadata, manifest and spine (EPUB.Render.Package), the navigation document (EPUB.Render.Navigation), and chapter content documents, either from an HTML view...

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/epub-render", branch: "main")`
- `.product(name: "EPUB Render", package: "epub-render")`

## Products

- `EPUB Render` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### EPUB_Render

- `EPUB.Render` (enum)
- `EPUB.Render.Chapter` (enum)
- `EPUB.Render.Chapter.Document` (struct)
- `EPUB.Render.Container` (enum)
- `EPUB.Render.Context` (struct)
- `EPUB.Render.Navigation` (enum)
- `EPUB.Render.Navigation.Error` (enum)
- `EPUB.Render.Navigation.Item` (struct)
- `EPUB.Render.Output` (struct)
- `EPUB.Render.Package` (enum)
- `EPUB.Render.Package.Error` (enum)
- `EPUB.Render.Package.Item` (struct)
- `EPUB.Render.Package.Metadata` (struct)
- `EPUB.Render.Package.Spine` (enum)
- `EPUB.Render.Package.Spine.Item` (struct)
