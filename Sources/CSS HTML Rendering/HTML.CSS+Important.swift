public import W3C_CSS
public import HTML_Rendering_Core

extension WHATWG.HTML.CSS {
    /// Marks the declaration written last as `!important`.
    public func important<Content, P: W3C.CSS.Property>() -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Content, W3C.CSS.Important<P>>>
    where Base == WHATWG.HTML.Styled<Content, P> {
        WHATWG.HTML.CSS<Content>(base: base.content.value).styled(base.property?.important)
    }
}
