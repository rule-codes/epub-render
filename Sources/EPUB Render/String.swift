@usableFromInline
func escapeXML(_ string: String) -> String {
    guard string.utf8.contains(where: isXMLSpecial) else {
        return string
    }
    var result = ""
    result.reserveCapacity(string.utf8.count + 16)
    for scalar in string.unicodeScalars {
        switch scalar {
        case "&":
            result += "&amp;"

        case "<":
            result += "&lt;"

        case ">":
            result += "&gt;"

        case "\"":
            result += "&quot;"

        case "'":
            result += "&apos;"

        default:
            result.unicodeScalars.append(scalar)
        }
    }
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
