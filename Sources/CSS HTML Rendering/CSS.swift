public import HTML_Render

@frozen public enum CSS {}

@inlinable
public func cssBuilder<Content: WHATWG.HTML.View>(
    @WHATWG.HTML.Builder _ content: () -> Content
) -> WHATWG.HTML.CSS<Content> {
    WHATWG.HTML.CSS<Content>(base: content())
}
