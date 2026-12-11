public import HTML_Render

extension WHATWG.HTML.View {

    @discardableResult
    public func inlineStyle<PropertyType: W3C.CSS.Property>(
        _: PropertyType.Type,
        _ global: W3C.CSS.Global
    ) -> WHATWG.HTML.Styled<Self, WHATWG.HTML.Style.Global<PropertyType>> {
        let wrapper = WHATWG.HTML.Style.Global<PropertyType>(global)
        return self.inline(style: wrapper)
    }
}

extension WHATWG.HTML.View {

    @inlinable
    public var css: WHATWG.HTML.CSS<Self> {
        WHATWG.HTML.CSS(base: self)
    }
}
