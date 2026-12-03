public import W3C_CSS
public import HTML_Rendering_Core

extension WHATWG.HTML.CSS {

    @inlinable
    public func media<Result: WHATWG.HTML.View>(
        _ media: W3C_CSS_MediaQueries.Media?,
        @WHATWG.HTML.Builder _ content: (WHATWG.HTML.CSS<Base>) -> Result
    ) -> WHATWG.HTML.CSS<Result> {
        let atRule = media.map { WHATWG.HTML.AtRule.Media($0) }
        let newContext = WHATWG.HTML.Style.Rule.Context.current.merging(with: .init(atRule: atRule))
        return WHATWG.HTML.CSS<Result>(
            base: WHATWG.HTML.Style.Rule.Context.$current.withValue(newContext) { content(self) }
        )
    }

    @inlinable
    public func dark<Result: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: (WHATWG.HTML.CSS<Base>) -> Result
    ) -> WHATWG.HTML.CSS<Result> {
        media(.prefersColorScheme(.dark), content)
    }

    @inlinable
    public func light<Result: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: (WHATWG.HTML.CSS<Base>) -> Result
    ) -> WHATWG.HTML.CSS<Result> {
        media(.prefersColorScheme(.light), content)
    }

    @inlinable
    public func print<Result: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: (WHATWG.HTML.CSS<Base>) -> Result
    ) -> WHATWG.HTML.CSS<Result> {
        media(.print, content)
    }

    @inlinable
    public func screen<Result: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: (WHATWG.HTML.CSS<Base>) -> Result
    ) -> WHATWG.HTML.CSS<Result> {
        media(.screen, content)
    }

    @inlinable
    public func desktop<Result: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: (WHATWG.HTML.CSS<Base>) -> Result
    ) -> WHATWG.HTML.CSS<Result> {
        media(.desktop, content)
    }

    @inlinable
    public func mobile<Result: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: (WHATWG.HTML.CSS<Base>) -> Result
    ) -> WHATWG.HTML.CSS<Result> {
        media(.mobile, content)
    }
}

extension WHATWG.HTML.CSS {

    @inlinable
    public func pseudo<Result: WHATWG.HTML.View>(
        _ pseudo: WHATWG.HTML.Pseudo?,
        @WHATWG.HTML.Builder _ content: (WHATWG.HTML.CSS<Base>) -> Result
    ) -> WHATWG.HTML.CSS<Result> {
        let newContext = WHATWG.HTML.Style.Rule.Context.current.merging(with: .init(pseudo: pseudo))
        return WHATWG.HTML.CSS<Result>(
            base: WHATWG.HTML.Style.Rule.Context.$current.withValue(newContext) { content(self) }
        )
    }

    @inlinable
    public func hover<Result: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: (WHATWG.HTML.CSS<Base>) -> Result
    ) -> WHATWG.HTML.CSS<Result> {
        pseudo(.hover, content)
    }

    @inlinable
    public func focus<Result: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: (WHATWG.HTML.CSS<Base>) -> Result
    ) -> WHATWG.HTML.CSS<Result> {
        pseudo(.focus, content)
    }

    @inlinable
    public func active<Result: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: (WHATWG.HTML.CSS<Base>) -> Result
    ) -> WHATWG.HTML.CSS<Result> {
        pseudo(.active, content)
    }

    @inlinable
    public func disabled<Result: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: (WHATWG.HTML.CSS<Base>) -> Result
    ) -> WHATWG.HTML.CSS<Result> {
        pseudo(.disabled, content)
    }

    @inlinable
    public func visited<Result: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: (WHATWG.HTML.CSS<Base>) -> Result
    ) -> WHATWG.HTML.CSS<Result> {
        pseudo(.visited, content)
    }

    @inlinable
    public func firstChild<Result: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: (WHATWG.HTML.CSS<Base>) -> Result
    ) -> WHATWG.HTML.CSS<Result> {
        pseudo(.firstChild, content)
    }

    @inlinable
    public func lastChild<Result: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: (WHATWG.HTML.CSS<Base>) -> Result
    ) -> WHATWG.HTML.CSS<Result> {
        pseudo(.lastChild, content)
    }

    @inlinable
    public func checked<Result: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: (WHATWG.HTML.CSS<Base>) -> Result
    ) -> WHATWG.HTML.CSS<Result> {
        pseudo(.checked, content)
    }

    @inlinable
    public func placeholderShown<Result: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: (WHATWG.HTML.CSS<Base>) -> Result
    ) -> WHATWG.HTML.CSS<Result> {
        pseudo(.placeholderShown, content)
    }

    @inlinable
    public func before<Result: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: (WHATWG.HTML.CSS<Base>) -> Result
    ) -> WHATWG.HTML.CSS<Result> {
        pseudo(.before, content)
    }

    @inlinable
    public func after<Result: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: (WHATWG.HTML.CSS<Base>) -> Result
    ) -> WHATWG.HTML.CSS<Result> {
        pseudo(.after, content)
    }
}

extension WHATWG.HTML.CSS {

    @inlinable
    public func selector<Result: WHATWG.HTML.View>(
        _ selector: WHATWG.HTML.Selector?,
        @WHATWG.HTML.Builder _ content: (WHATWG.HTML.CSS<Base>) -> Result
    ) -> WHATWG.HTML.CSS<Result> {
        let newContext = WHATWG.HTML.Style.Rule.Context.current.merging(with: .init(selector: selector))
        return WHATWG.HTML.CSS<Result>(
            base: WHATWG.HTML.Style.Rule.Context.$current.withValue(newContext) { content(self) }
        )
    }
}

extension WHATWG.HTML.CSS where Base: WHATWG.HTML.View {

    @discardableResult
    @inlinable
    public func dark<Content: WHATWG.HTML.View, P: W3C_CSS_Shared.Property>(
        _ property: P
    ) -> WHATWG.HTML.CSS<some WHATWG.HTML.View> where Base == WHATWG.HTML.Styled<Content, P> {

        self.dark { _ in self.base.inlineStyle(property) }
    }

    @discardableResult
    @inlinable
    public func light<Content: WHATWG.HTML.View, P: W3C_CSS_Shared.Property>(
        _ property: P
    ) -> WHATWG.HTML.CSS<some WHATWG.HTML.View> where Base == WHATWG.HTML.Styled<Content, P> {
        self.light { _ in self.base.inlineStyle(property) }
    }

    @discardableResult
    @inlinable
    public func hover<Content: WHATWG.HTML.View, P: W3C_CSS_Shared.Property>(
        _ property: P
    ) -> WHATWG.HTML.CSS<some WHATWG.HTML.View> where Base == WHATWG.HTML.Styled<Content, P> {
        self.hover { _ in self.base.inlineStyle(property) }
    }

    @discardableResult
    @inlinable
    public func focus<Content: WHATWG.HTML.View, P: W3C_CSS_Shared.Property>(
        _ property: P
    ) -> WHATWG.HTML.CSS<some WHATWG.HTML.View> where Base == WHATWG.HTML.Styled<Content, P> {
        self.focus { _ in self.base.inlineStyle(property) }
    }

    @discardableResult
    @inlinable
    public func active<Content: WHATWG.HTML.View, P: W3C_CSS_Shared.Property>(
        _ property: P
    ) -> WHATWG.HTML.CSS<some WHATWG.HTML.View> where Base == WHATWG.HTML.Styled<Content, P> {
        self.active { _ in self.base.inlineStyle(property) }
    }
}
