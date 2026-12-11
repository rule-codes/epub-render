extension EPUB.Render.Package {

    @frozen public enum Error: Swift.Error, Sendable, Hashable {

        case unknownSpineItem(idref: String)
    }
}
