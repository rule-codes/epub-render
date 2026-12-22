public import W3C_EPUB

extension EPUB.Render {
    @frozen public struct Context {
        public var version: W3C.EPUB.Version

        public var ncx: Bool

        public var compression: Int

        public init(
            version: W3C.EPUB.Version = .v3_3,
            ncx: Bool = false,
            compression: some BinaryInteger
        ) {
            self.version = version
            self.ncx = ncx
            self.compression = Int(clamping: compression)
        }
    }
}

extension EPUB.Render.Context {
    public init(version: W3C.EPUB.Version = .v3_3) {
        self.init(version: version, ncx: false, compression: 6)
    }
}

extension EPUB.Render.Context: Swift.Equatable {}
extension EPUB.Render.Context: Swift.Hashable {}
