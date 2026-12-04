public import HTML_Rendering_Core

extension WHATWG.HTML.Style {
    /// A declaration with the context a `.css` chain wrote it in: the at-rule, the selector before
    /// the element and the pseudo-classes of the modifiers around it, such as `.hover { }` or
    /// `.media(.print) { }`. A declaration written outside any modifier has none of them.
    public struct Declared: Sendable, Hashable {
        public let declaration: W3C.CSS.Declaration
        public let atRule: WHATWG.HTML.AtRule?
        public let selector: WHATWG.HTML.Selector?
        public let pseudo: WHATWG.HTML.Pseudo?

        public init(
            _ declaration: W3C.CSS.Declaration,
            atRule: WHATWG.HTML.AtRule? = nil,
            selector: WHATWG.HTML.Selector? = nil,
            pseudo: WHATWG.HTML.Pseudo? = nil
        ) {
            self.declaration = declaration
            self.atRule = atRule
            self.selector = selector
            self.pseudo = pseudo
        }
    }
}

extension WHATWG.HTML.Style.Declared {

    /// Whether the declaration was written outside every modifier.
    public var isContextFree: Bool { atRule == nil && selector == nil && pseudo == nil }
}
