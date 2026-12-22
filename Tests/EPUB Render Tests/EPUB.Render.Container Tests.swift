import EPUB_Render
import IETF_RFC_3987
import Testing

@Suite struct `EPUB.Render.Container Tests` {
    @Test func `the container names the package document`() throws {
        let path = try IETF.RFC.`3987`.IRI.Reference("OEBPS/content.opf")

        #expect(
            EPUB.Render.Container.xml(packagePath: path) == """
                <?xml version="1.0" encoding="UTF-8"?>
                <container version="1.0" xmlns="urn:oasis:names:tc:opendocument:xmlns:container">
                  <rootfiles>
                    <rootfile full-path="OEBPS/content.opf" media-type="application/oebps-package+xml"/>
                  </rootfiles>
                </container>
                """
        )
    }
}
