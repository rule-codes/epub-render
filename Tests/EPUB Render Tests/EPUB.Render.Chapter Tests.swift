import EPUB_Render
import HTML
import IETF_BCP_47
import Testing

@Suite struct `EPUB.Render.Chapter Tests` {
    @Test func `a rendered view is the body of the chapter`() throws {
        let language = try IETF.BCP.`47`.Tag("en")

        let rendered = EPUB.Render.Chapter.xhtml(title: "A & B", language: language, stylesheets: ["book.css"]) { "Text" }

        #expect(
            rendered == """
                <?xml version="1.0" encoding="UTF-8"?>
                <!DOCTYPE html>
                <html xmlns="http://www.w3.org/1999/xhtml" lang="en">
                <head>
                  <meta charset="UTF-8"/>
                  <title>A &amp; B</title>
                  <link rel="stylesheet" type="text/css" href="book.css"/>
                </head>
                <body>
                Text
                </body>
                </html>

                """
        )
    }
}
