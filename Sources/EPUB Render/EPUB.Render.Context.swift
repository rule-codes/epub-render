public import W3C_EPUB

extension EPUB.Render {
    public struct Context: Sendable {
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
    /// A context for `version` with no NCX and compression level 6.
    public init(version: W3C.EPUB.Version = .v3_3) {
        self.init(version: version, ncx: false, compression: 6)
    }

    @available(*, deprecated, message: "rewrite: init(version: $0, ncx: $1, compression: 6)")
    public init(version: W3C.EPUB.Version = .v3_3, ncx: Bool) {
        self.init(version: version, ncx: ncx, compression: 6)
    }
}
