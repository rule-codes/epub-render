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
}
