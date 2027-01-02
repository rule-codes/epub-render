import IETF_BCP_47
import IETF_RFC_3987
import ISO_8601_1

extension EPUB.Render {

    public enum Package {}
}

extension EPUB.Render.Package {

    public static func xml(
        metadata: Metadata,
        manifest: [Item],
        spine: [Spine.Item]
    ) throws(EPUB.Render.Package.Error) -> String {
        let manifestIDs = Set(manifest.map({ $0.id }))
        if let unknown = spine.first(where: { !manifestIDs.contains($0.idref) }) {
            throw .unknownSpineItem(idref: unknown.idref)
        }

        var xml = """
            <?xml version="1.0" encoding="UTF-8"?>
            <package xmlns="http://www.idpf.org/2007/opf" version="3.0" unique-identifier="pub-id">
              <metadata xmlns:dc="http://purl.org/dc/elements/1.1/">
                <dc:identifier id="pub-id">\(escapeXML(metadata.identifier))</dc:identifier>
                <dc:title>\(escapeXML(metadata.title))</dc:title>
                <dc:language>\(escapeXML(metadata.language.value))</dc:language>

            """

        for creator in metadata.creators {
            xml += "    <dc:creator>\(escapeXML(creator))</dc:creator>\n"
        }

        if let publisher = metadata.publisher {
            xml += "    <dc:publisher>\(escapeXML(publisher))</dc:publisher>\n"
        }

        if let date = metadata.date {
            xml += "    <dc:date>\(escapeXML(date.extended))</dc:date>\n"
        }

        if let description = metadata.description {
            xml += "    <dc:description>\(escapeXML(description))</dc:description>\n"
        }

        for subject in metadata.subjects {
            xml += "    <dc:subject>\(escapeXML(subject))</dc:subject>\n"
        }

        let modified = ISO.`8601`.`1`.DateTime.Formatter.format(metadata.modified, timezone: .utc, fraction: .digits(0))
        xml += "    <meta property=\"dcterms:modified\">\(modified)</meta>\n"
        xml += "  </metadata>\n"
        xml += "  <manifest>\n"

        for item in manifest {
            var props = ""
            if !item.properties.isEmpty {
                props = " properties=\"\(escapeXML(item.properties.joined(separator: " ")))\""
            }
            xml +=
                "    <item id=\"\(escapeXML(item.id))\" href=\"\(escapeXML(item.href.value))\" media-type=\"\(escapeXML(item.media))\"\(props)/>\n"
        }

        xml += "  </manifest>\n"
        xml += "  <spine>\n"

        for item in spine {
            let linear = item.linear ? "" : " linear=\"no\""
            xml += "    <itemref idref=\"\(escapeXML(item.idref))\"\(linear)/>\n"
        }

        xml += "  </spine>\n"
        xml += "</package>\n"

        return xml
    }
}
