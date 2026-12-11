public import HTML_Render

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
