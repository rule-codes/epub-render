import Byte
public import HTML
import HTML_Render
public import IETF_BCP_47

extension EPUB.Render.Chapter {
    @frozen public struct Document<Content: HTML.View>: Sendable where Content: Sendable {
        public let title: String

        public let language: IETF.BCP.`47`.Tag

        public let stylesheets: [String]

        public let content: Content

        public init(
            title: String,
            language: IETF.BCP.`47`.Tag,
            stylesheets: [String] = [],
            @HTML.Builder content: () -> Content
        ) {
            self.title = title
            self.language = language
            self.stylesheets = stylesheets
            self.content = content()
        }
    }
}

extension EPUB.Render.Chapter.Document {
    public func xhtml() -> String {
        let bodyBytes: [Byte] = [Byte](content)
        let bodyHTML = String(decoding: bodyBytes, as: UTF8.self)

        var stylesheetLinks = ""
        for stylesheet in stylesheets {
            stylesheetLinks +=
                "  <link rel=\"stylesheet\" type=\"text/css\" href=\"\(escapeXML(stylesheet))\"/>\n"
        }

        return """
            <?xml version="1.0" encoding="UTF-8"?>
            <!DOCTYPE html>
            <html xmlns="http://www.w3.org/1999/xhtml" lang="\(escapeXML(language.value))">
            <head>
              <meta charset="UTF-8"/>
              <title>\(escapeXML(title))</title>
            \(stylesheetLinks)</head>
            <body>
            \(bodyHTML)
            </body>
            </html>

            """
    }
}
