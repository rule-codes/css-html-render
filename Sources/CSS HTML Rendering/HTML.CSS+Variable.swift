public import W3C_CSS
public import HTML_Rendering_Core

extension WHATWG.HTML.CSS {
    /// Sets a custom property, typed by the value it holds.
    @discardableResult
    public func set<Value: CustomStringConvertible>(
        _ variable: W3C.CSS.Variable<Value>,
        _ value: Value
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Variable<Value>.Assignment>> {
        styled(variable.assignment(value))
    }
}
