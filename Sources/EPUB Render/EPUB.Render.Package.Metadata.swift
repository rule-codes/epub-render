public import IETF_BCP_47
public import ISO_8601_1
internal import Product_Macro

extension EPUB.Render.Package {
    @Memberwise
    @frozen public struct Metadata {
        public var identifier: String
        public var title: String
        public var language: IETF.BCP.`47`.Tag
        public var creators: [String] = []
        public var publisher: String?
        public var date: ISO.`8601`.`1`.CalendarDate.Reduced?
        public var description: String?
        public var subjects: [String] = []
        public var modified: ISO.`8601`.`1`.DateTime
    }
}

extension EPUB.Render.Package.Metadata: Swift.Equatable {}
extension EPUB.Render.Package.Metadata: Swift.Hashable {}
