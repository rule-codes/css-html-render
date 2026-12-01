public import CSS_Standard
public import HTML_Rendering_Core

extension HTML.CSS {
    /// Sets a custom property, typed by the value it holds.
    @discardableResult
    public func set<Value: CustomStringConvertible>(
        _ variable: W3C.CSS.Variable<Value>,
        _ value: Value
    ) -> HTML.CSS<HTML.Styled<Base, W3C.CSS.Variable<Value>.Assignment>> {
        styled(variable.assignment(value))
    }
}
