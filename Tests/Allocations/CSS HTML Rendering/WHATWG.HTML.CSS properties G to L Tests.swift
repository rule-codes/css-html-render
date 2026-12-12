#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import CSS_HTML_Rendering
    import Testing

    extension Allocations {
        @Test func `WHATWG.HTML.CSS properties from g`() {
            let view = WHATWG.HTML.Empty().css
            Self.record("WHATWG.HTML.CSS.gap(_:)", expected: 1) {
                Benchmark.consume(view.gap(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.grid(_:)", expected: 1) {
                Benchmark.consume(view.grid(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.gridArea(_:)", expected: 3) {
                Benchmark.consume(view.gridArea(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.gridAutoColumns(_:)", expected: 4) {
                Benchmark.consume(view.gridAutoColumns(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.gridAutoFlow(_:)", expected: 3) {
                Benchmark.consume(view.gridAutoFlow(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.gridAutoRows(_:)", expected: 3) {
                Benchmark.consume(view.gridAutoRows(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.gridColumn(_:)", expected: 3) {
                Benchmark.consume(view.gridColumn(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.gridColumnEnd(_:)", expected: 4) {
                Benchmark.consume(view.gridColumnEnd(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.gridColumnStart(_:)", expected: 4) {
                Benchmark.consume(view.gridColumnStart(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.gridRow(_:)", expected: 3) {
                Benchmark.consume(view.gridRow(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.gridRowEnd(_:)", expected: 3) {
                Benchmark.consume(view.gridRowEnd(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.gridRowStart(_:)", expected: 3) {
                Benchmark.consume(view.gridRowStart(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.gridTemplate(_:)", expected: 3) {
                Benchmark.consume(view.gridTemplate(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.gridTemplateAreas(_:)", expected: 4) {
                Benchmark.consume(view.gridTemplateAreas(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.gridTemplateColumns(_:)", expected: 4) {
                Benchmark.consume(view.gridTemplateColumns(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.gridTemplateRows(_:)", expected: 4) {
                Benchmark.consume(view.gridTemplateRows(.global(.inherit)))
            }
        }

        @Test func `WHATWG.HTML.CSS properties from h`() {
            let view = WHATWG.HTML.Empty().css
            Self.record("WHATWG.HTML.CSS.hangingPunctuation(_:)", expected: 4) {
                Benchmark.consume(view.hangingPunctuation(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.height(_:)", expected: 1) {
                Benchmark.consume(view.height(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.hyphenateCharacter(_:)", expected: 4) {
                Benchmark.consume(view.hyphenateCharacter(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.hyphenateLimitChars(_:)", expected: 4) {
                Benchmark.consume(view.hyphenateLimitChars(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.hyphens(_:)", expected: 1) {
                Benchmark.consume(view.hyphens(.global(.inherit)))
            }
        }

        @Test func `WHATWG.HTML.CSS properties from i`() {
            let view = WHATWG.HTML.Empty().css
            Self.record("WHATWG.HTML.CSS.imageOrientation(_:)", expected: 4) {
                Benchmark.consume(view.imageOrientation(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.imageRendering(_:)", expected: 4) {
                Benchmark.consume(view.imageRendering(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.imageResolution(_:)", expected: 4) {
                Benchmark.consume(view.imageResolution(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.imeMode(_:)", expected: 3) {
                Benchmark.consume(view.imeMode(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.initialLetter(_:)", expected: 3) {
                Benchmark.consume(view.initialLetter(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.inlineSize(_:)", expected: 3) {
                Benchmark.consume(view.inlineSize(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.inset(_:)", expected: 1) {
                Benchmark.consume(view.inset(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.insetBlock(_:)", expected: 3) {
                Benchmark.consume(view.insetBlock(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.insetBlockEnd(_:)", expected: 4) {
                Benchmark.consume(view.insetBlockEnd(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.insetBlockStart(_:)", expected: 4) {
                Benchmark.consume(view.insetBlockStart(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.insetInline(_:)", expected: 3) {
                Benchmark.consume(view.insetInline(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.insetInlineEnd(_:)", expected: 4) {
                Benchmark.consume(view.insetInlineEnd(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.insetInlineStart(_:)", expected: 4) {
                Benchmark.consume(view.insetInlineStart(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.interpolateSize(_:)", expected: 4) {
                Benchmark.consume(view.interpolateSize(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.isolation(_:)", expected: 3) {
                Benchmark.consume(view.isolation(.global(.inherit)))
            }
        }

        @Test func `WHATWG.HTML.CSS properties from j`() {
            let view = WHATWG.HTML.Empty().css
            Self.record("WHATWG.HTML.CSS.justifyContent(_:)", expected: 4) {
                Benchmark.consume(view.justifyContent(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.justifyItems(_:)", expected: 3) {
                Benchmark.consume(view.justifyItems(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.justifySelf(_:)", expected: 3) {
                Benchmark.consume(view.justifySelf(.global(.inherit)))
            }
        }

        @Test func `WHATWG.HTML.CSS properties from l`() {
            let view = WHATWG.HTML.Empty().css
            Self.record("WHATWG.HTML.CSS.left(_:)", expected: 1) {
                Benchmark.consume(view.left(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.letterSpacing(_:)", expected: 3) {
                Benchmark.consume(view.letterSpacing(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.letterSpacingEastAsian(_:)", expected: 4) {
                Benchmark.consume(view.letterSpacingEastAsian(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.lightingColor(_:)", expected: 3) {
                Benchmark.consume(view.lightingColor(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.lineBreak(_:)", expected: 3) {
                Benchmark.consume(view.lineBreak(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.lineClamp(_:)", expected: 3) {
                Benchmark.consume(view.lineClamp(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.lineHeight(_:)", expected: 3) {
                Benchmark.consume(view.lineHeight(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.lineHeightStep(_:)", expected: 4) {
                Benchmark.consume(view.lineHeightStep(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.listStyle(_:)", expected: 3) {
                Benchmark.consume(view.listStyle(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.listStyleImage(_:)", expected: 4) {
                Benchmark.consume(view.listStyleImage(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.listStylePosition(_:)", expected: 4) {
                Benchmark.consume(view.listStylePosition(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.listStyleType(_:)", expected: 4) {
                Benchmark.consume(view.listStyleType(.global(.inherit)))
            }
        }
    }
#endif
