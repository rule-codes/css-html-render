public import CSS_Standard
public import HTML_Rendering_Core

extension HTML.CSS {
    /// A property under WebKit's vendor prefix, with the value of the property it prefixes:
    /// `.webkit(BackdropFilter.blur(.px(8)))` declares `-webkit-backdrop-filter:blur(8px)`.
    @discardableResult
    public func webkit<Prefixed: W3C_CSS_Shared.Property>(
        _ value: Prefixed
    ) -> HTML.CSS<HTML.Styled<Base, W3C_CSS_Shared.Webkit<Prefixed>>> {
        styled(W3C_CSS_Shared.Webkit(value))
    }

    /// How WebKit smooths the edges of text.
    @discardableResult
    public func webkitFontSmoothing(
        _ value: W3C_CSS_Fonts.WebkitFontSmoothing
    ) -> HTML.CSS<HTML.Styled<Base, W3C_CSS_Fonts.WebkitFontSmoothing>> {
        styled(value)
    }
}
