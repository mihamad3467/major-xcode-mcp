import Foundation

@_cdecl("major_swift_greeting")
public func majorSwiftGreeting() -> UnsafePointer<CChar>? {
    return ("Hello from MAJOR XCODE MCP Swift" as NSString).utf8String
}
