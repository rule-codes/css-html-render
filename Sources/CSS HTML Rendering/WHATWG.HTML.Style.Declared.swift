public import HTML_Render

extension WHATWG.HTML.Style {
    @frozen public struct Declared: Sendable, Hashable {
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

    public var isContextFree: Bool { atRule == nil && selector == nil && pseudo == nil }
}
