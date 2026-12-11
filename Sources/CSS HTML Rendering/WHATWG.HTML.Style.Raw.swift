public import HTML_Render
public import W3C_CSS

extension WHATWG.HTML.Style {

    @frozen
    public struct Raw<PropertyType: W3C.CSS.Property>: W3C.CSS.Property {
        public let value: String

        public init(_ value: String) {
            self.value = value
        }
    }
}

extension WHATWG.HTML.Style.Raw {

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
