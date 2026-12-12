#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import CSS_HTML_Rendering
    import Testing

    extension Allocations {
        @Test func `WHATWG.HTML.CSS properties from a`() {
            let view = WHATWG.HTML.Empty().css
            Self.record("WHATWG.HTML.CSS.accentColor(_:)", expected: 3) {
                Benchmark.consume(view.accentColor(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.alignContent(_:)", expected: 3) {
                Benchmark.consume(view.alignContent(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.alignItems(_:)", expected: 3) {
                Benchmark.consume(view.alignItems(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.alignSelf(_:)", expected: 3) {
                Benchmark.consume(view.alignSelf(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.alignmentBaseline(_:)", expected: 4) {
                Benchmark.consume(view.alignmentBaseline(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.all(_:)", expected: 1) {
                Benchmark.consume(view.all(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.anchorName(_:)", expected: 3) {
                Benchmark.consume(view.anchorName(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.animation(_:)", expected: 3) {
                Benchmark.consume(view.animation(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.animationComposition(_:)", expected: 4) {
                Benchmark.consume(view.animationComposition(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.animationDelay(_:)", expected: 4) {
                Benchmark.consume(view.animationDelay(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.animationDirection(_:)", expected: 4) {
                Benchmark.consume(view.animationDirection(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.animationDuration(_:)", expected: 4) {
                Benchmark.consume(view.animationDuration(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.animationFillMode(_:)", expected: 4) {
                Benchmark.consume(view.animationFillMode(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.animationIterationCount(_:)", expected: 4) {
                Benchmark.consume(view.animationIterationCount(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.animationName(_:)", expected: 3) {
                Benchmark.consume(view.animationName(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.animationPlayState(_:)", expected: 4) {
                Benchmark.consume(view.animationPlayState(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.animationRange(_:)", expected: 4) {
                Benchmark.consume(view.animationRange(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.animationRangeEnd(_:)", expected: 4) {
                Benchmark.consume(view.animationRangeEnd(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.animationRangeStart(_:)", expected: 4) {
                Benchmark.consume(view.animationRangeStart(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.animationTimeline(_:)", expected: 4) {
                Benchmark.consume(view.animationTimeline(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.animationTimingFunction(_:)", expected: 4) {
                Benchmark.consume(view.animationTimingFunction(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.appearance(_:)", expected: 3) {
                Benchmark.consume(view.appearance(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.aspectRatio(_:)", expected: 3) {
                Benchmark.consume(view.aspectRatio(.global(.inherit)))
            }
        }

        @Test func `WHATWG.HTML.CSS properties from b`() {
            let view = WHATWG.HTML.Empty().css
            Self.record("WHATWG.HTML.CSS.backdropFilter(_:)", expected: 4) {
                Benchmark.consume(view.backdropFilter(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.backfaceVisibility(_:)", expected: 4) {
                Benchmark.consume(view.backfaceVisibility(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.background(_:)", expected: 3) {
                Benchmark.consume(view.background(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.backgroundAttachment(_:)", expected: 4) {
                Benchmark.consume(view.backgroundAttachment(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.backgroundBlendMode(_:)", expected: 4) {
                Benchmark.consume(view.backgroundBlendMode(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.backgroundClip(_:)", expected: 4) {
                Benchmark.consume(view.backgroundClip(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.backgroundColor(_:)", expected: 4) {
                Benchmark.consume(view.backgroundColor(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.backgroundImage(_:)", expected: 4) {
                Benchmark.consume(view.backgroundImage(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.backgroundOrigin(_:)", expected: 4) {
                Benchmark.consume(view.backgroundOrigin(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.backgroundPosition(_:)", expected: 4) {
                Benchmark.consume(view.backgroundPosition(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.backgroundPositionX(_:)", expected: 4) {
                Benchmark.consume(view.backgroundPositionX(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.backgroundPositionY(_:)", expected: 4) {
                Benchmark.consume(view.backgroundPositionY(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.backgroundRepeat(_:)", expected: 4) {
                Benchmark.consume(view.backgroundRepeat(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.backgroundSize(_:)", expected: 4) {
                Benchmark.consume(view.backgroundSize(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.blockSize(_:)", expected: 3) {
                Benchmark.consume(view.blockSize(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.border(_:)", expected: 1) {
                Benchmark.consume(view.border(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderBlock(_:)", expected: 3) {
                Benchmark.consume(view.borderBlock(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderBlockColor(_:)", expected: 4) {
                Benchmark.consume(view.borderBlockColor(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderBlockEnd(_:)", expected: 4) {
                Benchmark.consume(view.borderBlockEnd(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderBlockEndColor(_:)", expected: 4) {
                Benchmark.consume(view.borderBlockEndColor(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderBlockEndStyle(_:)", expected: 4) {
                Benchmark.consume(view.borderBlockEndStyle(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderBlockEndWidth(_:)", expected: 4) {
                Benchmark.consume(view.borderBlockEndWidth(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderBlockStart(_:)", expected: 4) {
                Benchmark.consume(view.borderBlockStart(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderBlockStartColor(_:)", expected: 4) {
                Benchmark.consume(view.borderBlockStartColor(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderBlockStartStyle(_:)", expected: 4) {
                Benchmark.consume(view.borderBlockStartStyle(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderBlockStartWidth(_:)", expected: 4) {
                Benchmark.consume(view.borderBlockStartWidth(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderBlockStyle(_:)", expected: 4) {
                Benchmark.consume(view.borderBlockStyle(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderBlockWidth(_:)", expected: 4) {
                Benchmark.consume(view.borderBlockWidth(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderBottom(_:)", expected: 3) {
                Benchmark.consume(view.borderBottom(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderBottomColor(_:)", expected: 4) {
                Benchmark.consume(view.borderBottomColor(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderBottomLeftRadius(_:)", expected: 4) {
                Benchmark.consume(view.borderBottomLeftRadius(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderBottomRightRadius(_:)", expected: 4) {
                Benchmark.consume(view.borderBottomRightRadius(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderBottomStyle(_:)", expected: 4) {
                Benchmark.consume(view.borderBottomStyle(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderBottomWidth(_:)", expected: 4) {
                Benchmark.consume(view.borderBottomWidth(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderCollapse(_:)", expected: 4) {
                Benchmark.consume(view.borderCollapse(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderColor(_:)", expected: 3) {
                Benchmark.consume(view.borderColor(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderEndEndRadius(_:)", expected: 4) {
                Benchmark.consume(view.borderEndEndRadius(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderEndStartRadius(_:)", expected: 4) {
                Benchmark.consume(view.borderEndStartRadius(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderImage(_:)", expected: 3) {
                Benchmark.consume(view.borderImage(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderImageOutset(_:)", expected: 4) {
                Benchmark.consume(view.borderImageOutset(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderImageRepeat(_:)", expected: 4) {
                Benchmark.consume(view.borderImageRepeat(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderImageSlice(_:)", expected: 4) {
                Benchmark.consume(view.borderImageSlice(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderImageSource(_:)", expected: 4) {
                Benchmark.consume(view.borderImageSource(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderImageWidth(_:)", expected: 4) {
                Benchmark.consume(view.borderImageWidth(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderInline(_:)", expected: 3) {
                Benchmark.consume(view.borderInline(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderInlineColor(_:)", expected: 4) {
                Benchmark.consume(view.borderInlineColor(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderInlineEnd(_:)", expected: 4) {
                Benchmark.consume(view.borderInlineEnd(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderInlineEndColor(_:)", expected: 4) {
                Benchmark.consume(view.borderInlineEndColor(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderInlineEndStyle(_:)", expected: 4) {
                Benchmark.consume(view.borderInlineEndStyle(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderInlineEndWidth(_:)", expected: 4) {
                Benchmark.consume(view.borderInlineEndWidth(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderInlineStart(_:)", expected: 4) {
                Benchmark.consume(view.borderInlineStart(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderInlineStartColor(_:)", expected: 4) {
                Benchmark.consume(view.borderInlineStartColor(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderInlineStartStyle(_:)", expected: 4) {
                Benchmark.consume(view.borderInlineStartStyle(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderInlineStartWidth(_:)", expected: 4) {
                Benchmark.consume(view.borderInlineStartWidth(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderInlineStyle(_:)", expected: 4) {
                Benchmark.consume(view.borderInlineStyle(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderInlineWidth(_:)", expected: 4) {
                Benchmark.consume(view.borderInlineWidth(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderLeft(_:)", expected: 3) {
                Benchmark.consume(view.borderLeft(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderLeftColor(_:)", expected: 4) {
                Benchmark.consume(view.borderLeftColor(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderLeftStyle(_:)", expected: 4) {
                Benchmark.consume(view.borderLeftStyle(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderLeftWidth(_:)", expected: 4) {
                Benchmark.consume(view.borderLeftWidth(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderRadius(_:)", expected: 3) {
                Benchmark.consume(view.borderRadius(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderRight(_:)", expected: 3) {
                Benchmark.consume(view.borderRight(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderRightColor(_:)", expected: 4) {
                Benchmark.consume(view.borderRightColor(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderRightStyle(_:)", expected: 4) {
                Benchmark.consume(view.borderRightStyle(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderRightWidth(_:)", expected: 4) {
                Benchmark.consume(view.borderRightWidth(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderSpacing(_:)", expected: 3) {
                Benchmark.consume(view.borderSpacing(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderStartEndRadius(_:)", expected: 4) {
                Benchmark.consume(view.borderStartEndRadius(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderStartStartRadius(_:)", expected: 4) {
                Benchmark.consume(view.borderStartStartRadius(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderStyle(_:)", expected: 3) {
                Benchmark.consume(view.borderStyle(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderTop(_:)", expected: 3) {
                Benchmark.consume(view.borderTop(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderTopColor(_:)", expected: 4) {
                Benchmark.consume(view.borderTopColor(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderTopLeftRadius(_:)", expected: 4) {
                Benchmark.consume(view.borderTopLeftRadius(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderTopRightRadius(_:)", expected: 4) {
                Benchmark.consume(view.borderTopRightRadius(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderTopStyle(_:)", expected: 4) {
                Benchmark.consume(view.borderTopStyle(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderTopWidth(_:)", expected: 4) {
                Benchmark.consume(view.borderTopWidth(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.borderWidth(_:)", expected: 3) {
                Benchmark.consume(view.borderWidth(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.bottom(_:)", expected: 1) {
                Benchmark.consume(view.bottom(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.boxDecorationBreak(_:)", expected: 4) {
                Benchmark.consume(view.boxDecorationBreak(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.boxShadow(_:)", expected: 3) {
                Benchmark.consume(view.boxShadow(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.boxSizing(_:)", expected: 3) {
                Benchmark.consume(view.boxSizing(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.breakAfter(_:)", expected: 3) {
                Benchmark.consume(view.breakAfter(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.breakBefore(_:)", expected: 3) {
                Benchmark.consume(view.breakBefore(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.breakInside(_:)", expected: 3) {
                Benchmark.consume(view.breakInside(.global(.inherit)))
            }
        }

        @Test func `WHATWG.HTML.CSS properties from c`() {
            let view = WHATWG.HTML.Empty().css
            Self.record("WHATWG.HTML.CSS.captionSide(_:)", expected: 3) {
                Benchmark.consume(view.captionSide(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.caretColor(_:)", expected: 3) {
                Benchmark.consume(view.caretColor(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.clear(_:)", expected: 1) {
                Benchmark.consume(view.clear(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.clip(_:)", expected: 1) {
                Benchmark.consume(view.clip(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.clipPath(_:)", expected: 3) {
                Benchmark.consume(view.clipPath(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.clipRule(_:)", expected: 3) {
                Benchmark.consume(view.clipRule(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.color(_:)", expected: 1) {
                Benchmark.consume(view.color(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.colorInterpolation(_:)", expected: 4) {
                Benchmark.consume(view.colorInterpolation(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.colorInterpolationFilters(_:)", expected: 4) {
                Benchmark.consume(view.colorInterpolationFilters(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.colorScheme(_:)", expected: 3) {
                Benchmark.consume(view.colorScheme(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.columnCount(_:)", expected: 3) {
                Benchmark.consume(view.columnCount(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.columnFill(_:)", expected: 3) {
                Benchmark.consume(view.columnFill(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.columnGap(_:)", expected: 3) {
                Benchmark.consume(view.columnGap(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.columnRule(_:)", expected: 3) {
                Benchmark.consume(view.columnRule(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.columnRuleColor(_:)", expected: 4) {
                Benchmark.consume(view.columnRuleColor(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.columnRuleStyle(_:)", expected: 4) {
                Benchmark.consume(view.columnRuleStyle(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.columnRuleWidth(_:)", expected: 4) {
                Benchmark.consume(view.columnRuleWidth(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.columnSpan(_:)", expected: 3) {
                Benchmark.consume(view.columnSpan(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.columnWidth(_:)", expected: 3) {
                Benchmark.consume(view.columnWidth(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.columns(_:)", expected: 1) {
                Benchmark.consume(view.columns(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.contain(_:)", expected: 1) {
                Benchmark.consume(view.contain(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.containIntrinsicBlockSize(_:)", expected: 4) {
                Benchmark.consume(view.containIntrinsicBlockSize(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.containIntrinsicHeight(_:)", expected: 4) {
                Benchmark.consume(view.containIntrinsicHeight(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.containIntrinsicInlineSize(_:)", expected: 4) {
                Benchmark.consume(view.containIntrinsicInlineSize(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.containIntrinsicSize(_:)", expected: 4) {
                Benchmark.consume(view.containIntrinsicSize(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.containIntrinsicWidth(_:)", expected: 4) {
                Benchmark.consume(view.containIntrinsicWidth(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.containerName(_:)", expected: 3) {
                Benchmark.consume(view.containerName(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.containerType(_:)", expected: 3) {
                Benchmark.consume(view.containerType(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.content(_:)", expected: 1) {
                Benchmark.consume(view.content(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.contentVisibility(_:)", expected: 4) {
                Benchmark.consume(view.contentVisibility(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.counterIncrement(_:)", expected: 4) {
                Benchmark.consume(view.counterIncrement(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.counterReset(_:)", expected: 3) {
                Benchmark.consume(view.counterReset(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.counterSet(_:)", expected: 3) {
                Benchmark.consume(view.counterSet(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.cursor(_:)", expected: 2) {
                Benchmark.consume(view.cursor(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.cx(_:)", expected: 1) {
                Benchmark.consume(view.cx(.global(.inherit)))
            }
            Self.record("WHATWG.HTML.CSS.cy(_:)", expected: 1) {
                Benchmark.consume(view.cy(.global(.inherit)))
            }
        }
    }
#endif
