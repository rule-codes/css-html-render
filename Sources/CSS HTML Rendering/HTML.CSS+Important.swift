public import CSS_Standard
public import HTML_Rendering_Core

extension HTML.CSS {
    /// Marks the declaration written last as `!important`.
    public func important<Content, P: W3C_CSS_Shared.Property>() -> HTML.CSS<HTML.Styled<Content, W3C_CSS_Shared.Important<P>>>
    where Base == HTML.Styled<Content, P> {
        HTML.CSS<Content>(base: base.content.value).styled(base.property?.important)
    }
}
