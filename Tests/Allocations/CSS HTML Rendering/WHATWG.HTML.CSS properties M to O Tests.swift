#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import CSS_HTML_Rendering
    import Testing

    extension Allocations {
        @Test func `WHATWG.HTML.CSS properties from m`() {
            let view = WHATWG.HTML.Empty().css
            Self.record("WHATWG.HTML.CSS.margin(_:)", expected: 1) {
                Benchmark.consume(view.margin(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.marginBlock(_:)", expected: 3) {
                Benchmark.consume(view.marginBlock(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.marginBlockEnd(_:)", expected: 4) {
                Benchmark.consume(view.marginBlockEnd(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.marginBlockStart(_:)", expected: 4) {
                Benchmark.consume(view.marginBlockStart(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.marginBottom(_:)", expected: 3) {
                Benchmark.consume(view.marginBottom(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.marginInline(_:)", expected: 3) {
                Benchmark.consume(view.marginInline(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.marginInlineEnd(_:)", expected: 4) {
                Benchmark.consume(view.marginInlineEnd(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.marginInlineStart(_:)", expected: 4) {
                Benchmark.consume(view.marginInlineStart(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.marginLeft(_:)", expected: 3) {
                Benchmark.consume(view.marginLeft(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.marginRight(_:)", expected: 3) {
                Benchmark.consume(view.marginRight(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.marginTop(_:)", expected: 3) {
                Benchmark.consume(view.marginTop(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.marginTrim(_:)", expected: 3) {
                Benchmark.consume(view.marginTrim(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.marker(_:)", expected: 1) {
                Benchmark.consume(view.marker(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.markerEnd(_:)", expected: 3) {
                Benchmark.consume(view.markerEnd(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.markerMid(_:)", expected: 3) {
                Benchmark.consume(view.markerMid(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.markerStart(_:)", expected: 3) {
                Benchmark.consume(view.markerStart(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.mask(_:)", expected: 1) {
                Benchmark.consume(view.mask(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.maskBorder(_:)", expected: 3) {
                Benchmark.consume(view.maskBorder(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.maskBorderMode(_:)", expected: 4) {
                Benchmark.consume(view.maskBorderMode(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.maskBorderOutset(_:)", expected: 4) {
                Benchmark.consume(view.maskBorderOutset(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.maskBorderRepeat(_:)", expected: 4) {
                Benchmark.consume(view.maskBorderRepeat(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.maskBorderSlice(_:)", expected: 4) {
                Benchmark.consume(view.maskBorderSlice(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.maskBorderSource(_:)", expected: 4) {
                Benchmark.consume(view.maskBorderSource(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.maskBorderWidth(_:)", expected: 4) {
                Benchmark.consume(view.maskBorderWidth(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.maskClip(_:)", expected: 3) {
                Benchmark.consume(view.maskClip(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.maskComposite(_:)", expected: 3) {
                Benchmark.consume(view.maskComposite(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.maskImage(_:)", expected: 3) {
                Benchmark.consume(view.maskImage(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.maskMode(_:)", expected: 3) {
                Benchmark.consume(view.maskMode(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.maskOrigin(_:)", expected: 3) {
                Benchmark.consume(view.maskOrigin(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.maskPosition(_:)", expected: 3) {
                Benchmark.consume(view.maskPosition(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.maskRepeat(_:)", expected: 3) {
                Benchmark.consume(view.maskRepeat(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.maskSize(_:)", expected: 3) {
                Benchmark.consume(view.maskSize(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.maskType(_:)", expected: 3) {
                Benchmark.consume(view.maskType(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.mathDepth(_:)", expected: 3) {
                Benchmark.consume(view.mathDepth(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.mathShift(_:)", expected: 3) {
                Benchmark.consume(view.mathShift(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.mathStyle(_:)", expected: 3) {
                Benchmark.consume(view.mathStyle(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.maxBlockSize(_:)", expected: 3) {
                Benchmark.consume(view.maxBlockSize(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.maxHeight(_:)", expected: 3) {
                Benchmark.consume(view.maxHeight(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.maxInlineSize(_:)", expected: 4) {
                Benchmark.consume(view.maxInlineSize(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.maxWidth(_:)", expected: 3) {
                Benchmark.consume(view.maxWidth(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.minBlockSize(_:)", expected: 3) {
                Benchmark.consume(view.minBlockSize(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.minHeight(_:)", expected: 3) {
                Benchmark.consume(view.minHeight(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.minInlineSize(_:)", expected: 4) {
                Benchmark.consume(view.minInlineSize(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.minWidth(_:)", expected: 3) {
                Benchmark.consume(view.minWidth(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.mixBlendMode(_:)", expected: 3) {
                Benchmark.consume(view.mixBlendMode(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.mozFloatEdge(_:)", expected: 4) {
                Benchmark.consume(view.mozFloatEdge(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.mozForceBrokenImageIcon(_:)", expected: 4) {
                Benchmark.consume(view.mozForceBrokenImageIcon(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.mozImageRegion(_:)", expected: 4) {
                Benchmark.consume(view.mozImageRegion(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.mozOrient(_:)", expected: 3) {
                Benchmark.consume(view.mozOrient(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.mozUserFocus(_:)", expected: 4) {
                Benchmark.consume(view.mozUserFocus(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.mozUserInput(_:)", expected: 4) {
                Benchmark.consume(view.mozUserInput(.global(.inherit)))
            }
        }

        @Test func `WHATWG.HTML.CSS properties from o`() {
            let view = WHATWG.HTML.Empty().css
            Self.record("WHATWG.HTML.CSS.objectFit(_:)", expected: 3) {
                Benchmark.consume(view.objectFit(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.objectPosition(_:)", expected: 4) {
                Benchmark.consume(view.objectPosition(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.offset(_:)", expected: 1) {
                Benchmark.consume(view.offset(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.offsetAnchor(_:)", expected: 3) {
                Benchmark.consume(view.offsetAnchor(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.offsetDistance(_:)", expected: 4) {
                Benchmark.consume(view.offsetDistance(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.offsetPath(_:)", expected: 3) {
                Benchmark.consume(view.offsetPath(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.offsetPosition(_:)", expected: 4) {
                Benchmark.consume(view.offsetPosition(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.offsetRotate(_:)", expected: 3) {
                Benchmark.consume(view.offsetRotate(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.opacity(_:)", expected: 1) {
                Benchmark.consume(view.opacity(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.order(_:)", expected: 1) {
                Benchmark.consume(view.order(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.orphans(_:)", expected: 1) {
                Benchmark.consume(view.orphans(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.outline(_:)", expected: 1) {
                Benchmark.consume(view.outline(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.outlineColor(_:)", expected: 3) {
                Benchmark.consume(view.outlineColor(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.outlineOffset(_:)", expected: 3) {
                Benchmark.consume(view.outlineOffset(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.outlineStyle(_:)", expected: 3) {
                Benchmark.consume(view.outlineStyle(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.outlineWidth(_:)", expected: 3) {
                Benchmark.consume(view.outlineWidth(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.overflow(_:)", expected: 3) {
                Benchmark.consume(view.overflow(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.overflowAnchor(_:)", expected: 4) {
                Benchmark.consume(view.overflowAnchor(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.overflowBlock(_:)", expected: 3) {
                Benchmark.consume(view.overflowBlock(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.overflowClipMargin(_:)", expected: 4) {
                Benchmark.consume(view.overflowClipMargin(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.overflowInline(_:)", expected: 4) {
                Benchmark.consume(view.overflowInline(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.overflowWrap(_:)", expected: 3) {
                Benchmark.consume(view.overflowWrap(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.overflowX(_:)", expected: 3) {
                Benchmark.consume(view.overflowX(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.overflowY(_:)", expected: 3) {
                Benchmark.consume(view.overflowY(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.overlay(_:)", expected: 1) {
                Benchmark.consume(view.overlay(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.overscrollBehavior(_:)", expected: 4) {
                Benchmark.consume(view.overscrollBehavior(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.overscrollBehaviorBlock(_:)", expected: 4) {
                Benchmark.consume(view.overscrollBehaviorBlock(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.overscrollBehaviorInline(_:)", expected: 4) {
                Benchmark.consume(view.overscrollBehaviorInline(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.overscrollBehaviorX(_:)", expected: 4) {
                Benchmark.consume(view.overscrollBehaviorX(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.overscrollBehaviorY(_:)", expected: 4) {
                Benchmark.consume(view.overscrollBehaviorY(.global(.inherit)))
            }
        }
    }
#endif
