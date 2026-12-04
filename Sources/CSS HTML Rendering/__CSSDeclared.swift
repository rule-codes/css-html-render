public import HTML_Rendering_Core

/// A `.css` chain that can say which declarations it holds, in the order they were written, each
/// with the context it was written in.
///
/// A chain on `HTML.Empty` conforms, so the properties a view styles itself with are also
/// the vocabulary of a stylesheet rule.
public protocol __CSSDeclared {
    var declared: [WHATWG.HTML.Style.Declared] { get }
}

extension WHATWG.HTML.Empty: __CSSDeclared {
    public var declared: [WHATWG.HTML.Style.Declared] { [] }
}

extension WHATWG.HTML.Styled: __CSSDeclared where Content: __CSSDeclared {
    public var declared: [WHATWG.HTML.Style.Declared] {
        content.value.declared
            + (property.map {
                [WHATWG.HTML.Style.Declared($0.declaration, atRule: atRule, selector: selector, pseudo: pseudo)]
            } ?? [])
    }
}

extension WHATWG.HTML.CSS: __CSSDeclared where Base: __CSSDeclared {
    public var declared: [WHATWG.HTML.Style.Declared] { base.declared }
}
