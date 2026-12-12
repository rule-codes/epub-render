#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import EPUB_Render
    import HTML
    import HTML_Render
    import IETF_BCP_47
    import IETF_RFC_3987
    import ISO_8601
    import Testing

    extension Allocations {

        @Test
        func `EPUB Render Chapter Document`() throws {
            let language = try IETF.BCP.`47`.Tag("en")
            Self.record("EPUB.Render.Chapter.Document.init(title:language:stylesheets:content:)", expected: 0) {
                Benchmark.consume(EPUB.Render.Chapter.Document(title: "One", language: language) { "Text" })
            }
            let document = EPUB.Render.Chapter.Document(title: "One", language: language) { "Text" }
            Self.record("EPUB.Render.Chapter.Document.xhtml()", expected: 9) {
                Benchmark.consume(document.xhtml())
            }
        }

        @Test
        func `EPUB Render Chapter xhtml`() throws {
            let language = try IETF.BCP.`47`.Tag("en")
            Self.record("EPUB.Render.Chapter.xhtml(title:body:language:stylesheets:)", expected: 5) {
                Benchmark.consume(EPUB.Render.Chapter.xhtml(title: "One", body: "<p>Text</p>", language: language))
            }
        }

        @Test
        func `EPUB Render Package Metadata`() throws {
            let language = try IETF.BCP.`47`.Tag("en")
            let modified = try ISO.`8601`.DateTime(year: 2025, month: 1, day: 2)
            Self.record(
                "EPUB.Render.Package.Metadata.init(identifier:title:language:creators:publisher:date:description:subjects:modified:)",
                expected: 0
            ) {
                Benchmark.consume(
                    EPUB.Render.Package.Metadata(
                        identifier: "urn:uuid:example",
                        title: "Example",
                        language: language,
                        modified: modified
                    )
                )
            }
        }

        @Test
        func `EPUB Render Container xml`() throws {
            let path = try IETF.RFC.`3987`.IRI.Reference("OEBPS/content.opf")
            Self.record("EPUB.Render.Container.xml(packagePath:)", expected: 1) {
                Benchmark.consume(EPUB.Render.Container.xml(packagePath: path))
            }
        }

        @Test
        func `EPUB Render Navigation`() throws {
            let href = try IETF.RFC.`3987`.IRI.Reference("one.xhtml")
            Self.record("EPUB.Render.Navigation.Item.init(title:href:children:)", expected: 0) {
                Benchmark.consume(EPUB.Render.Navigation.Item(title: "One", href: href))
            }
            let items = [EPUB.Render.Navigation.Item(title: "One", href: href)]
            let language = try IETF.BCP.`47`.Tag("en")
            Self.record("EPUB.Render.Navigation.xhtml(title:heading:items:language:)", expected: 8) {
                do {
                    Benchmark.consume(
                        try EPUB.Render.Navigation.xhtml(title: "Book", heading: "Contents", items: items, language: language)
                    )
                } catch {}
            }
        }

        @Test
        func `EPUB Render Package`() throws {
            let href = try IETF.RFC.`3987`.IRI.Reference("one.xhtml")
            Self.record("EPUB.Render.Package.Item.init(id:href:media:properties:)", expected: 0) {
                Benchmark.consume(EPUB.Render.Package.Item(id: "one", href: href, media: "application/xhtml+xml"))
            }
            let metadata = EPUB.Render.Package.Metadata(
                identifier: "urn:uuid:example",
                title: "Example",
                language: try IETF.BCP.`47`.Tag("en"),
                modified: try ISO.`8601`.DateTime(year: 2025, month: 1, day: 2)
            )
            let manifest = [EPUB.Render.Package.Item(id: "one", href: href, media: "application/xhtml+xml")]
            let spine = [EPUB.Render.Package.Spine.Item(idref: "one")]
            Self.record("EPUB.Render.Package.xml(metadata:manifest:spine:)", expected: 17) {
                do {
                    Benchmark.consume(try EPUB.Render.Package.xml(metadata: metadata, manifest: manifest, spine: spine))
                } catch {}
            }
        }

        @Test
        func `EPUB Render Output`() {
            let data = [Byte](repeating: Byte(bitPattern: 0x50), count: 4)
            Self.record("EPUB.Render.Output.init(data:)", expected: 0) {
                Benchmark.consume(EPUB.Render.Output(data: data))
            }
        }

        @Test
        func `EPUB Render Context`() {
            Self.record("EPUB.Render.Context.init(version:ncx:compression:)", expected: 0) {
                Benchmark.consume(EPUB.Render.Context(version: .v3_3, ncx: true, compression: 9))
            }
        }
    }
#endif
