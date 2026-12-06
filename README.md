# epub-render

Use this package when you need the text of the files inside an EPUB 3 publication: the container document (`EPUB.Render.Container`), the package document with its metadata, manifest and spine (`EPUB.Render.Package`), the navigation document (`EPUB.Render.Navigation`), and chapter content documents, either from an HTML view (`EPUB.Render.Chapter.Document`) or from a ready-made body string (`EPUB.Render.Chapter`). Every renderer returns a `Swift.String`; zipping those files into an `.epub` archive is left to the caller. The product and module are `EPUB Render` (`EPUB_Render`), and `EPUB.Render` holds a rendering's settings (`Context`) and result (`Output`). For the EPUB specification's own model, use swift-epub-standard (re-exported here as `W3C.EPUB`).

## Laws

- Every caller-supplied string written into element text or an attribute is XML-escaped (`&`, `<`, `>`, `"`, `'`), with three exceptions that are written verbatim: the `body` string given to `EPUB.Render.Chapter.xhtml`, the rendered content of `EPUB.Render.Chapter.Document`, and the `properties` of an `EPUB.Render.Package.Item`, which are joined with single spaces.
- The package document always declares version `3.0` and always names `pub-id` as its unique identifier, which is the id given to the `dc:identifier` element.
- Metadata elements appear in a fixed order: identifier, title, language, creators, publisher, date, description, subjects, then `dcterms:modified`. Optional values that are `nil` and empty lists produce no element. Creators, subjects, manifest items and spine items keep the order of their arrays.
- An `EPUB.Render.Package.Spine.Item` that is linear writes no `linear` attribute; one that is not writes `linear="no"`.
- No cross-file consistency is checked: spine idrefs are not matched against manifest ids, the navigation document's nav property is not added to the manifest for you, and stylesheet and navigation hrefs are not resolved.
- The navigation document always titles its table of contents "Table of Contents", whatever the language. Each `EPUB.Render.Navigation.Item` becomes a list item whose children form a nested ordered list; an item without children has no nested list, and an empty item list produces no list at all.
- The container document names exactly one rootfile, with media type `application/oebps-package+xml`.
- `EPUB.Render.date(year:month:day:hour:minute:second:)` takes each field as any integer type and always writes UTC with a trailing `Z`, zero-pads the year to four digits and the other fields to two, and does not check that the date exists.
