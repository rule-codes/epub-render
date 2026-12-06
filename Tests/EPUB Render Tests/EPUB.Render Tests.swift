import Byte
import Testing

@testable import EPUB_Render

@Suite
struct `Render Tests` {
    @Test
    func `Rendering context defaults`() {
        let context = EPUB.Render.Context()
        #expect(context.version == .v3_3)
        #expect(context.ncx == false)
        #expect(context.compression == 6)
    }

    @Test
    func `EPUB output`() {
        let output = EPUB.Render.Output(data: [0x50, 0x4B, 0x03, 0x04].map(Byte.init(bitPattern:)))
        #expect(output.data.count == 4)
    }

    @Test
    func `A context takes its compression as any integer`() {
        #expect(EPUB.Render.Context(compression: UInt8(9)).compression == 9)
        #expect(EPUB.Render.Context(compression: 1).compression == 1)
    }

    @Test
    func `A date is written in UTC, padded, from any integer type`() {
        #expect(EPUB.Render.date(year: 2025, month: 1, day: 2) == "2025-01-02T00:00:00Z")
        #expect(EPUB.Render.date(year: Int16(987), month: 3, day: 4, hour: 5, minute: 6, second: 7) == "0987-03-04T05:06:07Z")
    }
}
