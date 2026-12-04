public import HTML_Rendering_Core
public import W3C_CSS

extension WHATWG.HTML.CSS {
    /// A property under WebKit's vendor prefix, with the value of the property it prefixes:
    /// `.webkit(BackdropFilter.blur(.px(8)))` declares `-webkit-backdrop-filter:blur(8px)`.
    @discardableResult
    public func webkit<Prefixed: W3C.CSS.Property>(
        _ value: Prefixed
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Webkit<Prefixed>>> {
        styled(W3C.CSS.Webkit(value))
    }

    /// How WebKit smooths the edges of text.
    @discardableResult
    public func webkitFontSmoothing(
        _ value: W3C.CSS.WebkitFontSmoothing
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.WebkitFontSmoothing>> {
        styled(value)
    }
}
