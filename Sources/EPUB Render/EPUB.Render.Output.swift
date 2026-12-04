public import Byte

extension EPUB.Render {
    public struct Output: Sendable, Hashable {
        public var data: [Byte]

        public init(data: [Byte]) {
            self.data = data
        }
    }
}
