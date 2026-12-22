extension EPUB.Render.Package.Spine {

    @frozen public struct Item {
        public var idref: String
        public var linear: Bool

        public init(idref: String, linear: Bool = true) {
            self.idref = idref
            self.linear = linear
        }
    }
}

extension EPUB.Render.Package.Spine.Item: Swift.Equatable {}
extension EPUB.Render.Package.Spine.Item: Swift.Hashable {}
