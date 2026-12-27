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

    @Test func `a body is written as given, and what surrounds it is escaped`() throws {
        let language = try IETF.BCP.`47`.Tag("en")

        let rendered = EPUB.Render.Chapter.xhtml(
            title: "One < Two",
            body: "<p>One &amp; two</p>",
            language: language,
            stylesheets: ["a&b.css", "c.css"]
        )

        #expect(
            rendered == """
                <?xml version="1.0" encoding="UTF-8"?>
                <!DOCTYPE html>
                <html xmlns="http://www.w3.org/1999/xhtml" lang="en">
                <head>
                  <meta charset="UTF-8"/>
                  <title>One &lt; Two</title>
                  <link rel="stylesheet" type="text/css" href="a&amp;b.css"/>
                  <link rel="stylesheet" type="text/css" href="c.css"/>
                </head>
                <body>
                <p>One &amp; two</p>
                </body>
                </html>

                """
        )
    }

    @Test(arguments: [
        ("&", "&amp;"),
        ("a<", "a&lt;"),
        (">b", "&gt;b"),
        ("\"", "&quot;"),
        ("l'été", "l&apos;été"),
        ("&<>\"'", "&amp;&lt;&gt;&quot;&apos;"),
        ("&\u{301}", "&amp;\u{301}"),
        ("", ""),
        ("plain é", "plain é"),
    ])
    func `each character that XML reserves is escaped in a title`(title: String, escaped: String) throws {
        let rendered = EPUB.Render.Chapter.xhtml(title: title, body: "", language: try IETF.BCP.`47`.Tag("en"))

        #expect(
            rendered == """
                <?xml version="1.0" encoding="UTF-8"?>
                <!DOCTYPE html>
                <html xmlns="http://www.w3.org/1999/xhtml" lang="en">
                <head>
                  <meta charset="UTF-8"/>
                  <title>\(escaped)</title>
                </head>
                <body>

                </body>
                </html>

                """
        )
    }
}
