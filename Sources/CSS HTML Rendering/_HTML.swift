public import W3C_CSS
public import HTML_Rendering_Core

extension WHATWG.HTML.View {

    @discardableResult
    public func inlineStyle<PropertyType: W3C_CSS_Shared.Property>(
        _: PropertyType.Type,
        _ global: W3C_CSS_Shared.Global
    ) -> WHATWG.HTML.Styled<Self, GlobalProperty<PropertyType>> {
        let wrapper = GlobalProperty<PropertyType>(global)
        return self.inlineStyle(wrapper)
    }
}
