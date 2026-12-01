public import CSS_Standard
public import HTML_Rendering_Core

extension HTML.CSS {
    /// The `all` shorthand: every property back to a CSS-wide keyword.
    @discardableResult
    public func all(
        _ all: W3C_CSS_Cascade.All
    ) -> HTML.CSS<HTML.Styled<Base, W3C_CSS_Cascade.All>> {
        styled(all)
    }
}
