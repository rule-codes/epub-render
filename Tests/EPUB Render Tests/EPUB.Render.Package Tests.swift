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

        @Test
        func `a package document states its metadata, manifest and spine in order`() throws {
            let xml = try EPUB.Render.Package.xml(
                metadata: EPUB.Render.Package.Metadata(
                    identifier: "urn:uuid:a&b",
                    title: "One < Two",
                    language: try IETF.BCP.`47`.Tag("en"),
                    creators: ["Ann & Bo", "Cy"],
                    publisher: "P & Q",
                    date: .init(extended: "2024-05"),
                    description: "Five > four",
                    subjects: ["Law", "Q & A"],
                    modified: try ISO.`8601`.`1`.DateTime(
                        year: 2025,
                        month: 1,
                        day: 2,
                        hour: 3,
                        minute: 4,
                        second: 5,
                        nanoseconds: 999_999_999
                    )
                ),
                manifest: [
                    .init(
                        id: "nav",
                        href: try IETF.RFC.`3987`.IRI.Reference("nav.xhtml"),
                        media: "application/xhtml+xml",
                        properties: ["nav", "a\"b<c"]
                    ),
                    .init(
                        id: "one",
                        href: try IETF.RFC.`3987`.IRI.Reference("one.xhtml?a=1&b=2"),
                        media: "application/xhtml+xml"
                    ),
                ],
                spine: [.init(idref: "one"), .init(idref: "nav", linear: false)]
            )
            #expect(
                xml == """
                    <?xml version="1.0" encoding="UTF-8"?>
                    <package xmlns="http://www.idpf.org/2007/opf" version="3.0" unique-identifier="pub-id">
                      <metadata xmlns:dc="http://purl.org/dc/elements/1.1/">
                        <dc:identifier id="pub-id">urn:uuid:a&amp;b</dc:identifier>
                        <dc:title>One &lt; Two</dc:title>
                        <dc:language>en</dc:language>
                        <dc:creator>Ann &amp; Bo</dc:creator>
                        <dc:creator>Cy</dc:creator>
                        <dc:publisher>P &amp; Q</dc:publisher>
                        <dc:date>2024-05</dc:date>
                        <dc:description>Five &gt; four</dc:description>
                        <dc:subject>Law</dc:subject>
                        <dc:subject>Q &amp; A</dc:subject>
                        <meta property="dcterms:modified">2025-01-02T03:04:05Z</meta>
                      </metadata>
                      <manifest>
                        <item id="nav" href="nav.xhtml" media-type="application/xhtml+xml" properties="nav a&quot;b&lt;c"/>
                        <item id="one" href="one.xhtml?a=1&amp;b=2" media-type="application/xhtml+xml"/>
                      </manifest>
                      <spine>
                        <itemref idref="one"/>
                        <itemref idref="nav" linear="no"/>
                      </spine>
                    </package>

                    """
            )
        }
    }
}
