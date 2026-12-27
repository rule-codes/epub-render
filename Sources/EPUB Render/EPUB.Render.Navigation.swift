public import IETF_BCP_47
import IETF_RFC_3987

extension EPUB.Render {

    public enum Navigation {}
}

extension EPUB.Render.Navigation {

    public static func xhtml(
        title: String,
        heading: String,
        items: [Item],
        language: IETF.BCP.`47`.Tag
    ) throws(EPUB.Render.Navigation.Error) -> String {
        guard !items.isEmpty else { throw .empty }

        var xml = """
            <?xml version="1.0" encoding="UTF-8"?>
            <!DOCTYPE html>
            <html xmlns="http://www.w3.org/1999/xhtml" xmlns:epub="http://www.idpf.org/2007/ops" lang="\(escapeXML(language.value))">
            <head>
              <meta charset="UTF-8"/>
              <title>\(escapeXML(title))</title>
            </head>
            <body>
              <nav epub:type="toc" id="toc">
                <h1>\(escapeXML(heading))</h1>

            """

        xml += renderList(items, indentation: "    ")

        xml += """
              </nav>
            </body>
            </html>

            """

        return xml
    }

    private static func renderList(_ items: [Item], indentation: String) -> String {
        var xml = "\(indentation)<ol>\n"

        for item in items {
            xml += "\(indentation)  <li>\n"
            xml += "\(indentation)    <a href=\"\(escapeXML(item.href.value))\">\(escapeXML(item.title))</a>\n"
            if !item.children.isEmpty {
                xml += renderList(item.children, indentation: indentation + "    ")
            }
            xml += "\(indentation)  </li>\n"
        }

        xml += "\(indentation)</ol>\n"
        return xml
    }
}
