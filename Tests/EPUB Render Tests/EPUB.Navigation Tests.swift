import IETF_BCP_47
import IETF_RFC_3987
import Testing

@testable import EPUB_Render

enum `EPUB.Navigation Tests` {}

extension `EPUB.Navigation Tests` {
    @Suite
    struct `Navigation document` {

        @Test
        func `an empty item list is rejected`() throws {
            let language = try IETF.BCP.`47`.Tag("en")
            #expect(throws: EPUB.Navigation.Error.empty) {
                try EPUB.Navigation.xhtml(title: "Book", heading: "Contents", items: [], language: language)
            }
        }

        @Test
        func `the heading is the one given`() throws {
            let xhtml = try EPUB.Navigation.xhtml(
                title: "Boek",
                heading: "Inhoud",
                items: [.init(title: "Een", href: try IETF.RFC.`3987`.IRI.Reference("een.xhtml"))],
                language: try IETF.BCP.`47`.Tag("nl")
            )
            #expect(xhtml.contains("<h1>Inhoud</h1>"))
            #expect(!xhtml.contains("Table of Contents"))
            #expect(xhtml.contains("<ol>"))
        }
    }
}
