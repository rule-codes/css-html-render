public import W3C_CSS
public import HTML_Rendering_Core

extension WHATWG.HTML.CSS {
    /// The `all` shorthand: every property back to a CSS-wide keyword.
    @discardableResult
    public func all(
        _ all: W3C_CSS_Cascade.All
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS_Cascade.All>> {
        styled(all)
    }
}
