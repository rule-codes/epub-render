public import IETF_RFC_3987

extension EPUB.Render.Package {
    @frozen public struct Item {
        public var id: String
        public var href: IETF.RFC.`3987`.IRI.Reference
        public var media: String
        public var properties: [String]

        public init(id: String, href: IETF.RFC.`3987`.IRI.Reference, media: String, properties: [String] = []) {
            self.id = id
            self.href = href
            self.media = media
            self.properties = properties
        }
    }
}

extension EPUB.Render.Package.Item: Swift.Equatable {}
extension EPUB.Render.Package.Item: Swift.Hashable {}
