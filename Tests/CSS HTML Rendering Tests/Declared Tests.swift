import CSS_HTML_Rendering_Test_Support
import Testing

@testable import CSS_HTML_Rendering

@Suite
struct `Declared Tests` {

    @Test
    func `a none value is declared, not dropped as a missing value`() {
        let chain = HTML.Empty().css.display(.none).transform(.none).pointerEvents(.none)
        #expect(chain.declarations.map(\.description) == ["display:none", "transform:none", "pointer-events:none"])
    }

    @Test
    func `a chain declares its properties in the order written, repeats included`() {
        let chain = HTML.Empty().css.display(.flex).opacity(0).display(.block)
        #expect(chain.declarations.map(\.description) == ["display:flex", "opacity:0", "display:block"])
    }

    @Test
    func `a custom property is set by a typed variable`() {
        let side = W3C.CSS.Variable<W3C_CSS_Values.Length>("side")
        let chain = HTML.Empty().css.set(side, .px(52) + .environment(.safeAreaInsetLeft, or: .px(0)))
        #expect(chain.declarations.map(\.description) == ["--side:calc(52px + env(safe-area-inset-left, 0px))"])
    }

    @Test
    func `important marks the declaration written last`() {
        let chain = HTML.Empty().css.opacity(1).display(.none).important()
        #expect(chain.declarations.map(\.description) == ["opacity:1", "display:none!important"])
    }

    @Test
    func `every step of a chain declares, a property's own none included`() {
        let chain = HTML.Empty().css.transition(.none).outline(.none).textDecoration(.none).border(.none).boxShadow(.none)
        #expect(
            chain.declarations.map(\.description) == [
                "transition:none 0s ease", "outline:none", "text-decoration:none", "border:none", "box-shadow:none",
            ]
        )
    }

    @Test
    func `a property takes a custom property in place of its value`() {
        let ink = W3C.CSS.Variable<W3C_CSS_Values.Color>("ink")
        let wash = W3C.CSS.Variable<W3C_CSS_Color.Opacity>("wash")
        let chain = HTML.Empty().css.color(.variable(ink)).background(.variable(ink)).opacity(.variable(wash, fallback: 1))
        #expect(chain.declarations.map(\.description) == ["color:var(--ink)", "background:var(--ink)", "opacity:var(--wash, 1)"])
    }

    @Test
    func `a length is written as the CSS reads`() {
        let chain = HTML.Empty().css.fontSize(.px(13)).gap(.px(16)).fontSize(.clamp(.px(32), .vw(5), .px(42)))
        #expect(chain.declarations.map(\.description) == ["font-size:13px", "gap:16px", "font-size:clamp(32px, 5vw, 42px)"])
    }

    @Test
    func `a property under the WebKit prefix keeps its typed value`() {
        let chain = HTML.Empty().css
            .webkit(BackdropFilter.blur(.px(8)))
            .webkit(LineClamp.lines(2))
            .webkit(BoxOrient.vertical)
            .display(.webkitBox)
            .webkitFontSmoothing(.antialiased)
        #expect(
            chain.declarations.map(\.description) == [
                "-webkit-backdrop-filter:blur(8px)", "-webkit-line-clamp:2", "-webkit-box-orient:vertical",
                "display:-webkit-box", "-webkit-font-smoothing:antialiased",
            ]
        )
    }
}
