public import HTML_Rendering_Core

/// The namespace of the result builder of a `.css` chain.
public enum CSS {}

@inlinable
public func cssBuilder<Content: WHATWG.HTML.View>(
    @WHATWG.HTML.Builder _ content: () -> Content
) -> WHATWG.HTML.CSS<Content> {
    WHATWG.HTML.CSS<Content>(base: content())
}
