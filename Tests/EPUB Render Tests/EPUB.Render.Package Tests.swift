import IETF_BCP_47
import IETF_RFC_3987
import ISO_8601_1
import Testing

@testable import EPUB_Render

enum `EPUB.Render.Package Tests` {}

extension `EPUB.Render.Package Tests` {
    @Suite
    struct `Package document` {

        static func metadata() throws -> EPUB.Render.Package.Metadata {
            EPUB.Render.Package.Metadata(
                identifier: "urn:uuid:example",
                title: "Example",
                language: try IETF.BCP.`47`.Tag("en"),
                modified: try ISO.`8601`.`1`.DateTime(year: 2025, month: 1, day: 2)
            )
        }

        @Test
        func `manifest properties are escaped`() throws {
            let item = EPUB.Render.Package.Item(
                id: "nav",
                href: try IETF.RFC.`3987`.IRI.Reference("nav.xhtml"),
                media: "application/xhtml+xml",
                properties: ["nav", "a\"b<c"]
            )
            let xml = try EPUB.Render.Package.xml(metadata: try Self.metadata(), manifest: [item], spine: [])
            #expect(xml.contains("properties=\"nav a&quot;b&lt;c\""))
        }

        @Test
        func `a spine idref without a manifest item is rejected`() throws {
            let item = EPUB.Render.Package.Item(
                id: "chapter1",
                href: try IETF.RFC.`3987`.IRI.Reference("chapter1.xhtml"),
                media: "application/xhtml+xml"
            )
            let metadata = try Self.metadata()
            #expect(throws: EPUB.Render.Package.Error.unknownSpineItem(idref: "chapter2")) {
                try EPUB.Render.Package.xml(
                    metadata: metadata,
                    manifest: [item],
                    spine: [.init(idref: "chapter1"), .init(idref: "chapter2")]
                )
            }
        }

        @Test
        func `a spine idref naming a manifest item is written`() throws {
            let item = EPUB.Render.Package.Item(
                id: "chapter1",
                href: try IETF.RFC.`3987`.IRI.Reference("chapter1.xhtml"),
                media: "application/xhtml+xml"
            )
            let xml = try EPUB.Render.Package.xml(
                metadata: try Self.metadata(),
                manifest: [item],
                spine: [.init(idref: "chapter1")]
            )
            #expect(xml.contains("<itemref idref=\"chapter1\"/>"))
        }
    }
}
