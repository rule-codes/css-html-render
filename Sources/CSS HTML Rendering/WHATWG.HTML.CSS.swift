public import HTML_Rendering_Core
public import W3C_CSS

extension WHATWG.HTML.CSS {
    /// The `all` shorthand: every property back to a CSS-wide keyword.
    @discardableResult
    public func all(
        _ all: W3C.CSS.All
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.All>> {
        styled(all)
    }
}
