public enum EPUB {}

@usableFromInline
func escapeXML(_ string: String) -> String {
    var result: [UInt8] = []
    result.reserveCapacity(string.utf8.count)
    for byte in string.utf8 {
        switch byte {
        case UInt8(ascii: "&"):
            result += "&amp;".utf8

        case UInt8(ascii: "<"):
            result += "&lt;".utf8

        case UInt8(ascii: ">"):
            result += "&gt;".utf8

        case UInt8(ascii: "\""):
            result += "&quot;".utf8

        case UInt8(ascii: "'"):
            result += "&apos;".utf8

        default:
            result.append(byte)
        }
    }
    return String(decoding: result, as: UTF8.self)
}

extension EPUB {
    /// A date and a time of day in UTC as `CCYY-MM-DDThh:mm:ssZ`, as `dcterms:modified` takes it.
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

    @available(*, deprecated, renamed: "date(year:month:day:hour:minute:second:)")
    public static func iso8601Date(
        year: Int,
        month: Int,
        day: Int,
        hour: Int = 0,
        minute: Int = 0,
        second: Int = 0
    ) -> String {
        date(year: year, month: month, day: day, hour: hour, minute: minute, second: second)
    }
}

extension String {
    init(format: String, _ arguments: Int...) {
        var result = ""
        var argIndex = 0
        var i = format.startIndex

        while i < format.endIndex {
            if format[i] == "%" && format.index(after: i) < format.endIndex {
                let next = format.index(after: i)
                if format[next] == "0" {

                    var width = 0
                    var j = next
                    while j < format.endIndex {
                        let c = format[j]
                        if let digit = c.wholeNumberValue {
                            width = width * 10 + digit
                        } else if c == "d" {
                            if argIndex < arguments.count {
                                let num = arguments[argIndex]
                                var numStr = String(num)
                                while numStr.count < width {
                                    numStr = "0" + numStr
                                }
                                result += numStr
                                argIndex += 1
                            }
                            i = format.index(after: j)
                            break
                        } else {
                            break
                        }
                        j = format.index(after: j)
                    }
                    continue
                }
            }
            result.append(format[i])
            i = format.index(after: i)
        }

        self = result
    }
}
