public import IETF_BCP_47
public import ISO_8601_1

extension EPUB.Render.Package {
    @frozen public struct Metadata {
        public var identifier: String
        public var title: String
        public var language: IETF.BCP.`47`.Tag
        public var creators: [String]
        public var publisher: String?
        public var date: ISO.`8601`.`1`.CalendarDate.Reduced?
        public var description: String?
        public var subjects: [String]
        public var modified: ISO.`8601`.`1`.DateTime

        public init(
            identifier: String,
            title: String,
            language: IETF.BCP.`47`.Tag,
            creators: [String] = [],
            publisher: String? = nil,
            date: ISO.`8601`.`1`.CalendarDate.Reduced? = nil,
            description: String? = nil,
            subjects: [String] = [],
            modified: ISO.`8601`.`1`.DateTime
        ) {
            self.identifier = identifier
            self.title = title
            self.language = language
            self.creators = creators
            self.publisher = publisher
            self.date = date
            self.description = description
            self.subjects = subjects
            self.modified = modified
        }
    }
}

extension EPUB.Render.Package.Metadata: Swift.Equatable {}
extension EPUB.Render.Package.Metadata: Swift.Hashable {}
