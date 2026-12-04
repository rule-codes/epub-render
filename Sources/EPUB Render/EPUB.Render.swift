extension EPUB {
    /// The settings and the result of rendering a publication.
    public enum Render {}
}

extension EPUB {
    @available(*, deprecated, renamed: "EPUB.Render")
    public typealias Rendering = EPUB.Render
}
