public import Byte

extension EPUB.Render {
    @frozen public struct Output: Sendable, Hashable {
        public var data: [Byte]

        public init(data: [Byte]) {
            self.data = data
        }
    }
}
