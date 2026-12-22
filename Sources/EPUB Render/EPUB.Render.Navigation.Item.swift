public import IETF_RFC_3987

extension EPUB.Render.Navigation {
    @frozen public struct Item {
        public var title: String
        public var href: IETF.RFC.`3987`.IRI.Reference
        public var children: [Item]

        public init(title: String, href: IETF.RFC.`3987`.IRI.Reference, children: [Item] = []) {
            self.title = title
            self.href = href
            self.children = children
        }
    }
}

extension EPUB.Render.Navigation.Item: Swift.Equatable {}
extension EPUB.Render.Navigation.Item: Swift.Hashable {}
