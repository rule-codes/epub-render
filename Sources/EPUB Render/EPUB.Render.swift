extension EPUB {
    @frozen public enum Render {}
}

extension EPUB.Render {
    public static func date<Field: BinaryInteger>(
        year: Field,
        month: Field,
        day: Field,
        hour: Field = 0,
        minute: Field = 0,
        second: Field = 0
    ) -> String {
        String(
            format: "%04d-%02d-%02dT%02d:%02d:%02dZ",
            Int(clamping: year),
            Int(clamping: month),
            Int(clamping: day),
            Int(clamping: hour),
            Int(clamping: minute),
            Int(clamping: second)
        )
    }
}
