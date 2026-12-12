@usableFromInline
func escapeXML(_ string: String) -> String {
    guard string.utf8.contains(where: isXMLSpecial) else {
        return string
    }
    var result = ""
    result.reserveCapacity(string.utf8.count + 16)
    var run = string.utf8.startIndex
    for index in string.utf8.indices {
        let entity: String
        switch string.utf8[index] {
        case UInt8(ascii: "&"): entity = "&amp;"
        case UInt8(ascii: "<"): entity = "&lt;"
        case UInt8(ascii: ">"): entity = "&gt;"
        case UInt8(ascii: "\""): entity = "&quot;"
        case UInt8(ascii: "'"): entity = "&apos;"
        default: continue
        }
        result += string[run..<index]
        result += entity
        run = string.utf8.index(after: index)
    }
    result += string[run...]
    return result
}

private func isXMLSpecial(_ byte: UInt8) -> Bool {
    switch byte {
    case UInt8(ascii: "&"), UInt8(ascii: "<"), UInt8(ascii: ">"), UInt8(ascii: "\""), UInt8(ascii: "'"):
        true

    default:
        false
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
