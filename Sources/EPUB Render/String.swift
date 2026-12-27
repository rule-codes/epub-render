func escapeXML(_ string: String) -> String {
    guard let first = string.utf8.firstIndex(where: isXMLSpecial) else {
        return string
    }
    var result = ""
    result.reserveCapacity(string.utf8.count + 16)
    result += string[..<first]
    var rest = string.utf8[first...]
    while let special = rest.popFirst() {
        switch special {
        case UInt8(ascii: "&"): result += "&amp;"
        case UInt8(ascii: "<"): result += "&lt;"
        case UInt8(ascii: ">"): result += "&gt;"
        case UInt8(ascii: "\""): result += "&quot;"
        default: result += "&apos;"
        }
        let next = rest.firstIndex(where: isXMLSpecial) ?? rest.endIndex
        if next > rest.startIndex {
            result += Substring(rest[..<next])
        }
        rest = rest[next...]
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
