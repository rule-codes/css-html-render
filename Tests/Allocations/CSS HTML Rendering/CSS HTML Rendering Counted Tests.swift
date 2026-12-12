#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import CSS_HTML_Rendering
    import Testing
    import W3C_CSS_Backgrounds
    import W3C_CSS_Color
    import W3C_CSS_Display
    import W3C_CSS_Media_Queries
    import W3C_CSS_UI
    import W3C_CSS_Values
    import W3C_CSS_Variables

    extension Allocations {
        @Test func `WHATWG.HTML.CSS construction`() {
            let empty = WHATWG.HTML.Empty()
            Self.record("WHATWG.HTML.CSS.init(base:)", expected: 0) {
                Benchmark.consume(WHATWG.HTML.CSS(base: empty))
            }
            Self.record("WHATWG.HTML.View.css", expected: 0) {
                Benchmark.consume(empty.css)
            }
            Self.record("WHATWG.HTML.CSS.body", expected: 0) {
                Benchmark.consume(empty.css.body)
            }
            Self.record("cssBuilder(_:)", expected: 0) {
                Benchmark.consume(cssBuilder { WHATWG.HTML.Empty() })
            }
            Self.record("CSS.Builder.buildFinalResult(_:)", expected: 0) {
                Benchmark.consume(CSS.Builder.buildFinalResult(empty))
            }
            Self.record("CSS.Builder.buildBlock(_:)", expected: 1) {
                Benchmark.consume(CSS.Builder.buildBlock(empty, empty))
            }
        }

        @Test func `WHATWG.HTML.CSS inline styles`() {
            let view = WHATWG.HTML.Empty().css
            Self.record("WHATWG.HTML.CSS.inlineStyle(_:)", expected: 1) {
                Benchmark.consume(view.inlineStyle(W3C.CSS.Display.flex))
            }
            Self.record("WHATWG.HTML.CSS.inlineStyle(_:_:)", expected: 3) {
                Benchmark.consume(view.inlineStyle("gap", "16px"))
            }
            Self.record("WHATWG.HTML.View.inlineStyle(_:_:)", expected: 1) {
                Benchmark.consume(WHATWG.HTML.Empty().inlineStyle(W3C.CSS.Display.self, .inherit))
            }
            Self.record("WHATWG.HTML.CSS.important()", expected: 3) {
                Benchmark.consume(view.display(.none).important())
            }
            Self.record("WHATWG.HTML.CSS.set(_:_:)", expected: 10) {
                Benchmark.consume(view.set(W3C.CSS.Variable<W3C.CSS.Length>("side"), .px(52)))
            }
            Self.record("WHATWG.HTML.CSS.webkit(_:)", expected: 5) {
                Benchmark.consume(view.webkit(W3C.CSS.BoxOrient.vertical))
            }
        }

        @Test func `WHATWG.HTML.CSS context modifiers`() {
            let view = WHATWG.HTML.Empty().css
            let styled = view.color(.global(.inherit))
            Self.record("WHATWG.HTML.CSS.media(_:_:)", expected: 1) {
                Benchmark.consume(view.media(.print) { $0.display(.none) })
            }
            Self.record("WHATWG.HTML.CSS.pseudo(_:_:)", expected: 1) {
                Benchmark.consume(view.pseudo(.hover) { $0.display(.none) })
            }
            Self.record("WHATWG.HTML.CSS.selector(_:_:)", expected: 1) {
                Benchmark.consume(view.selector("my-component") { $0.display(.none) })
            }
            Self.record("WHATWG.HTML.CSS.dark(_:)", expected: 10) {
                Benchmark.consume(view.dark { $0.display(.none) })
                Benchmark.consume(styled.dark(.global(.initial)))
            }
            Self.record("WHATWG.HTML.CSS.light(_:)", expected: 10) {
                Benchmark.consume(view.light { $0.display(.none) })
                Benchmark.consume(styled.light(.global(.initial)))
            }
            Self.record("WHATWG.HTML.CSS.hover(_:)", expected: 2) {
                Benchmark.consume(view.hover { $0.display(.none) })
                Benchmark.consume(styled.hover(.global(.initial)))
            }
            Self.record("WHATWG.HTML.CSS.focus(_:)", expected: 2) {
                Benchmark.consume(view.focus { $0.display(.none) })
                Benchmark.consume(styled.focus(.global(.initial)))
            }
            Self.record("WHATWG.HTML.CSS.active(_:)", expected: 2) {
                Benchmark.consume(view.active { $0.display(.none) })
                Benchmark.consume(styled.active(.global(.initial)))
            }
            Self.record("WHATWG.HTML.CSS.print(_:)", expected: 1) {
                Benchmark.consume(view.print { $0.display(.none) })
            }
            Self.record("WHATWG.HTML.CSS.screen(_:)", expected: 1) {
                Benchmark.consume(view.screen { $0.display(.none) })
            }
            Self.record("WHATWG.HTML.CSS.desktop(_:)", expected: 5) {
                Benchmark.consume(view.desktop { $0.display(.none) })
            }
            Self.record("WHATWG.HTML.CSS.mobile(_:)", expected: 5) {
                Benchmark.consume(view.mobile { $0.display(.none) })
            }
            Self.record("WHATWG.HTML.CSS.disabled(_:)", expected: 1) {
                Benchmark.consume(view.disabled { $0.display(.none) })
            }
            Self.record("WHATWG.HTML.CSS.visited(_:)", expected: 1) {
                Benchmark.consume(view.visited { $0.display(.none) })
            }
            Self.record("WHATWG.HTML.CSS.firstChild(_:)", expected: 1) {
                Benchmark.consume(view.firstChild { $0.display(.none) })
            }
            Self.record("WHATWG.HTML.CSS.lastChild(_:)", expected: 1) {
                Benchmark.consume(view.lastChild { $0.display(.none) })
            }
            Self.record("WHATWG.HTML.CSS.checked(_:)", expected: 1) {
                Benchmark.consume(view.checked { $0.display(.none) })
            }
            Self.record("WHATWG.HTML.CSS.placeholderShown(_:)", expected: 1) {
                Benchmark.consume(view.placeholderShown { $0.display(.none) })
            }
            Self.record("WHATWG.HTML.CSS.before(_:)", expected: 1) {
                Benchmark.consume(view.before { $0.display(.none) })
            }
            Self.record("WHATWG.HTML.CSS.after(_:)", expected: 1) {
                Benchmark.consume(view.after { $0.display(.none) })
            }
        }

        @Test func `WHATWG.HTML.Style declarations`() {
            let empty = WHATWG.HTML.Empty()
            let chain = empty.css.display(.none)
            let declaration = W3C.CSS.Display.none.declaration
            let declared = WHATWG.HTML.Style.Declared(declaration)
            Self.record("WHATWG.HTML.Empty.declared", expected: 0) {
                Benchmark.consume(empty.declared)
            }
            Self.record("WHATWG.HTML.Styled.declared", expected: 2) {
                Benchmark.consume(chain.base.declared)
            }
            Self.record("WHATWG.HTML.CSS.declared", expected: 2) {
                Benchmark.consume(chain.declared)
            }
            Self.record("WHATWG.HTML.Style.Declared.init(_:atRule:selector:pseudo:)", expected: 0) {
                Benchmark.consume(WHATWG.HTML.Style.Declared(declaration, pseudo: .hover))
            }
            Self.record("WHATWG.HTML.Style.Declared.isContextFree", expected: 0) {
                Benchmark.consume(declared.isContextFree)
            }
        }

        @Test func `WHATWG.HTML.Style wrappers`() {
            let global = WHATWG.HTML.Style.Global<W3C.CSS.Display>(.inherit)
            let raw = WHATWG.HTML.Style.Raw<W3C.CSS.Display>("flex")
            let named = WHATWG.HTML.Style.Named("gap", "16px")
            Self.record("WHATWG.HTML.Style.Global.init(_:)", expected: 0) {
                Benchmark.consume(WHATWG.HTML.Style.Global<W3C.CSS.Display>(.inherit))
            }
            Self.record("WHATWG.HTML.Style.Global.global(_:)", expected: 0) {
                Benchmark.consume(WHATWG.HTML.Style.Global<W3C.CSS.Display>.global(.initial))
            }
            Self.record("WHATWG.HTML.Style.Global.property", expected: 0) {
                Benchmark.consume(WHATWG.HTML.Style.Global<W3C.CSS.Display>.property)
            }
            Self.record("WHATWG.HTML.Style.Global.description", expected: 0) {
                Benchmark.consume(global.description)
            }
            Self.record("WHATWG.HTML.Style.Raw.init(_:)", expected: 0) {
                Benchmark.consume(WHATWG.HTML.Style.Raw<W3C.CSS.Display>("flex"))
            }
            Self.record("WHATWG.HTML.Style.Raw.global(_:)", expected: 0) {
                Benchmark.consume(WHATWG.HTML.Style.Raw<W3C.CSS.Display>.global(.initial))
            }
            Self.record("WHATWG.HTML.Style.Raw.property", expected: 0) {
                Benchmark.consume(WHATWG.HTML.Style.Raw<W3C.CSS.Display>.property)
            }
            Self.record("WHATWG.HTML.Style.Raw.description", expected: 0) {
                Benchmark.consume(raw.description)
            }
            Self.record("WHATWG.HTML.Style.Named.init(_:_:)", expected: 0) {
                Benchmark.consume(WHATWG.HTML.Style.Named("gap", "16px"))
            }
            Self.record("WHATWG.HTML.Style.Named.global(_:)", expected: 0) {
                Benchmark.consume(WHATWG.HTML.Style.Named.global(.initial))
            }
            Self.record("WHATWG.HTML.Style.Named.property", expected: 0) {
                Benchmark.consume(WHATWG.HTML.Style.Named.property)
            }
            Self.record("WHATWG.HTML.Style.Named.description", expected: 0) {
                Benchmark.consume(named.description)
            }
            Self.record("WHATWG.HTML.Style.Named.declaration", expected: 2) {
                Benchmark.consume(named.declaration)
            }
        }
    }
#endif
