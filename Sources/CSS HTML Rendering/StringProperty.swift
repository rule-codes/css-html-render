public import W3C_CSS_Shared

public struct StringProperty: W3C.CSS.Property {
    public let name: String
    public let value: String

    @inlinable
    public init(_ name: String, _ value: String) {
        self.name = name
        self.value = value
    }
}

extension StringProperty {
    public static var property: String { "" }

    @inlinable
    public static func global(_ global: W3C.CSS.Global) -> StringProperty {
        StringProperty("", global.description)
    }

    @inlinable
    public var description: String {
        value
    }

    @inlinable
    public var declaration: W3C.CSS.Declaration {
        W3C.CSS.Declaration(name: .init(name), value: value)
    }
}
