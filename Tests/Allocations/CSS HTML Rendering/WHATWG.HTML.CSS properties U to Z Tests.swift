#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import CSS_HTML_Rendering
    import Testing

    extension Allocations {
        @Test func `WHATWG.HTML.CSS properties from u`() {
            let view = WHATWG.HTML.Empty().css
            Self.record("WHATWG.HTML.CSS.unicodeBidi(_:)", expected: 3) {
                Benchmark.consume(view.unicodeBidi(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.userModify(_:)", expected: 3) {
                Benchmark.consume(view.userModify(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.userSelect(_:)", expected: 3) {
                Benchmark.consume(view.userSelect(.global(.inherit)))
            }
        }

        @Test func `WHATWG.HTML.CSS properties from v`() {
            let view = WHATWG.HTML.Empty().css
            Self.record("WHATWG.HTML.CSS.vectorEffect(_:)", expected: 3) {
                Benchmark.consume(view.vectorEffect(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.verticalAlign(_:)", expected: 3) {
                Benchmark.consume(view.verticalAlign(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.viewTimeline(_:)", expected: 3) {
                Benchmark.consume(view.viewTimeline(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.viewTimelineAxis(_:)", expected: 4) {
                Benchmark.consume(view.viewTimelineAxis(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.viewTimelineInset(_:)", expected: 4) {
                Benchmark.consume(view.viewTimelineInset(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.viewTimelineName(_:)", expected: 4) {
                Benchmark.consume(view.viewTimelineName(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.viewTransitionName(_:)", expected: 4) {
                Benchmark.consume(view.viewTransitionName(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.visibility(_:)", expected: 3) {
                Benchmark.consume(view.visibility(.global(.inherit)))
            }
        }

        @Test func `WHATWG.HTML.CSS properties from w`() {
            let view = WHATWG.HTML.Empty().css
            Self.record("WHATWG.HTML.CSS.webkitBorderBefore(_:)", expected: 4) {
                Benchmark.consume(view.webkitBorderBefore(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.webkitBoxReflect(_:)", expected: 4) {
                Benchmark.consume(view.webkitBoxReflect(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.webkitFontSmoothing(_:)", expected: 4) {
                Benchmark.consume(view.webkitFontSmoothing(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.webkitMaskBoxImage(_:)", expected: 4) {
                Benchmark.consume(view.webkitMaskBoxImage(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.webkitMaskComposite(_:)", expected: 4) {
                Benchmark.consume(view.webkitMaskComposite(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.webkitMaskPositionX(_:)", expected: 4) {
                Benchmark.consume(view.webkitMaskPositionX(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.webkitMaskPositionY(_:)", expected: 4) {
                Benchmark.consume(view.webkitMaskPositionY(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.webkitMaskRepeatX(_:)", expected: 4) {
                Benchmark.consume(view.webkitMaskRepeatX(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.webkitMaskRepeatY(_:)", expected: 4) {
                Benchmark.consume(view.webkitMaskRepeatY(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.webkitTapHighlightColor(_:)", expected: 4) {
                Benchmark.consume(view.webkitTapHighlightColor(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.webkitTextFillColor(_:)", expected: 4) {
                Benchmark.consume(view.webkitTextFillColor(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.webkitTextSecurity(_:)", expected: 4) {
                Benchmark.consume(view.webkitTextSecurity(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.webkitTextStroke(_:)", expected: 4) {
                Benchmark.consume(view.webkitTextStroke(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.webkitTextStrokeColor(_:)", expected: 4) {
                Benchmark.consume(view.webkitTextStrokeColor(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.webkitTextStrokeWidth(_:)", expected: 4) {
                Benchmark.consume(view.webkitTextStrokeWidth(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.webkitTouchCallout(_:)", expected: 4) {
                Benchmark.consume(view.webkitTouchCallout(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.whiteSpace(_:)", expected: 3) {
                Benchmark.consume(view.whiteSpace(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.whiteSpaceCollapse(_:)", expected: 4) {
                Benchmark.consume(view.whiteSpaceCollapse(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.widows(_:)", expected: 1) {
                Benchmark.consume(view.widows(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.width(_:)", expected: 1) {
                Benchmark.consume(view.width(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.willChange(_:)", expected: 3) {
                Benchmark.consume(view.willChange(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.wordBreak(_:)", expected: 3) {
                Benchmark.consume(view.wordBreak(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.wordSpacing(_:)", expected: 3) {
                Benchmark.consume(view.wordSpacing(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.writingMode(_:)", expected: 3) {
                Benchmark.consume(view.writingMode(.global(.inherit)))
            }
        }

        @Test func `WHATWG.HTML.CSS properties from x`() {
            let view = WHATWG.HTML.Empty().css
            Self.record("WHATWG.HTML.CSS.x(_:)", expected: 1) {
                Benchmark.consume(view.x(.global(.inherit)))
            }
        }

        @Test func `WHATWG.HTML.CSS properties from y`() {
            let view = WHATWG.HTML.Empty().css
            Self.record("WHATWG.HTML.CSS.y(_:)", expected: 1) {
                Benchmark.consume(view.y(.global(.inherit)))
            }
        }

        @Test func `WHATWG.HTML.CSS properties from z`() {
            let view = WHATWG.HTML.Empty().css
            Self.record("WHATWG.HTML.CSS.zIndex(_:)", expected: 1) {
                Benchmark.consume(view.zIndex(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.zoom(_:)", expected: 1) {
                Benchmark.consume(view.zoom(.global(.inherit)))
            }
        }
    }
#endif
