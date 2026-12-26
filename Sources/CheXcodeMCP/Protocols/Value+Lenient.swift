import CheMCPKit

/// Models send a number or a boolean as text now and then, so both forms are read.
extension Value {
    /// A whole number, or text that holds one.
    var lenientInt: Int? {
        intValue ?? doubleValue.flatMap { Int(exactly: $0) } ?? stringValue.flatMap(Int.init)
    }

    /// A boolean, or a common way to write one.
    var lenientBool: Bool? {
        if let boolValue { return boolValue }
        if stringValue == nil, let lenientInt { return [0: false, 1: true][lenientInt] }
        switch stringValue {
        case "true", "t", "yes", "y", "on", "1": return true
        case "false", "f", "no", "n", "off", "0": return false
        default: return nil
        }
    }
}
