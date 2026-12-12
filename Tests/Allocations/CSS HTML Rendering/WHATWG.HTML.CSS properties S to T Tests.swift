#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import CSS_HTML_Rendering
    import Testing

    extension Allocations {
        @Test func `WHATWG.HTML.CSS properties from s`() {
            let view = WHATWG.HTML.Empty().css
            Self.record("WHATWG.HTML.CSS.scale(_:)", expected: 1) {
                Benchmark.consume(view.scale(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.scrollBehavior(_:)", expected: 4) {
                Benchmark.consume(view.scrollBehavior(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.scrollMargin(_:)", expected: 3) {
                Benchmark.consume(view.scrollMargin(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.scrollMarginBlock(_:)", expected: 4) {
                Benchmark.consume(view.scrollMarginBlock(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.scrollMarginBlockEnd(_:)", expected: 4) {
                Benchmark.consume(view.scrollMarginBlockEnd(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.scrollMarginBlockStart(_:)", expected: 4) {
                Benchmark.consume(view.scrollMarginBlockStart(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.scrollMarginBottom(_:)", expected: 4) {
                Benchmark.consume(view.scrollMarginBottom(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.scrollMarginInline(_:)", expected: 4) {
                Benchmark.consume(view.scrollMarginInline(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.scrollMarginInlineEnd(_:)", expected: 4) {
                Benchmark.consume(view.scrollMarginInlineEnd(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.scrollMarginInlineStart(_:)", expected: 4) {
                Benchmark.consume(view.scrollMarginInlineStart(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.scrollMarginLeft(_:)", expected: 4) {
                Benchmark.consume(view.scrollMarginLeft(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.scrollMarginRight(_:)", expected: 4) {
                Benchmark.consume(view.scrollMarginRight(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.scrollMarginTop(_:)", expected: 4) {
                Benchmark.consume(view.scrollMarginTop(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.scrollPadding(_:)", expected: 3) {
                Benchmark.consume(view.scrollPadding(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.scrollPaddingBlock(_:)", expected: 4) {
                Benchmark.consume(view.scrollPaddingBlock(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.scrollPaddingBlockEnd(_:)", expected: 4) {
                Benchmark.consume(view.scrollPaddingBlockEnd(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.scrollPaddingBlockStart(_:)", expected: 4) {
                Benchmark.consume(view.scrollPaddingBlockStart(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.scrollPaddingBottom(_:)", expected: 4) {
                Benchmark.consume(view.scrollPaddingBottom(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.scrollPaddingInline(_:)", expected: 4) {
                Benchmark.consume(view.scrollPaddingInline(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.scrollPaddingInlineEnd(_:)", expected: 4) {
                Benchmark.consume(view.scrollPaddingInlineEnd(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.scrollPaddingInlineStart(_:)", expected: 4) {
                Benchmark.consume(view.scrollPaddingInlineStart(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.scrollPaddingLeft(_:)", expected: 4) {
                Benchmark.consume(view.scrollPaddingLeft(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.scrollPaddingRight(_:)", expected: 4) {
                Benchmark.consume(view.scrollPaddingRight(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.scrollPaddingTop(_:)", expected: 4) {
                Benchmark.consume(view.scrollPaddingTop(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.scrollSnapAlign(_:)", expected: 4) {
                Benchmark.consume(view.scrollSnapAlign(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.scrollSnapStop(_:)", expected: 4) {
                Benchmark.consume(view.scrollSnapStop(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.scrollSnapType(_:)", expected: 4) {
                Benchmark.consume(view.scrollSnapType(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.scrollTimeline(_:)", expected: 4) {
                Benchmark.consume(view.scrollTimeline(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.scrollTimelineAxis(_:)", expected: 4) {
                Benchmark.consume(view.scrollTimelineAxis(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.scrollTimelineName(_:)", expected: 4) {
                Benchmark.consume(view.scrollTimelineName(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.scrollbarColor(_:)", expected: 4) {
                Benchmark.consume(view.scrollbarColor(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.scrollbarGutter(_:)", expected: 4) {
                Benchmark.consume(view.scrollbarGutter(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.scrollbarWidth(_:)", expected: 4) {
                Benchmark.consume(view.scrollbarWidth(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.shapeImageThreshold(_:)", expected: 4) {
                Benchmark.consume(view.shapeImageThreshold(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.shapeMargin(_:)", expected: 3) {
                Benchmark.consume(view.shapeMargin(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.shapeOutside(_:)", expected: 3) {
                Benchmark.consume(view.shapeOutside(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.shapeRendering(_:)", expected: 4) {
                Benchmark.consume(view.shapeRendering(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.size(_:)", expected: 1) {
                Benchmark.consume(view.size(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.speakAs(_:)", expected: 3) {
                Benchmark.consume(view.speakAs(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.stopColor(_:)", expected: 3) {
                Benchmark.consume(view.stopColor(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.stopOpacity(_:)", expected: 3) {
                Benchmark.consume(view.stopOpacity(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.stroke(_:)", expected: 2) {
                Benchmark.consume(view.stroke(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.strokeDasharray(_:)", expected: 4) {
                Benchmark.consume(view.strokeDasharray(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.strokeDashoffset(_:)", expected: 4) {
                Benchmark.consume(view.strokeDashoffset(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.strokeLinecap(_:)", expected: 3) {
                Benchmark.consume(view.strokeLinecap(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.strokeLinejoin(_:)", expected: 4) {
                Benchmark.consume(view.strokeLinejoin(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.strokeMiterlimit(_:)", expected: 4) {
                Benchmark.consume(view.strokeMiterlimit(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.strokeOpacity(_:)", expected: 3) {
                Benchmark.consume(view.strokeOpacity(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.strokeWidth(_:)", expected: 3) {
                Benchmark.consume(view.strokeWidth(.global(.inherit)))
            }
        }

        @Test func `WHATWG.HTML.CSS properties from t`() {
            let view = WHATWG.HTML.Empty().css
            Self.record("WHATWG.HTML.CSS.tabSize(_:)", expected: 3) {
                Benchmark.consume(view.tabSize(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.tableLayout(_:)", expected: 3) {
                Benchmark.consume(view.tableLayout(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.textAlign(_:)", expected: 3) {
                Benchmark.consume(view.textAlign(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.textAlignLast(_:)", expected: 4) {
                Benchmark.consume(view.textAlignLast(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.textAnchor(_:)", expected: 3) {
                Benchmark.consume(view.textAnchor(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.textAutospace(_:)", expected: 3) {
                Benchmark.consume(view.textAutospace(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.textBox(_:)", expected: 3) {
                Benchmark.consume(view.textBox(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.textBoxEdge(_:)", expected: 3) {
                Benchmark.consume(view.textBoxEdge(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.textBoxTrim(_:)", expected: 3) {
                Benchmark.consume(view.textBoxTrim(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.textCombineUpright(_:)", expected: 4) {
                Benchmark.consume(view.textCombineUpright(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.textDecoration(_:)", expected: 4) {
                Benchmark.consume(view.textDecoration(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.textDecorationColor(_:)", expected: 4) {
                Benchmark.consume(view.textDecorationColor(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.textDecorationLine(_:)", expected: 4) {
                Benchmark.consume(view.textDecorationLine(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.textDecorationSkip(_:)", expected: 4) {
                Benchmark.consume(view.textDecorationSkip(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.textDecorationSkipInk(_:)", expected: 4) {
                Benchmark.consume(view.textDecorationSkipInk(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.textDecorationStyle(_:)", expected: 4) {
                Benchmark.consume(view.textDecorationStyle(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.textDecorationThickness(_:)", expected: 4) {
                Benchmark.consume(view.textDecorationThickness(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.textEmphasis(_:)", expected: 3) {
                Benchmark.consume(view.textEmphasis(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.textEmphasisColor(_:)", expected: 4) {
                Benchmark.consume(view.textEmphasisColor(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.textEmphasisPosition(_:)", expected: 4) {
                Benchmark.consume(view.textEmphasisPosition(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.textEmphasisStyle(_:)", expected: 4) {
                Benchmark.consume(view.textEmphasisStyle(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.textIndent(_:)", expected: 3) {
                Benchmark.consume(view.textIndent(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.textJustify(_:)", expected: 3) {
                Benchmark.consume(view.textJustify(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.textKashidaSpace(_:)", expected: 4) {
                Benchmark.consume(view.textKashidaSpace(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.textOrientation(_:)", expected: 4) {
                Benchmark.consume(view.textOrientation(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.textOverflow(_:)", expected: 3) {
                Benchmark.consume(view.textOverflow(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.textRendering(_:)", expected: 3) {
                Benchmark.consume(view.textRendering(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.textShadow(_:)", expected: 3) {
                Benchmark.consume(view.textShadow(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.textSizeAdjust(_:)", expected: 4) {
                Benchmark.consume(view.textSizeAdjust(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.textSpacing(_:)", expected: 3) {
                Benchmark.consume(view.textSpacing(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.textSpacingTrim(_:)", expected: 4) {
                Benchmark.consume(view.textSpacingTrim(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.textTransform(_:)", expected: 3) {
                Benchmark.consume(view.textTransform(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.textUnderlineOffset(_:)", expected: 4) {
                Benchmark.consume(view.textUnderlineOffset(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.textUnderlinePosition(_:)", expected: 4) {
                Benchmark.consume(view.textUnderlinePosition(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.textWrap(_:)", expected: 3) {
                Benchmark.consume(view.textWrap(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.textWrapMode(_:)", expected: 3) {
                Benchmark.consume(view.textWrapMode(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.textWrapStyle(_:)", expected: 4) {
                Benchmark.consume(view.textWrapStyle(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.timelineScope(_:)", expected: 3) {
                Benchmark.consume(view.timelineScope(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.top(_:)", expected: 1) {
                Benchmark.consume(view.top(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.touchAction(_:)", expected: 3) {
                Benchmark.consume(view.touchAction(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.transform(_:)", expected: 3) {
                Benchmark.consume(view.transform(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.transformBox(_:)", expected: 3) {
                Benchmark.consume(view.transformBox(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.transformOrigin(_:)", expected: 4) {
                Benchmark.consume(view.transformOrigin(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.transformStyle(_:)", expected: 4) {
                Benchmark.consume(view.transformStyle(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.transition(_:)", expected: 4) {
                Benchmark.consume(view.transition(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.transitionBehavior(_:)", expected: 5) {
                Benchmark.consume(view.transitionBehavior(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.transitionDelay(_:)", expected: 5) {
                Benchmark.consume(view.transitionDelay(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.transitionDuration(_:)", expected: 5) {
                Benchmark.consume(view.transitionDuration(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.transitionProperty(_:)", expected: 5) {
                Benchmark.consume(view.transitionProperty(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.transitionTimingFunction(_:)", expected: 5) {
                Benchmark.consume(view.transitionTimingFunction(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.translate(_:)", expected: 3) {
                Benchmark.consume(view.translate(.global(.inherit)))
            }
        }
    }
#endif
