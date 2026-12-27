import IETF_BCP_47
import IETF_RFC_3987
import Testing

@testable import EPUB_Render

enum `EPUB.Render.Navigation Tests` {}

extension `EPUB.Render.Navigation Tests` {
    @Suite
    struct `Navigation document` {

        @Test
        func `an empty item list is rejected`() throws {
            let language = try IETF.BCP.`47`.Tag("en")
            #expect(throws: EPUB.Render.Navigation.Error.empty) {
                try EPUB.Render.Navigation.xhtml(title: "Book", heading: "Contents", items: [], language: language)
            }
        }

        @Test
        func `the heading is the one given`() throws {
            let xhtml = try EPUB.Render.Navigation.xhtml(
                title: "Boek",
                heading: "Inhoud",
                items: [.init(title: "Een", href: try IETF.RFC.`3987`.IRI.Reference("een.xhtml"))],
                language: try IETF.BCP.`47`.Tag("nl")
            )
            #expect(xhtml.contains("<h1>Inhoud</h1>"))
            #expect(!xhtml.contains("Table of Contents"))
            #expect(xhtml.contains("<ol>"))
        }

        @Test
        func `the document lists every item under the given heading, a child inside its parent`() throws {
            let xhtml = try EPUB.Render.Navigation.xhtml(
                title: "Boek & meer",
                heading: "Inhoud <1>",
                items: [
                    .init(
                        title: "Een",
                        href: try IETF.RFC.`3987`.IRI.Reference("een.xhtml"),
                        children: [
                            .init(title: "A & B", href: try IETF.RFC.`3987`.IRI.Reference("een.xhtml?a=1&b=2#ab"))
                        ]
                    ),
                    .init(title: "Twee", href: try IETF.RFC.`3987`.IRI.Reference("twee.xhtml")),
                ],
                language: try IETF.BCP.`47`.Tag("nl")
            )
            #expect(
                xhtml == """
                    <?xml version="1.0" encoding="UTF-8"?>
                    <!DOCTYPE html>
                    <html xmlns="http://www.w3.org/1999/xhtml" xmlns:epub="http://www.idpf.org/2007/ops" lang="nl">
                    <head>
                      <meta charset="UTF-8"/>
                      <title>Boek &amp; meer</title>
                    </head>
                    <body>
                      <nav epub:type="toc" id="toc">
                        <h1>Inhoud &lt;1&gt;</h1>
                        <ol>
                          <li>
                            <a href="een.xhtml">Een</a>
                            <ol>
                              <li>
                                <a href="een.xhtml?a=1&amp;b=2#ab">A &amp; B</a>
                              </li>
                            </ol>
                          </li>
                          <li>
                            <a href="twee.xhtml">Twee</a>
                          </li>
                        </ol>
                      </nav>
                    </body>
                    </html>

                    """
            )
        }
    }
}
