extension EPUB.Render.Package {

    @frozen public enum Error: Swift.Error, Hashable {

        case unknownSpineItem(idref: String)
    }
}
