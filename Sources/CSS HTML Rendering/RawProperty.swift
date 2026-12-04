public import W3C_CSS_Shared

public struct RawProperty<PropertyType: W3C.CSS.Property>: W3C.CSS.Property {
    public let value: String

    public init(_ value: String) {
        self.value = value
    }
}

extension RawProperty {

    public static var property: String {
        PropertyType.property
    }

    public var description: String {
        value
    }

    public static func global(_ global: W3C.CSS.Global) -> Self {
        Self(global.description)
    }
}
