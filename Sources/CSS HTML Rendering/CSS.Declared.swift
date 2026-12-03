public import CSS_Standard
public import HTML_Rendering_Core
import Renderer_Document

extension HTML.Style {
    /// A declaration with the context a `.css` chain wrote it in: the at-rule, the selector before
    /// the element and the pseudo-classes of the modifiers around it, such as `.hover { }` or
    /// `.media(.print) { }`. A declaration written outside any modifier has none of them.
    public struct Declared: Sendable, Hashable {
        public let declaration: W3C_CSS_Shared.Declaration
        public let atRule: HTML.AtRule?
        public let selector: HTML.Selector?
        public let pseudo: HTML.Pseudo?

        public init(
            _ declaration: W3C_CSS_Shared.Declaration,
            atRule: HTML.AtRule? = nil,
            selector: HTML.Selector? = nil,
            pseudo: HTML.Pseudo? = nil
        ) {
            self.declaration = declaration
            self.atRule = atRule
            self.selector = selector
            self.pseudo = pseudo
        }

        /// Whether the declaration was written outside every modifier.
        public var isContextFree: Bool { atRule == nil && selector == nil && pseudo == nil }
    }
}

/// A `.css` chain that can say which declarations it holds, in the order they were written, each
/// with the context it was written in.
///
/// A chain on `HTML.Empty` conforms, so the properties a view styles itself with are also
/// the vocabulary of a stylesheet rule.
public protocol __CSSDeclared {
    var declared: [HTML.Style.Declared] { get }
}

extension HTML.Empty: __CSSDeclared {
    public var declared: [HTML.Style.Declared] { [] }
}

extension HTML.Styled: __CSSDeclared where Content: __CSSDeclared {
    public var declared: [HTML.Style.Declared] {
        content.value.declared
            + (property.map {
                [HTML.Style.Declared($0.declaration, atRule: atRule, selector: selector, pseudo: pseudo)]
            } ?? [])
    }
}

extension HTML.CSS: __CSSDeclared where Base: __CSSDeclared {
    public var declared: [HTML.Style.Declared] { base.declared }
}
