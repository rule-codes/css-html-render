public import W3C_CSS_Shared

public struct GlobalProperty<PropertyType: W3C.CSS.Property>: W3C.CSS.Property {
    public let global: W3C.CSS.Global

    public init(_ global: W3C.CSS.Global) {
        self.global = global
    }
}

extension GlobalProperty {

    public static var property: String {
        PropertyType.property
    }

    public var description: String {
        global.description
    }

    public static func global(_ global: W3C.CSS.Global) -> Self {
        Self(global)
    }
}
