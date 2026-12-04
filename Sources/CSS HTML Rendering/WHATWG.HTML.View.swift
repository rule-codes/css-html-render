public import HTML_Rendering_Core

extension WHATWG.HTML.View {

    @discardableResult
    public func inlineStyle<PropertyType: W3C.CSS.Property>(
        _: PropertyType.Type,
        _ global: W3C.CSS.Global
    ) -> WHATWG.HTML.Styled<Self, GlobalProperty<PropertyType>> {
        let wrapper = GlobalProperty<PropertyType>(global)
        return self.inlineStyle(wrapper)
    }
}

extension WHATWG.HTML.View {

    @inlinable
    public var css: WHATWG.HTML.CSS<Self> {
        WHATWG.HTML.CSS(base: self)
    }
}
