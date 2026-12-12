#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import CSS_HTML_Rendering
    import Testing

    extension Allocations {
        @Test func `WHATWG.HTML.CSS properties from p`() {
            let view = WHATWG.HTML.Empty().css
            Self.record("WHATWG.HTML.CSS.padding(_:)", expected: 1) {
                Benchmark.consume(view.padding(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.paddingBlock(_:)", expected: 3) {
                Benchmark.consume(view.paddingBlock(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.paddingBlockEnd(_:)", expected: 4) {
                Benchmark.consume(view.paddingBlockEnd(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.paddingBlockStart(_:)", expected: 4) {
                Benchmark.consume(view.paddingBlockStart(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.paddingBottom(_:)", expected: 3) {
                Benchmark.consume(view.paddingBottom(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.paddingInline(_:)", expected: 3) {
                Benchmark.consume(view.paddingInline(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.paddingInlineEnd(_:)", expected: 4) {
                Benchmark.consume(view.paddingInlineEnd(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.paddingInlineStart(_:)", expected: 4) {
                Benchmark.consume(view.paddingInlineStart(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.paddingLeft(_:)", expected: 3) {
                Benchmark.consume(view.paddingLeft(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.paddingRight(_:)", expected: 3) {
                Benchmark.consume(view.paddingRight(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.paddingTop(_:)", expected: 3) {
                Benchmark.consume(view.paddingTop(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.pageBreakAfter(_:)", expected: 4) {
                Benchmark.consume(view.pageBreakAfter(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.pageBreakBefore(_:)", expected: 4) {
                Benchmark.consume(view.pageBreakBefore(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.pageBreakInside(_:)", expected: 4) {
                Benchmark.consume(view.pageBreakInside(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.paintOrder(_:)", expected: 3) {
                Benchmark.consume(view.paintOrder(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.perspective(_:)", expected: 3) {
                Benchmark.consume(view.perspective(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.perspectiveOrigin(_:)", expected: 4) {
                Benchmark.consume(view.perspectiveOrigin(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.placeContent(_:)", expected: 3) {
                Benchmark.consume(view.placeContent(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.placeItems(_:)", expected: 3) {
                Benchmark.consume(view.placeItems(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.placeSelf(_:)", expected: 3) {
                Benchmark.consume(view.placeSelf(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.pointerEvents(_:)", expected: 3) {
                Benchmark.consume(view.pointerEvents(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.position(_:)", expected: 3) {
                Benchmark.consume(view.position(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.positionAnchor(_:)", expected: 4) {
                Benchmark.consume(view.positionAnchor(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.positionArea(_:)", expected: 3) {
                Benchmark.consume(view.positionArea(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.positionTryFallbacks(_:)", expected: 4) {
                Benchmark.consume(view.positionTryFallbacks(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.positionTryOrder(_:)", expected: 4) {
                Benchmark.consume(view.positionTryOrder(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.positionVisibility(_:)", expected: 4) {
                Benchmark.consume(view.positionVisibility(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.printColorAdjust(_:)", expected: 4) {
                Benchmark.consume(view.printColorAdjust(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.punctuationWrap(_:)", expected: 4) {
                Benchmark.consume(view.punctuationWrap(.global(.inherit)))
            }
        }

        @Test func `WHATWG.HTML.CSS properties from q`() {
            let view = WHATWG.HTML.Empty().css
            Self.record("WHATWG.HTML.CSS.quotes(_:)", expected: 1) {
                Benchmark.consume(view.quotes(.global(.inherit)))
            }
        }

        @Test func `WHATWG.HTML.CSS properties from r`() {
            let view = WHATWG.HTML.Empty().css
            Self.record("WHATWG.HTML.CSS.r(_:)", expected: 1) {
                Benchmark.consume(view.r(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.resize(_:)", expected: 1) {
                Benchmark.consume(view.resize(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.right(_:)", expected: 1) {
                Benchmark.consume(view.right(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.rotate(_:)", expected: 1) {
                Benchmark.consume(view.rotate(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.rowGap(_:)", expected: 1) {
                Benchmark.consume(view.rowGap(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.rubyAlign(_:)", expected: 3) {
                Benchmark.consume(view.rubyAlign(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.rubyPosition(_:)", expected: 3) {
                Benchmark.consume(view.rubyPosition(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.rx(_:)", expected: 1) {
                Benchmark.consume(view.rx(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.ry(_:)", expected: 1) {
                Benchmark.consume(view.ry(.global(.inherit)))
            }
        }
    }
#endif
