public import W3C_CSS
public import HTML_Rendering_Core

extension WHATWG.HTML {
    public struct CSS<Base: WHATWG.HTML.View>: WHATWG.HTML.View {
        public let base: Base

        @inlinable
        public init(base: Base) {
            self.base = base
        }
    }
}

public enum CSS {

    @resultBuilder
    public enum Builder {

        @inlinable
        public static func buildExpression<T>(_ expression: T) -> T {
            expression
        }

        @inlinable
        public static func buildBlock<Content>(_ content: Content) -> Content {
            content
        }

        #if !hasFeature(Embedded)
            @inlinable
            public static func buildBlock<each Content>(
                _ content: repeat each Content
            ) -> Renderer.Document._Tuple<repeat each Content> {
                Renderer.Document._Tuple(repeat each content)
            }
        #else
            @inlinable
            public static func buildPartialBlock<Content>(first content: Content) -> Content {
                content
            }

            @inlinable
            public static func buildPartialBlock<Accumulated, Next>(
                accumulated: Accumulated,
                next: Next
            ) -> Renderer.Document.Pair<Accumulated, Next> {
                Renderer.Document.Pair(first: accumulated, second: next)
            }
        #endif

        @inlinable
        public static func buildEither<First, Second>(
            first component: First
        ) -> Renderer.Document.Conditional<First, Second> {
            .first(component)
        }

        @inlinable
        public static func buildEither<First, Second>(
            second component: Second
        ) -> Renderer.Document.Conditional<First, Second> {
            .second(component)
        }

        @inlinable
        public static func buildOptional<T>(_ component: T?) -> T? {
            component
        }

        @inlinable
        public static func buildArray<Element>(_ components: [Element]) -> [Element] {
            components
        }

        @inlinable
        public static func buildFinalResult<Content: WHATWG.HTML.View>(
            _ component: Content
        ) -> WHATWG.HTML.CSS<Content> {
            WHATWG.HTML.CSS<Content>(base: component)
        }
    }
}

extension WHATWG.HTML.CSS: Sendable where Base: Sendable {}

@inlinable
public func cssBuilder<Content: WHATWG.HTML.View>(
    @WHATWG.HTML.Builder _ content: () -> Content
) -> WHATWG.HTML.CSS<Content> {
    WHATWG.HTML.CSS<Content>(base: content())
}

extension WHATWG.HTML.CSS {

    @inlinable
    package func styled<P: W3C_CSS_Shared.Property>(
        _ property: P?
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, P>> {
        WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, P>>(base: base.inlineStyle(property))
    }

    /// A step that may have no value: with nil, nothing is declared. The per-property methods take
    /// the value itself, so this is the one place where a missing value is written on purpose.
    @inlinable
    @discardableResult
    public func inlineStyle<P: W3C_CSS_Shared.Property>(
        _ property: P?
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, P>> {
        styled(property)
    }

    @inlinable
    @discardableResult
    @CSS.Builder
    public func inlineStyle(
        _ property: String,
        _ value: String?
    ) -> WHATWG.HTML.CSS<some WHATWG.HTML.View> {
        if let value {
            WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, StringProperty>>(
                base: base.inlineStyle(StringProperty(property, value))
            )
        } else {
            base
        }

    }
}

extension WHATWG.HTML.View {

    @inlinable
    public var css: WHATWG.HTML.CSS<Self> {
        WHATWG.HTML.CSS(base: self)
    }
}

extension WHATWG.HTML.CSS {

    @inlinable
    public var body: Base {
        base
    }
}
