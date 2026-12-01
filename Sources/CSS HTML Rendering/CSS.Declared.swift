public import CSS_Standard
public import HTML_Rendering_Core
import Renderer_Document

/// A `.css` chain that can say which declarations it holds, in the order they were written.
///
/// A chain on `HTML.Empty` conforms, so the properties a view styles itself with are also
/// the vocabulary of a stylesheet rule.
public protocol __CSSDeclared {
    var declarations: [W3C_CSS_Shared.Declaration] { get }
}

extension HTML.Empty: __CSSDeclared {
    public var declarations: [W3C_CSS_Shared.Declaration] { [] }
}

extension HTML.Styled: __CSSDeclared where Content: __CSSDeclared {
    public var declarations: [W3C_CSS_Shared.Declaration] {
        content.value.declarations + (property.map { [$0.declaration] } ?? [])
    }
}

extension HTML.CSS: __CSSDeclared where Base: __CSSDeclared {
    public var declarations: [W3C_CSS_Shared.Declaration] { base.declarations }
}
