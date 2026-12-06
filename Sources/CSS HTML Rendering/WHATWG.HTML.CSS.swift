public import HTML_Render
public import W3C_CSS
public import W3C_CSS_Alignment
public import W3C_CSS_Animations
public import W3C_CSS_Backgrounds
public import W3C_CSS_Box_Model
public import W3C_CSS_Cascade
public import W3C_CSS_Color
public import W3C_CSS_Compositing
public import W3C_CSS_Containment
public import W3C_CSS_Display
public import W3C_CSS_Filters
public import W3C_CSS_Flexbox
public import W3C_CSS_Fonts
public import W3C_CSS_Grid
public import W3C_CSS_Images
public import W3C_CSS_Lists
public import W3C_CSS_Logical
public import W3C_CSS_Masking
public import W3C_CSS_Media_Queries
public import W3C_CSS_Multicolumn
public import W3C_CSS_Paged
public import W3C_CSS_Positioning
public import W3C_CSS_Scroll
public import W3C_CSS_Text
public import W3C_CSS_Text_Decoration
public import W3C_CSS_Transforms
public import W3C_CSS_Transitions
public import W3C_CSS_UI
public import W3C_CSS_Values
public import W3C_CSS_Variables
public import W3C_CSS_Visual
public import W3C_CSS_Writing_Modes

extension WHATWG.HTML {
    public struct CSS<Base: WHATWG.HTML.View>: WHATWG.HTML.View {
        public let base: Base

        @inlinable
        public init(base: Base) {
            self.base = base
        }
    }
}

extension WHATWG.HTML.CSS: Sendable where Base: Sendable {}

extension WHATWG.HTML.CSS {

    @inlinable
    package func styled<P: W3C.CSS.Property>(
        _ property: P?
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, P>> {
        WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, P>>(base: base.inline(style: property))
    }

    /// A step that may have no value: with nil, nothing is declared. The per-property methods take
    /// the value itself, so this is the one place where a missing value is written on purpose.
    @inlinable
    @discardableResult
    public func inlineStyle<P: W3C.CSS.Property>(
        _ property: P?
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, P>> {
        styled(property)
    }

    @inlinable
    @discardableResult
    @CSS.Builder
    public func inlineStyle(
        _ property: String,
        _ value: String?
    ) -> WHATWG.HTML.CSS<some WHATWG.HTML.View> {
        if let value {
            WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, StringProperty>>(
                base: base.inline(style: StringProperty(property, value))
            )
        } else {
            base
        }

    }
}

extension WHATWG.HTML.CSS {

    @inlinable
    public var body: Base {
        base
    }
}

extension WHATWG.HTML.CSS {
    /// The `all` shorthand: every property back to a CSS-wide keyword.
    @discardableResult
    public func all(
        _ all: W3C.CSS.All
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.All>> {
        styled(all)
    }
}

extension WHATWG.HTML.CSS {
    /// Marks the declaration written last as `!important`.
    public func important<Content, P: W3C.CSS.Property>() -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Content, W3C.CSS.Important<P>>>
    where Base == WHATWG.HTML.Styled<Content, P> {
        WHATWG.HTML.CSS<Content>(base: base.content.value).styled(base.property?.important)
    }
}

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

extension WHATWG.HTML.CSS {
    /// A property under WebKit's vendor prefix, with the value of the property it prefixes:
    /// `.webkit(BackdropFilter.blur(.px(8)))` declares `-webkit-backdrop-filter:blur(8px)`.
    @discardableResult
    public func webkit<Prefixed: W3C.CSS.Property>(
        _ value: Prefixed
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Webkit<Prefixed>>> {
        styled(W3C.CSS.Webkit(value))
    }

    /// How WebKit smooths the edges of text.
    @discardableResult
    public func webkitFontSmoothing(
        _ value: W3C.CSS.WebkitFontSmoothing
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.WebkitFontSmoothing>> {
        styled(value)
    }
}

extension WHATWG.HTML.CSS {

    @inlinable
    public func media<Result: WHATWG.HTML.View>(
        _ media: W3C.CSS.Media?,
        @WHATWG.HTML.Builder _ content: (WHATWG.HTML.CSS<Base>) -> Result
    ) -> WHATWG.HTML.CSS<Result> {
        let atRule = media.map { WHATWG.HTML.AtRule.Media($0) }
        let newContext = WHATWG.HTML.Style.Rule.Context.current.merging(with: .init(atRule: atRule))
        return WHATWG.HTML.CSS<Result>(
            base: WHATWG.HTML.Style.Rule.Context.$current.withValue(newContext) { content(self) }
        )
    }

    @inlinable
    public func dark<Result: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: (WHATWG.HTML.CSS<Base>) -> Result
    ) -> WHATWG.HTML.CSS<Result> {
        media(.prefersColorScheme(.dark), content)
    }

    @inlinable
    public func light<Result: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: (WHATWG.HTML.CSS<Base>) -> Result
    ) -> WHATWG.HTML.CSS<Result> {
        media(.prefersColorScheme(.light), content)
    }

    @inlinable
    public func print<Result: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: (WHATWG.HTML.CSS<Base>) -> Result
    ) -> WHATWG.HTML.CSS<Result> {
        media(.print, content)
    }

    @inlinable
    public func screen<Result: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: (WHATWG.HTML.CSS<Base>) -> Result
    ) -> WHATWG.HTML.CSS<Result> {
        media(.screen, content)
    }

    @inlinable
    public func desktop<Result: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: (WHATWG.HTML.CSS<Base>) -> Result
    ) -> WHATWG.HTML.CSS<Result> {
        media(.desktop, content)
    }

    @inlinable
    public func mobile<Result: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: (WHATWG.HTML.CSS<Base>) -> Result
    ) -> WHATWG.HTML.CSS<Result> {
        media(.mobile, content)
    }
}

extension WHATWG.HTML.CSS {

    @inlinable
    public func pseudo<Result: WHATWG.HTML.View>(
        _ pseudo: WHATWG.HTML.Pseudo?,
        @WHATWG.HTML.Builder _ content: (WHATWG.HTML.CSS<Base>) -> Result
    ) -> WHATWG.HTML.CSS<Result> {
        let newContext = WHATWG.HTML.Style.Rule.Context.current.merging(with: .init(pseudo: pseudo))
        return WHATWG.HTML.CSS<Result>(
            base: WHATWG.HTML.Style.Rule.Context.$current.withValue(newContext) { content(self) }
        )
    }

    @inlinable
    public func hover<Result: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: (WHATWG.HTML.CSS<Base>) -> Result
    ) -> WHATWG.HTML.CSS<Result> {
        pseudo(.hover, content)
    }

    @inlinable
    public func focus<Result: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: (WHATWG.HTML.CSS<Base>) -> Result
    ) -> WHATWG.HTML.CSS<Result> {
        pseudo(.focus, content)
    }

    @inlinable
    public func active<Result: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: (WHATWG.HTML.CSS<Base>) -> Result
    ) -> WHATWG.HTML.CSS<Result> {
        pseudo(.active, content)
    }

    @inlinable
    public func disabled<Result: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: (WHATWG.HTML.CSS<Base>) -> Result
    ) -> WHATWG.HTML.CSS<Result> {
        pseudo(.disabled, content)
    }

    @inlinable
    public func visited<Result: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: (WHATWG.HTML.CSS<Base>) -> Result
    ) -> WHATWG.HTML.CSS<Result> {
        pseudo(.visited, content)
    }

    @inlinable
    public func firstChild<Result: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: (WHATWG.HTML.CSS<Base>) -> Result
    ) -> WHATWG.HTML.CSS<Result> {
        pseudo(.firstChild, content)
    }

    @inlinable
    public func lastChild<Result: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: (WHATWG.HTML.CSS<Base>) -> Result
    ) -> WHATWG.HTML.CSS<Result> {
        pseudo(.lastChild, content)
    }

    @inlinable
    public func checked<Result: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: (WHATWG.HTML.CSS<Base>) -> Result
    ) -> WHATWG.HTML.CSS<Result> {
        pseudo(.checked, content)
    }

    @inlinable
    public func placeholderShown<Result: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: (WHATWG.HTML.CSS<Base>) -> Result
    ) -> WHATWG.HTML.CSS<Result> {
        pseudo(.placeholderShown, content)
    }

    @inlinable
    public func before<Result: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: (WHATWG.HTML.CSS<Base>) -> Result
    ) -> WHATWG.HTML.CSS<Result> {
        pseudo(.before, content)
    }

    @inlinable
    public func after<Result: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: (WHATWG.HTML.CSS<Base>) -> Result
    ) -> WHATWG.HTML.CSS<Result> {
        pseudo(.after, content)
    }
}

extension WHATWG.HTML.CSS {

    @inlinable
    public func selector<Result: WHATWG.HTML.View>(
        _ selector: WHATWG.HTML.Selector?,
        @WHATWG.HTML.Builder _ content: (WHATWG.HTML.CSS<Base>) -> Result
    ) -> WHATWG.HTML.CSS<Result> {
        let newContext = WHATWG.HTML.Style.Rule.Context.current.merging(with: .init(selector: selector))
        return WHATWG.HTML.CSS<Result>(
            base: WHATWG.HTML.Style.Rule.Context.$current.withValue(newContext) { content(self) }
        )
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    @inlinable
    public func dark<Content: WHATWG.HTML.View, P: W3C.CSS.Property>(
        _ property: P
    ) -> WHATWG.HTML.CSS<some WHATWG.HTML.View> where Base == WHATWG.HTML.Styled<Content, P> {

        self.dark { _ in self.base.inline(style: property) }
    }

    @discardableResult
    @inlinable
    public func light<Content: WHATWG.HTML.View, P: W3C.CSS.Property>(
        _ property: P
    ) -> WHATWG.HTML.CSS<some WHATWG.HTML.View> where Base == WHATWG.HTML.Styled<Content, P> {
        self.light { _ in self.base.inline(style: property) }
    }

    @discardableResult
    @inlinable
    public func hover<Content: WHATWG.HTML.View, P: W3C.CSS.Property>(
        _ property: P
    ) -> WHATWG.HTML.CSS<some WHATWG.HTML.View> where Base == WHATWG.HTML.Styled<Content, P> {
        self.hover { _ in self.base.inline(style: property) }
    }

    @discardableResult
    @inlinable
    public func focus<Content: WHATWG.HTML.View, P: W3C.CSS.Property>(
        _ property: P
    ) -> WHATWG.HTML.CSS<some WHATWG.HTML.View> where Base == WHATWG.HTML.Styled<Content, P> {
        self.focus { _ in self.base.inline(style: property) }
    }

    @discardableResult
    @inlinable
    public func active<Content: WHATWG.HTML.View, P: W3C.CSS.Property>(
        _ property: P
    ) -> WHATWG.HTML.CSS<some WHATWG.HTML.View> where Base == WHATWG.HTML.Styled<Content, P> {
        self.active { _ in self.base.inline(style: property) }
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func accentColor(
        _ accentColor: W3C.CSS.AccentColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.AccentColor>> {
        styled(accentColor)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func alignContent(
        _ alignContent: W3C.CSS.AlignContent
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.AlignContent>> {
        styled(alignContent)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func alignItems(
        _ alignItems: W3C.CSS.AlignItems
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.AlignItems>> {
        styled(alignItems)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func alignSelf(
        _ alignSelf: W3C.CSS.AlignSelf
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.AlignSelf>> {
        styled(alignSelf)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func alignmentBaseline(
        _ alignmentBaseline: W3C.CSS.AlignmentBaseline
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.AlignmentBaseline>> {
        styled(alignmentBaseline)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func anchorName(
        _ anchorName: W3C.CSS.AnchorName
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.AnchorName>> {
        styled(anchorName)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func animation(
        _ animation: W3C.CSS.Animation
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Animation>> {
        styled(animation)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func animationComposition(
        _ animationComposition: W3C.CSS.AnimationComposition
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.AnimationComposition>> {
        styled(animationComposition)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func animationDelay(
        _ animationDelay: W3C.CSS.AnimationDelay
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.AnimationDelay>> {
        styled(animationDelay)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func animationDirection(
        _ animationDirection: W3C.CSS.AnimationDirection
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.AnimationDirection>> {
        styled(animationDirection)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func animationDuration(
        _ animationDuration: W3C.CSS.AnimationDuration
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.AnimationDuration>> {
        styled(animationDuration)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func animationFillMode(
        _ animationFillMode: W3C.CSS.AnimationFillMode
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.AnimationFillMode>> {
        styled(animationFillMode)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func animationIterationCount(
        _ animationIterationCount: W3C.CSS.AnimationIterationCount
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.AnimationIterationCount>> {
        styled(animationIterationCount)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func animationName(
        _ animationName: W3C.CSS.AnimationName
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.AnimationName>> {
        styled(animationName)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func animationPlayState(
        _ animationPlayState: W3C.CSS.AnimationPlayState
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.AnimationPlayState>> {
        styled(animationPlayState)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func animationRange(
        _ animationRange: W3C.CSS.AnimationRange
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.AnimationRange>> {
        styled(animationRange)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func animationRangeEnd(
        _ animationRangeEnd: W3C.CSS.AnimationRangeEnd
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.AnimationRangeEnd>> {
        styled(animationRangeEnd)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func animationRangeStart(
        _ animationRangeStart: W3C.CSS.AnimationRangeStart
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.AnimationRangeStart>> {
        styled(animationRangeStart)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func animationTimeline(
        _ animationTimeline: W3C.CSS.AnimationTimeline
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.AnimationTimeline>> {
        styled(animationTimeline)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func animationTimingFunction(
        _ animationTimingFunction: W3C.CSS.AnimationTimingFunction
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.AnimationTimingFunction>> {
        styled(animationTimingFunction)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func appearance(
        _ appearance: W3C.CSS.Appearance
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Appearance>> {
        styled(appearance)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func aspectRatio(
        _ aspectRatio: W3C.CSS.AspectRatio
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.AspectRatio>> {
        styled(aspectRatio)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func backdropFilter(
        _ backdropFilter: W3C.CSS.BackdropFilter
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BackdropFilter>> {
        styled(backdropFilter)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func backfaceVisibility(
        _ backfaceVisibility: W3C.CSS.BackfaceVisibility
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BackfaceVisibility>> {
        styled(backfaceVisibility)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func background(
        _ background: W3C.CSS.Background
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Background>> {
        styled(background)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func backgroundAttachment(
        _ backgroundAttachment: W3C.CSS.BackgroundAttachment
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BackgroundAttachment>> {
        styled(backgroundAttachment)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func backgroundBlendMode(
        _ backgroundBlendMode: W3C.CSS.BackgroundBlendMode
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BackgroundBlendMode>> {
        styled(backgroundBlendMode)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func backgroundClip(
        _ backgroundClip: W3C.CSS.BackgroundClip
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BackgroundClip>> {
        styled(backgroundClip)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func backgroundColor(
        _ backgroundColor: W3C.CSS.BackgroundColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BackgroundColor>> {
        styled(backgroundColor)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func backgroundImage(
        _ backgroundImage: W3C.CSS.BackgroundImage
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BackgroundImage>> {
        styled(backgroundImage)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func backgroundOrigin(
        _ backgroundOrigin: W3C.CSS.BackgroundOrigin
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BackgroundOrigin>> {
        styled(backgroundOrigin)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func backgroundPosition(
        _ backgroundPosition: W3C.CSS.BackgroundPosition
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BackgroundPosition>> {
        styled(backgroundPosition)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func backgroundPositionX(
        _ backgroundPositionX: W3C.CSS.BackgroundPositionX
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BackgroundPositionX>> {
        styled(backgroundPositionX)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func backgroundPositionY(
        _ backgroundPositionY: W3C.CSS.BackgroundPositionY
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BackgroundPositionY>> {
        styled(backgroundPositionY)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func backgroundRepeat(
        _ backgroundRepeat: W3C.CSS.BackgroundRepeat
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BackgroundRepeat>> {
        styled(backgroundRepeat)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func backgroundSize(
        _ backgroundSize: W3C.CSS.BackgroundSize
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BackgroundSize>> {
        styled(backgroundSize)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func blockSize(
        _ blockSize: W3C.CSS.BlockSize
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BlockSize>> {
        styled(blockSize)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func border(
        _ border: W3C.CSS.Border
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Border>> {
        styled(border)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderBlock(
        _ borderBlock: W3C.CSS.BorderBlock
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderBlock>> {
        styled(borderBlock)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderBlockColor(
        _ borderBlockColor: W3C.CSS.BorderBlockColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderBlockColor>> {
        styled(borderBlockColor)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderBlockEnd(
        _ borderBlockEnd: W3C.CSS.BorderBlockEnd
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderBlockEnd>> {
        styled(borderBlockEnd)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderBlockEndColor(
        _ borderBlockEndColor: W3C.CSS.BorderBlockEndColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderBlockEndColor>> {
        styled(borderBlockEndColor)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderBlockEndStyle(
        _ borderBlockEndStyle: W3C.CSS.BorderBlockEndStyle
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderBlockEndStyle>> {
        styled(borderBlockEndStyle)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderBlockEndWidth(
        _ borderBlockEndWidth: W3C.CSS.BorderBlockEndWidth
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderBlockEndWidth>> {
        styled(borderBlockEndWidth)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderBlockStart(
        _ borderBlockStart: W3C.CSS.BorderBlockStart
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderBlockStart>> {
        styled(borderBlockStart)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderBlockStartColor(
        _ borderBlockStartColor: W3C.CSS.BorderBlockStartColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderBlockStartColor>> {
        styled(borderBlockStartColor)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderBlockStartStyle(
        _ borderBlockStartStyle: W3C.CSS.BorderBlockStartStyle
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderBlockStartStyle>> {
        styled(borderBlockStartStyle)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderBlockStartWidth(
        _ borderBlockStartWidth: W3C.CSS.BorderBlockStartWidth
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderBlockStartWidth>> {
        styled(borderBlockStartWidth)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderBlockStyle(
        _ borderBlockStyle: W3C.CSS.BorderBlockStyle
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderBlockStyle>> {
        styled(borderBlockStyle)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderBlockWidth(
        _ borderBlockWidth: W3C.CSS.BorderBlockWidth
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderBlockWidth>> {
        styled(borderBlockWidth)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderBottom(
        _ borderBottom: W3C.CSS.BorderBottom
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderBottom>> {
        styled(borderBottom)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderBottomColor(
        _ borderBottomColor: W3C.CSS.BorderBottomColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderBottomColor>> {
        styled(borderBottomColor)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderBottomLeftRadius(
        _ borderBottomLeftRadius: W3C.CSS.BorderBottomLeftRadius
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderBottomLeftRadius>> {
        styled(borderBottomLeftRadius)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderBottomRightRadius(
        _ borderBottomRightRadius: W3C.CSS.BorderBottomRightRadius
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderBottomRightRadius>> {
        styled(borderBottomRightRadius)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderBottomStyle(
        _ borderBottomStyle: W3C.CSS.BorderBottomStyle
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderBottomStyle>> {
        styled(borderBottomStyle)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderBottomWidth(
        _ borderBottomWidth: W3C.CSS.BorderBottomWidth
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderBottomWidth>> {
        styled(borderBottomWidth)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderCollapse(
        _ borderCollapse: W3C.CSS.BorderCollapse
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderCollapse>> {
        styled(borderCollapse)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderColor(
        _ borderColor: W3C.CSS.BorderColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderColor>> {
        styled(borderColor)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderEndEndRadius(
        _ borderEndEndRadius: W3C.CSS.BorderEndEndRadius
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderEndEndRadius>> {
        styled(borderEndEndRadius)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderEndStartRadius(
        _ borderEndStartRadius: W3C.CSS.BorderEndStartRadius
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderEndStartRadius>> {
        styled(borderEndStartRadius)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderImage(
        _ borderImage: W3C.CSS.BorderImage
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderImage>> {
        styled(borderImage)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderImageOutset(
        _ borderImageOutset: W3C.CSS.BorderImageOutset
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderImageOutset>> {
        styled(borderImageOutset)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderImageRepeat(
        _ borderImageRepeat: W3C.CSS.BorderImageRepeat
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderImageRepeat>> {
        styled(borderImageRepeat)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderImageSlice(
        _ borderImageSlice: W3C.CSS.BorderImageSlice
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderImageSlice>> {
        styled(borderImageSlice)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderImageSource(
        _ borderImageSource: W3C.CSS.BorderImageSource
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderImageSource>> {
        styled(borderImageSource)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderImageWidth(
        _ borderImageWidth: W3C.CSS.BorderImageWidth
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderImageWidth>> {
        styled(borderImageWidth)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderInline(
        _ borderInline: W3C.CSS.BorderInline
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderInline>> {
        styled(borderInline)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderInlineColor(
        _ borderInlineColor: W3C.CSS.BorderInlineColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderInlineColor>> {
        styled(borderInlineColor)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderInlineEnd(
        _ borderInlineEnd: W3C.CSS.BorderInlineEnd
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderInlineEnd>> {
        styled(borderInlineEnd)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderInlineEndColor(
        _ borderInlineEndColor: W3C.CSS.BorderInlineEndColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderInlineEndColor>> {
        styled(borderInlineEndColor)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderInlineEndStyle(
        _ borderInlineEndStyle: W3C.CSS.BorderInlineEndStyle
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderInlineEndStyle>> {
        styled(borderInlineEndStyle)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderInlineEndWidth(
        _ borderInlineEndWidth: W3C.CSS.BorderInlineEndWidth
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderInlineEndWidth>> {
        styled(borderInlineEndWidth)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderInlineStart(
        _ borderInlineStart: W3C.CSS.BorderInlineStart
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderInlineStart>> {
        styled(borderInlineStart)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderInlineStartColor(
        _ borderInlineStartColor: W3C.CSS.BorderInlineStartColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderInlineStartColor>> {
        styled(borderInlineStartColor)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderInlineStartStyle(
        _ borderInlineStartStyle: W3C.CSS.BorderInlineStartStyle
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderInlineStartStyle>> {
        styled(borderInlineStartStyle)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderInlineStartWidth(
        _ borderInlineStartWidth: W3C.CSS.BorderInlineStartWidth
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderInlineStartWidth>> {
        styled(borderInlineStartWidth)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderInlineStyle(
        _ borderInlineStyle: W3C.CSS.BorderInlineStyle
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderInlineStyle>> {
        styled(borderInlineStyle)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderInlineWidth(
        _ borderInlineWidth: W3C.CSS.BorderInlineWidth
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderInlineWidth>> {
        styled(borderInlineWidth)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderLeft(
        _ borderLeft: W3C.CSS.BorderLeft
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderLeft>> {
        styled(borderLeft)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderLeftColor(
        _ borderLeftColor: W3C.CSS.BorderLeftColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderLeftColor>> {
        styled(borderLeftColor)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderLeftStyle(
        _ borderLeftStyle: W3C.CSS.BorderLeftStyle
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderLeftStyle>> {
        styled(borderLeftStyle)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderLeftWidth(
        _ borderLeftWidth: W3C.CSS.BorderLeftWidth
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderLeftWidth>> {
        styled(borderLeftWidth)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderRadius(
        _ borderRadius: W3C.CSS.BorderRadius
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderRadius>> {
        styled(borderRadius)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderRight(
        _ borderRight: W3C.CSS.BorderRight
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderRight>> {
        styled(borderRight)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderRightColor(
        _ borderRightColor: W3C.CSS.BorderRightColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderRightColor>> {
        styled(borderRightColor)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderRightStyle(
        _ borderRightStyle: W3C.CSS.BorderRightStyle
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderRightStyle>> {
        styled(borderRightStyle)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderRightWidth(
        _ borderRightWidth: W3C.CSS.BorderRightWidth
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderRightWidth>> {
        styled(borderRightWidth)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderSpacing(
        _ borderSpacing: W3C.CSS.BorderSpacing
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderSpacing>> {
        styled(borderSpacing)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderStartEndRadius(
        _ borderStartEndRadius: W3C.CSS.BorderStartEndRadius
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderStartEndRadius>> {
        styled(borderStartEndRadius)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderStartStartRadius(
        _ borderStartStartRadius: W3C.CSS.BorderStartStartRadius
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderStartStartRadius>> {
        styled(borderStartStartRadius)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderStyle(
        _ borderStyle: W3C.CSS.BorderStyle
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderStyle>> {
        styled(borderStyle)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderTop(
        _ borderTop: W3C.CSS.BorderTop
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderTop>> {
        styled(borderTop)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderTopColor(
        _ borderTopColor: W3C.CSS.BorderTopColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderTopColor>> {
        styled(borderTopColor)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderTopLeftRadius(
        _ borderTopLeftRadius: W3C.CSS.BorderTopLeftRadius
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderTopLeftRadius>> {
        styled(borderTopLeftRadius)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderTopRightRadius(
        _ borderTopRightRadius: W3C.CSS.BorderTopRightRadius
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderTopRightRadius>> {
        styled(borderTopRightRadius)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderTopStyle(
        _ borderTopStyle: W3C.CSS.BorderTopStyle
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderTopStyle>> {
        styled(borderTopStyle)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderTopWidth(
        _ borderTopWidth: W3C.CSS.BorderTopWidth
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderTopWidth>> {
        styled(borderTopWidth)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func borderWidth(
        _ borderWidth: W3C.CSS.BorderWidth
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderWidth>> {
        styled(borderWidth)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func bottom(
        _ bottom: W3C.CSS.Bottom
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Bottom>> {
        styled(bottom)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func boxDecorationBreak(
        _ boxDecorationBreak: W3C.CSS.BoxDecorationBreak
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BoxDecorationBreak>> {
        styled(boxDecorationBreak)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func boxShadow(
        _ boxShadow: W3C.CSS.BoxShadow
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BoxShadow>> {
        styled(boxShadow)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func boxSizing(
        _ boxSizing: W3C.CSS.BoxSizing
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BoxSizing>> {
        styled(boxSizing)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func breakAfter(
        _ breakAfter: W3C.CSS.BreakAfter
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BreakAfter>> {
        styled(breakAfter)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func breakBefore(
        _ breakBefore: W3C.CSS.BreakBefore
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BreakBefore>> {
        styled(breakBefore)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func breakInside(
        _ breakInside: W3C.CSS.BreakInside
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BreakInside>> {
        styled(breakInside)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func captionSide(
        _ captionSide: W3C.CSS.CaptionSide
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.CaptionSide>> {
        styled(captionSide)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func caretColor(
        _ caretColor: W3C.CSS.CaretColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.CaretColor>> {
        styled(caretColor)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func clear(
        _ clear: W3C.CSS.Clear
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Clear>> {
        styled(clear)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func clip(
        _ clip: W3C.CSS.Clip
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Clip>> {
        styled(clip)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func clipPath(
        _ clipPath: W3C.CSS.ClipPath
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ClipPath>> {
        styled(clipPath)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func clipRule(
        _ clipRule: W3C.CSS.ClipRule
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ClipRule>> {
        styled(clipRule)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func color(
        _ color: W3C.CSS.Color.Property
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Color.Property>> {
        styled(color)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func colorInterpolation(
        _ colorInterpolation: W3C.CSS.ColorInterpolation
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ColorInterpolation>> {
        styled(colorInterpolation)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func colorInterpolationFilters(
        _ colorInterpolationFilters: W3C.CSS.ColorInterpolationFilters
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ColorInterpolationFilters>> {
        styled(colorInterpolationFilters)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func colorScheme(
        _ colorScheme: W3C.CSS.ColorScheme
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ColorScheme>> {
        styled(colorScheme)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func columnCount(
        _ columnCount: W3C.CSS.ColumnCount
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ColumnCount>> {
        styled(columnCount)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func columnFill(
        _ columnFill: W3C.CSS.ColumnFill
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ColumnFill>> {
        styled(columnFill)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func columnGap(
        _ columnGap: W3C.CSS.ColumnGap
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ColumnGap>> {
        styled(columnGap)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func columnRule(
        _ columnRule: W3C.CSS.ColumnRule
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ColumnRule>> {
        styled(columnRule)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func columnRuleColor(
        _ columnRuleColor: W3C.CSS.ColumnRuleColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ColumnRuleColor>> {
        styled(columnRuleColor)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func columnRuleStyle(
        _ columnRuleStyle: W3C.CSS.ColumnRuleStyle
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ColumnRuleStyle>> {
        styled(columnRuleStyle)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func columnRuleWidth(
        _ columnRuleWidth: W3C.CSS.ColumnRuleWidth
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ColumnRuleWidth>> {
        styled(columnRuleWidth)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func columnSpan(
        _ columnSpan: W3C.CSS.ColumnSpan
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ColumnSpan>> {
        styled(columnSpan)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func columnWidth(
        _ columnWidth: W3C.CSS.ColumnWidth
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ColumnWidth>> {
        styled(columnWidth)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func columns(
        _ columns: W3C.CSS.Columns
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Columns>> {
        styled(columns)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func contain(
        _ contain: W3C.CSS.Contain
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Contain>> {
        styled(contain)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func containIntrinsicBlockSize(
        _ containIntrinsicBlockSize: W3C.CSS.ContainIntrinsicBlockSize
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ContainIntrinsicBlockSize>> {
        styled(containIntrinsicBlockSize)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func containIntrinsicHeight(
        _ containIntrinsicHeight: W3C.CSS.ContainIntrinsicHeight
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ContainIntrinsicHeight>> {
        styled(containIntrinsicHeight)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func containIntrinsicInlineSize(
        _ containIntrinsicInlineSize: W3C.CSS.ContainIntrinsicInlineSize
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ContainIntrinsicInlineSize>> {
        styled(containIntrinsicInlineSize)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func containIntrinsicSize(
        _ containIntrinsicSize: W3C.CSS.ContainIntrinsicSize
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ContainIntrinsicSize>> {
        styled(containIntrinsicSize)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func containIntrinsicWidth(
        _ containIntrinsicWidth: W3C.CSS.ContainIntrinsicWidth
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ContainIntrinsicWidth>> {
        styled(containIntrinsicWidth)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func containerName(
        _ containerName: W3C.CSS.ContainerName
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ContainerName>> {
        styled(containerName)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func containerType(
        _ containerType: W3C.CSS.ContainerType
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ContainerType>> {
        styled(containerType)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func content(
        _ content: W3C.CSS.Content
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Content>> {
        styled(content)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func contentVisibility(
        _ contentVisibility: W3C.CSS.ContentVisibility
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ContentVisibility>> {
        styled(contentVisibility)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func counterIncrement(
        _ counterIncrement: W3C.CSS.CounterIncrement
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.CounterIncrement>> {
        styled(counterIncrement)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func counterReset(
        _ counterReset: W3C.CSS.CounterReset
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.CounterReset>> {
        styled(counterReset)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func counterSet(
        _ counterSet: W3C.CSS.CounterSet
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.CounterSet>> {
        styled(counterSet)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func cursor(
        _ cursor: W3C.CSS.Cursor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Cursor>> {
        styled(cursor)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func cx(
        _ cx: W3C.CSS.Cx
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Cx>> {
        styled(cx)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func cy(
        _ cy: W3C.CSS.Cy
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Cy>> {
        styled(cy)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func d(
        _ d: W3C.CSS.D
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.D>> {
        styled(d)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func direction(
        _ direction: W3C.CSS.Direction
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Direction>> {
        styled(direction)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func display(
        _ display: W3C.CSS.Display
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Display>> {
        styled(display)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func dominantBaseline(
        _ dominantBaseline: W3C.CSS.DominantBaseline
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.DominantBaseline>> {
        styled(dominantBaseline)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func emptyCells(
        _ emptyCells: W3C.CSS.EmptyCells
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.EmptyCells>> {
        styled(emptyCells)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func fieldSizing(
        _ fieldSizing: W3C.CSS.FieldSizing
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.FieldSizing>> {
        styled(fieldSizing)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func fill(
        _ fill: W3C.CSS.Fill
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Fill>> {
        styled(fill)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func fillOpacity(
        _ fillOpacity: W3C.CSS.FillOpacity
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.FillOpacity>> {
        styled(fillOpacity)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func fillRule(
        _ fillRule: W3C.CSS.FillRule
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.FillRule>> {
        styled(fillRule)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func filter(
        _ filter: W3C.CSS.Filter
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Filter>> {
        styled(filter)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func flex(
        _ flex: W3C.CSS.Flex.Property
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Flex.Property>> {
        styled(flex)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func flexBasis(
        _ flexBasis: W3C.CSS.FlexBasis
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.FlexBasis>> {
        styled(flexBasis)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func flexDirection(
        _ flexDirection: W3C.CSS.FlexDirection
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.FlexDirection>> {
        styled(flexDirection)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func flexFlow(
        _ flexFlow: W3C.CSS.FlexFlow
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.FlexFlow>> {
        styled(flexFlow)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func flexGrow(
        _ flexGrow: W3C.CSS.FlexGrow = 1
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.FlexGrow>> {
        styled(flexGrow)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func flexShrink(
        _ flexShrink: W3C.CSS.FlexShrink = 1
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.FlexShrink>> {
        styled(flexShrink)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func flexWrap(
        _ flexWrap: W3C.CSS.FlexWrap
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.FlexWrap>> {
        styled(flexWrap)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func float(
        _ float: W3C.CSS.Float
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Float>> {
        styled(float)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func floodColor(
        _ floodColor: W3C.CSS.FloodColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.FloodColor>> {
        styled(floodColor)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func floodOpacity(
        _ floodOpacity: W3C.CSS.FloodOpacity
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.FloodOpacity>> {
        styled(floodOpacity)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func font(
        _ font: W3C.CSS.Font
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Font>> {
        styled(font)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func fontFamily(
        _ fontFamily: W3C.CSS.FontFamily
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.FontFamily>> {
        styled(fontFamily)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func fontFeatureSettings(
        _ fontFeatureSettings: W3C.CSS.FontFeatureSettings
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.FontFeatureSettings>> {
        styled(fontFeatureSettings)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func fontKerning(
        _ fontKerning: W3C.CSS.FontKerning
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.FontKerning>> {
        styled(fontKerning)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func fontLanguageOverride(
        _ fontLanguageOverride: W3C.CSS.FontLanguageOverride
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.FontLanguageOverride>> {
        styled(fontLanguageOverride)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func fontOpticalSizing(
        _ fontOpticalSizing: W3C.CSS.FontOpticalSizing
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.FontOpticalSizing>> {
        styled(fontOpticalSizing)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func fontPalette(
        _ fontPalette: W3C.CSS.FontPalette
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.FontPalette>> {
        styled(fontPalette)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func fontSize(
        _ fontSize: W3C.CSS.FontSize
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.FontSize>> {
        styled(fontSize)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func fontSizeAdjust(
        _ fontSizeAdjust: W3C.CSS.FontSizeAdjust
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.FontSizeAdjust>> {
        styled(fontSizeAdjust)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func fontSmooth(
        _ fontSmooth: W3C.CSS.FontSmooth
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.FontSmooth>> {
        styled(fontSmooth)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func fontStretch(
        _ fontStretch: W3C.CSS.FontStretch
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.FontStretch>> {
        styled(fontStretch)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func fontStyle(
        _ fontStyle: W3C.CSS.FontStyle
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.FontStyle>> {
        styled(fontStyle)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func fontSynthesis(
        _ fontSynthesis: W3C.CSS.FontSynthesis
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.FontSynthesis>> {
        styled(fontSynthesis)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func fontSynthesisPosition(
        _ fontSynthesisPosition: W3C.CSS.FontSynthesisPosition
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.FontSynthesisPosition>> {
        styled(fontSynthesisPosition)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func fontSynthesisSmallCaps(
        _ fontSynthesisSmallCaps: W3C.CSS.FontSynthesisSmallCaps
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.FontSynthesisSmallCaps>> {
        styled(fontSynthesisSmallCaps)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func fontSynthesisStyle(
        _ fontSynthesisStyle: W3C.CSS.FontSynthesisStyle
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.FontSynthesisStyle>> {
        styled(fontSynthesisStyle)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func fontSynthesisWeight(
        _ fontSynthesisWeight: W3C.CSS.FontSynthesisWeight
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.FontSynthesisWeight>> {
        styled(fontSynthesisWeight)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func fontVariant(
        _ fontVariant: W3C.CSS.FontVariant
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.FontVariant>> {
        styled(fontVariant)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func fontVariantAlternates(
        _ fontVariantAlternates: W3C.CSS.FontVariantAlternates
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.FontVariantAlternates>> {
        styled(fontVariantAlternates)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func fontVariantCaps(
        _ fontVariantCaps: W3C.CSS.FontVariantCaps
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.FontVariantCaps>> {
        styled(fontVariantCaps)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func fontVariantEastAsian(
        _ fontVariantEastAsian: W3C.CSS.FontVariantEastAsian
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.FontVariantEastAsian>> {
        styled(fontVariantEastAsian)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func fontVariantEmoji(
        _ fontVariantEmoji: W3C.CSS.FontVariantEmoji
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.FontVariantEmoji>> {
        styled(fontVariantEmoji)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func fontVariantLigatures(
        _ fontVariantLigatures: W3C.CSS.FontVariantLigatures
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.FontVariantLigatures>> {
        styled(fontVariantLigatures)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func fontVariantNumeric(
        _ fontVariantNumeric: W3C.CSS.FontVariantNumeric
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.FontVariantNumeric>> {
        styled(fontVariantNumeric)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func fontVariantPosition(
        _ fontVariantPosition: W3C.CSS.FontVariantPosition
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.FontVariantPosition>> {
        styled(fontVariantPosition)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func fontVariationSettings(
        _ fontVariationSettings: W3C.CSS.FontVariationSettings
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.FontVariationSettings>> {
        styled(fontVariationSettings)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func fontWeight(
        _ fontWeight: W3C.CSS.FontWeight
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.FontWeight>> {
        styled(fontWeight)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func forcedColorAdjust(
        _ forcedColorAdjust: W3C.CSS.ForcedColorAdjust
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ForcedColorAdjust>> {
        styled(forcedColorAdjust)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func gap(
        _ gap: W3C.CSS.Gap
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Gap>> {
        styled(gap)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func grid(
        _ grid: W3C.CSS.Grid
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Grid>> {
        styled(grid)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func gridArea(
        _ gridArea: W3C.CSS.GridArea
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.GridArea>> {
        styled(gridArea)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func gridAutoColumns(
        _ gridAutoColumns: W3C.CSS.GridAutoColumns
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.GridAutoColumns>> {
        styled(gridAutoColumns)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func gridAutoFlow(
        _ gridAutoFlow: W3C.CSS.GridAutoFlow
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.GridAutoFlow>> {
        styled(gridAutoFlow)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func gridAutoRows(
        _ gridAutoRows: W3C.CSS.GridAutoRows
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.GridAutoRows>> {
        styled(gridAutoRows)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func gridColumn(
        _ gridColumn: W3C.CSS.GridColumn
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.GridColumn>> {
        styled(gridColumn)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func gridColumnEnd(
        _ gridColumnEnd: W3C.CSS.GridColumnEnd
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.GridColumnEnd>> {
        styled(gridColumnEnd)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func gridColumnStart(
        _ gridColumnStart: W3C.CSS.GridColumnStart
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.GridColumnStart>> {
        styled(gridColumnStart)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func gridRow(
        _ gridRow: W3C.CSS.GridRow
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.GridRow>> {
        styled(gridRow)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func gridRowEnd(
        _ gridRowEnd: W3C.CSS.GridRowEnd
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.GridRowEnd>> {
        styled(gridRowEnd)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func gridRowStart(
        _ gridRowStart: W3C.CSS.GridRowStart
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.GridRowStart>> {
        styled(gridRowStart)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func gridTemplate(
        _ gridTemplate: W3C.CSS.GridTemplate
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.GridTemplate>> {
        styled(gridTemplate)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func gridTemplateAreas(
        _ gridTemplateAreas: W3C.CSS.GridTemplateAreas
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.GridTemplateAreas>> {
        styled(gridTemplateAreas)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func gridTemplateColumns(
        _ gridTemplateColumns: W3C.CSS.GridTemplateColumns
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.GridTemplateColumns>> {
        styled(gridTemplateColumns)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func gridTemplateRows(
        _ gridTemplateRows: W3C.CSS.GridTemplateRows
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.GridTemplateRows>> {
        styled(gridTemplateRows)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func hangingPunctuation(
        _ hangingPunctuation: W3C.CSS.HangingPunctuation
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.HangingPunctuation>> {
        styled(hangingPunctuation)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func height(
        _ height: W3C.CSS.Height
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Height>> {
        styled(height)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func hyphenateCharacter(
        _ hyphenateCharacter: W3C.CSS.HyphenateCharacter
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.HyphenateCharacter>> {
        styled(hyphenateCharacter)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func hyphenateLimitChars(
        _ hyphenateLimitChars: W3C.CSS.HyphenateLimitChars
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.HyphenateLimitChars>> {
        styled(hyphenateLimitChars)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func hyphens(
        _ hyphens: W3C.CSS.Hyphens
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Hyphens>> {
        styled(hyphens)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func imageOrientation(
        _ imageOrientation: W3C.CSS.ImageOrientation
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ImageOrientation>> {
        styled(imageOrientation)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func imageRendering(
        _ imageRendering: W3C.CSS.ImageRendering
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ImageRendering>> {
        styled(imageRendering)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func imageResolution(
        _ imageResolution: W3C.CSS.ImageResolution
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ImageResolution>> {
        styled(imageResolution)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func imeMode(
        _ imeMode: W3C.CSS.ImeMode
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ImeMode>> {
        styled(imeMode)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func initialLetter(
        _ initialLetter: W3C.CSS.InitialLetter
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.InitialLetter>> {
        styled(initialLetter)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func inlineSize(
        _ inlineSize: W3C.CSS.InlineSize
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.InlineSize>> {
        styled(inlineSize)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func inset(
        _ inset: W3C.CSS.Inset
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Inset>> {
        styled(inset)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func insetBlock(
        _ insetBlock: W3C.CSS.InsetBlock
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.InsetBlock>> {
        styled(insetBlock)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func insetBlockEnd(
        _ insetBlockEnd: W3C.CSS.InsetBlockEnd
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.InsetBlockEnd>> {
        styled(insetBlockEnd)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func insetBlockStart(
        _ insetBlockStart: W3C.CSS.InsetBlockStart
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.InsetBlockStart>> {
        styled(insetBlockStart)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func insetInline(
        _ insetInline: W3C.CSS.InsetInline
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.InsetInline>> {
        styled(insetInline)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func insetInlineEnd(
        _ insetInlineEnd: W3C.CSS.InsetInlineEnd
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.InsetInlineEnd>> {
        styled(insetInlineEnd)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func insetInlineStart(
        _ insetInlineStart: W3C.CSS.InsetInlineStart
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.InsetInlineStart>> {
        styled(insetInlineStart)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func interpolateSize(
        _ interpolateSize: W3C.CSS.InterpolateSize
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.InterpolateSize>> {
        styled(interpolateSize)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func isolation(
        _ isolation: W3C.CSS.Compositing.Isolation
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Compositing.Isolation>> {
        styled(isolation)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func justifyContent(
        _ justifyContent: W3C.CSS.JustifyContent
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.JustifyContent>> {
        styled(justifyContent)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func justifyItems(
        _ justifyItems: W3C.CSS.JustifyItems
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.JustifyItems>> {
        styled(justifyItems)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func justifySelf(
        _ justifySelf: W3C.CSS.JustifySelf
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.JustifySelf>> {
        styled(justifySelf)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func left(
        _ left: W3C.CSS.Left
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Left>> {
        styled(left)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func letterSpacing(
        _ letterSpacing: W3C.CSS.LetterSpacing
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.LetterSpacing>> {
        styled(letterSpacing)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func letterSpacingEastAsian(
        _ letterSpacingEastAsian: W3C.CSS.LetterSpacingEastAsian
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.LetterSpacingEastAsian>> {
        styled(letterSpacingEastAsian)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func lightingColor(
        _ lightingColor: W3C.CSS.LightingColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.LightingColor>> {
        styled(lightingColor)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func lineBreak(
        _ lineBreak: W3C.CSS.LineBreak
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.LineBreak>> {
        styled(lineBreak)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func lineClamp(
        _ lineClamp: W3C.CSS.LineClamp
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.LineClamp>> {
        styled(lineClamp)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func lineHeight(
        _ lineHeight: W3C.CSS.LineHeight
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.LineHeight>> {
        styled(lineHeight)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func lineHeightStep(
        _ lineHeightStep: W3C.CSS.LineHeightStep
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.LineHeightStep>> {
        styled(lineHeightStep)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func listStyle(
        _ listStyle: W3C.CSS.ListStyle
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ListStyle>> {
        styled(listStyle)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func listStyleImage(
        _ listStyleImage: W3C.CSS.ListStyleImage
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ListStyleImage>> {
        styled(listStyleImage)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func listStylePosition(
        _ listStylePosition: W3C.CSS.ListStylePosition
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ListStylePosition>> {
        styled(listStylePosition)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func listStyleType(
        _ listStyleType: W3C.CSS.ListStyleType
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ListStyleType>> {
        styled(listStyleType)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func margin(
        _ margin: W3C.CSS.Margin
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Margin>> {
        styled(margin)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func marginBlock(
        _ marginBlock: W3C.CSS.MarginBlock
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MarginBlock>> {
        styled(marginBlock)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func marginBlockEnd(
        _ marginBlockEnd: W3C.CSS.MarginBlockEnd
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MarginBlockEnd>> {
        styled(marginBlockEnd)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func marginBlockStart(
        _ marginBlockStart: W3C.CSS.MarginBlockStart
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MarginBlockStart>> {
        styled(marginBlockStart)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func marginBottom(
        _ marginBottom: W3C.CSS.MarginBottom
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MarginBottom>> {
        styled(marginBottom)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func marginInline(
        _ marginInline: W3C.CSS.MarginInline
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MarginInline>> {
        styled(marginInline)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func marginInlineEnd(
        _ marginInlineEnd: W3C.CSS.MarginInlineEnd
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MarginInlineEnd>> {
        styled(marginInlineEnd)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func marginInlineStart(
        _ marginInlineStart: W3C.CSS.MarginInlineStart
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MarginInlineStart>> {
        styled(marginInlineStart)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func marginLeft(
        _ marginLeft: W3C.CSS.MarginLeft
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MarginLeft>> {
        styled(marginLeft)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func marginRight(
        _ marginRight: W3C.CSS.MarginRight
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MarginRight>> {
        styled(marginRight)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func marginTop(
        _ marginTop: W3C.CSS.MarginTop
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MarginTop>> {
        styled(marginTop)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func marginTrim(
        _ marginTrim: W3C.CSS.MarginTrim
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MarginTrim>> {
        styled(marginTrim)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func marker(
        _ marker: W3C.CSS.Marker
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Marker>> {
        styled(marker)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func markerEnd(
        _ markerEnd: W3C.CSS.MarkerEnd
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MarkerEnd>> {
        styled(markerEnd)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func markerMid(
        _ markerMid: W3C.CSS.MarkerMid
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MarkerMid>> {
        styled(markerMid)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func markerStart(
        _ markerStart: W3C.CSS.MarkerStart
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MarkerStart>> {
        styled(markerStart)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func mask(
        _ mask: W3C.CSS.Mask
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Mask>> {
        styled(mask)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func maskBorder(
        _ maskBorder: W3C.CSS.MaskBorder
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MaskBorder>> {
        styled(maskBorder)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func maskBorderMode(
        _ maskBorderMode: W3C.CSS.MaskBorderMode
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MaskBorderMode>> {
        styled(maskBorderMode)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func maskBorderOutset(
        _ maskBorderOutset: W3C.CSS.MaskBorderOutset
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MaskBorderOutset>> {
        styled(maskBorderOutset)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func maskBorderRepeat(
        _ maskBorderRepeat: W3C.CSS.MaskBorderRepeat
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MaskBorderRepeat>> {
        styled(maskBorderRepeat)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func maskBorderSlice(
        _ maskBorderSlice: W3C.CSS.MaskBorderSlice
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MaskBorderSlice>> {
        styled(maskBorderSlice)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func maskBorderSource(
        _ maskBorderSource: W3C.CSS.MaskBorderSource
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MaskBorderSource>> {
        styled(maskBorderSource)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func maskBorderWidth(
        _ maskBorderWidth: W3C.CSS.MaskBorderWidth
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MaskBorderWidth>> {
        styled(maskBorderWidth)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func maskClip(
        _ maskClip: W3C.CSS.MaskClip
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MaskClip>> {
        styled(maskClip)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func maskComposite(
        _ maskComposite: W3C.CSS.MaskComposite
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MaskComposite>> {
        styled(maskComposite)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func maskImage(
        _ maskImage: W3C.CSS.MaskImage
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MaskImage>> {
        styled(maskImage)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func maskMode(
        _ maskMode: W3C.CSS.MaskMode
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MaskMode>> {
        styled(maskMode)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func maskOrigin(
        _ maskOrigin: W3C.CSS.MaskOrigin
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MaskOrigin>> {
        styled(maskOrigin)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func maskPosition(
        _ maskPosition: W3C.CSS.MaskPosition
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MaskPosition>> {
        styled(maskPosition)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func maskRepeat(
        _ maskRepeat: W3C.CSS.MaskRepeat
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MaskRepeat>> {
        styled(maskRepeat)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func maskSize(
        _ maskSize: W3C.CSS.MaskSize
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MaskSize>> {
        styled(maskSize)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func maskType(
        _ maskType: W3C.CSS.MaskType
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MaskType>> {
        styled(maskType)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func mathDepth(
        _ mathDepth: W3C.CSS.MathDepth
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MathDepth>> {
        styled(mathDepth)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func mathShift(
        _ mathShift: W3C.CSS.MathShift
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MathShift>> {
        styled(mathShift)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func mathStyle(
        _ mathStyle: W3C.CSS.MathStyle
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MathStyle>> {
        styled(mathStyle)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func maxBlockSize(
        _ maxBlockSize: W3C.CSS.MaxBlockSize
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MaxBlockSize>> {
        styled(maxBlockSize)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func maxHeight(
        _ maxHeight: W3C.CSS.MaxHeight
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MaxHeight>> {
        styled(maxHeight)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func maxInlineSize(
        _ maxInlineSize: W3C.CSS.MaxInlineSize
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MaxInlineSize>> {
        styled(maxInlineSize)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func maxWidth(
        _ maxWidth: W3C.CSS.MaxWidth
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MaxWidth>> {
        styled(maxWidth)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func minBlockSize(
        _ minBlockSize: W3C.CSS.MinBlockSize
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MinBlockSize>> {
        styled(minBlockSize)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func minHeight(
        _ minHeight: W3C.CSS.MinHeight
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MinHeight>> {
        styled(minHeight)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func minInlineSize(
        _ minInlineSize: W3C.CSS.MinInlineSize
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MinInlineSize>> {
        styled(minInlineSize)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func minWidth(
        _ minWidth: W3C.CSS.MinWidth
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MinWidth>> {
        styled(minWidth)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func mixBlendMode(
        _ mixBlendMode: W3C.CSS.Compositing.MixBlendMode
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Compositing.MixBlendMode>> {
        styled(mixBlendMode)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func mozFloatEdge(
        _ mozFloatEdge: W3C.CSS.MozFloatEdge
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MozFloatEdge>> {
        styled(mozFloatEdge)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func mozForceBrokenImageIcon(
        _ mozForceBrokenImageIcon: W3C.CSS.MozForceBrokenImageIcon
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MozForceBrokenImageIcon>> {
        styled(mozForceBrokenImageIcon)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func mozImageRegion(
        _ mozImageRegion: W3C.CSS.MozImageRegion
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MozImageRegion>> {
        styled(mozImageRegion)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func mozOrient(
        _ mozOrient: W3C.CSS.MozOrient
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MozOrient>> {
        styled(mozOrient)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func mozUserFocus(
        _ mozUserFocus: W3C.CSS.MozUserFocus
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MozUserFocus>> {
        styled(mozUserFocus)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func mozUserInput(
        _ mozUserInput: W3C.CSS.MozUserInput
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.MozUserInput>> {
        styled(mozUserInput)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func objectFit(
        _ objectFit: W3C.CSS.ObjectFit
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ObjectFit>> {
        styled(objectFit)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func objectPosition(
        _ objectPosition: W3C.CSS.ObjectPosition
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ObjectPosition>> {
        styled(objectPosition)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func offset(
        _ offset: W3C.CSS.Offset
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Offset>> {
        styled(offset)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func offsetAnchor(
        _ offsetAnchor: W3C.CSS.OffsetAnchor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.OffsetAnchor>> {
        styled(offsetAnchor)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func offsetDistance(
        _ offsetDistance: W3C.CSS.OffsetDistance
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.OffsetDistance>> {
        styled(offsetDistance)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func offsetPath(
        _ offsetPath: W3C.CSS.OffsetPath
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.OffsetPath>> {
        styled(offsetPath)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func offsetPosition(
        _ offsetPosition: W3C.CSS.OffsetPosition
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.OffsetPosition>> {
        styled(offsetPosition)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func offsetRotate(
        _ offsetRotate: W3C.CSS.OffsetRotate
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.OffsetRotate>> {
        styled(offsetRotate)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func opacity(
        _ opacity: W3C.CSS.Opacity
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Opacity>> {
        styled(opacity)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func order(
        _ order: W3C.CSS.Order
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Order>> {
        styled(order)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func orphans(
        _ orphans: W3C.CSS.Orphans
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Orphans>> {
        styled(orphans)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func outline(
        _ outline: W3C.CSS.Outline
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Outline>> {
        styled(outline)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func outlineColor(
        _ outlineColor: W3C.CSS.OutlineColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.OutlineColor>> {
        styled(outlineColor)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func outlineOffset(
        _ outlineOffset: W3C.CSS.OutlineOffset
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.OutlineOffset>> {
        styled(outlineOffset)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func outlineStyle(
        _ outlineStyle: W3C.CSS.OutlineStyle
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.OutlineStyle>> {
        styled(outlineStyle)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func outlineWidth(
        _ outlineWidth: W3C.CSS.OutlineWidth
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.OutlineWidth>> {
        styled(outlineWidth)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func overflow(
        _ overflow: W3C.CSS.Overflow
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Overflow>> {
        styled(overflow)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func overflowAnchor(
        _ overflowAnchor: W3C.CSS.OverflowAnchor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.OverflowAnchor>> {
        styled(overflowAnchor)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func overflowBlock(
        _ overflowBlock: W3C.CSS.OverflowBlock
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.OverflowBlock>> {
        styled(overflowBlock)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func overflowClipMargin(
        _ overflowClipMargin: W3C.CSS.OverflowClipMargin
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.OverflowClipMargin>> {
        styled(overflowClipMargin)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func overflowInline(
        _ overflowInline: W3C.CSS.OverflowInline
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.OverflowInline>> {
        styled(overflowInline)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func overflowWrap(
        _ overflowWrap: W3C.CSS.OverflowWrap
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.OverflowWrap>> {
        styled(overflowWrap)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func overflowX(
        _ overflowX: W3C.CSS.OverflowX
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.OverflowX>> {
        styled(overflowX)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func overflowY(
        _ overflowY: W3C.CSS.OverflowY
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.OverflowY>> {
        styled(overflowY)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func overlay(
        _ overlay: W3C.CSS.Overlay
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Overlay>> {
        styled(overlay)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func overscrollBehavior(
        _ overscrollBehavior: W3C.CSS.OverscrollBehavior
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.OverscrollBehavior>> {
        styled(overscrollBehavior)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func overscrollBehaviorBlock(
        _ overscrollBehaviorBlock: W3C.CSS.OverscrollBehaviorBlock
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.OverscrollBehaviorBlock>> {
        styled(overscrollBehaviorBlock)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func overscrollBehaviorInline(
        _ overscrollBehaviorInline: W3C.CSS.OverscrollBehaviorInline
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.OverscrollBehaviorInline>> {
        styled(overscrollBehaviorInline)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func overscrollBehaviorX(
        _ overscrollBehaviorX: W3C.CSS.OverscrollBehaviorX
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.OverscrollBehaviorX>> {
        styled(overscrollBehaviorX)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func overscrollBehaviorY(
        _ overscrollBehaviorY: W3C.CSS.OverscrollBehaviorY
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.OverscrollBehaviorY>> {
        styled(overscrollBehaviorY)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func padding(
        _ padding: W3C.CSS.Padding
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Padding>> {
        styled(padding)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func paddingBlock(
        _ paddingBlock: W3C.CSS.PaddingBlock
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.PaddingBlock>> {
        styled(paddingBlock)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func paddingBlockEnd(
        _ paddingBlockEnd: W3C.CSS.PaddingBlockEnd
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.PaddingBlockEnd>> {
        styled(paddingBlockEnd)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func paddingBlockStart(
        _ paddingBlockStart: W3C.CSS.PaddingBlockStart
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.PaddingBlockStart>> {
        styled(paddingBlockStart)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func paddingBottom(
        _ paddingBottom: W3C.CSS.PaddingBottom
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.PaddingBottom>> {
        styled(paddingBottom)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func paddingInline(
        _ paddingInline: W3C.CSS.PaddingInline
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.PaddingInline>> {
        styled(paddingInline)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func paddingInlineEnd(
        _ paddingInlineEnd: W3C.CSS.PaddingInlineEnd
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.PaddingInlineEnd>> {
        styled(paddingInlineEnd)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func paddingInlineStart(
        _ paddingInlineStart: W3C.CSS.PaddingInlineStart
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.PaddingInlineStart>> {
        styled(paddingInlineStart)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func paddingLeft(
        _ paddingLeft: W3C.CSS.PaddingLeft
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.PaddingLeft>> {
        styled(paddingLeft)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func paddingRight(
        _ paddingRight: W3C.CSS.PaddingRight
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.PaddingRight>> {
        styled(paddingRight)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func paddingTop(
        _ paddingTop: W3C.CSS.PaddingTop
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.PaddingTop>> {
        styled(paddingTop)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func pageBreakAfter(
        _ pageBreakAfter: W3C.CSS.PageBreakAfter
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.PageBreakAfter>> {
        styled(pageBreakAfter)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func pageBreakBefore(
        _ pageBreakBefore: W3C.CSS.PageBreakBefore
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.PageBreakBefore>> {
        styled(pageBreakBefore)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func pageBreakInside(
        _ pageBreakInside: W3C.CSS.PageBreakInside
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.PageBreakInside>> {
        styled(pageBreakInside)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func paintOrder(
        _ paintOrder: W3C.CSS.PaintOrder
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.PaintOrder>> {
        styled(paintOrder)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func perspective(
        _ perspective: W3C.CSS.Perspective
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Perspective>> {
        styled(perspective)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func perspectiveOrigin(
        _ perspectiveOrigin: W3C.CSS.PerspectiveOrigin
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.PerspectiveOrigin>> {
        styled(perspectiveOrigin)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func placeContent(
        _ placeContent: W3C.CSS.PlaceContent
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.PlaceContent>> {
        styled(placeContent)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func placeItems(
        _ placeItems: W3C.CSS.PlaceItems
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.PlaceItems>> {
        styled(placeItems)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func placeSelf(
        _ placeSelf: W3C.CSS.PlaceSelf
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.PlaceSelf>> {
        styled(placeSelf)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func pointerEvents(
        _ pointerEvents: W3C.CSS.PointerEvents
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.PointerEvents>> {
        styled(pointerEvents)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func position(
        _ position: W3C.CSS.Position.Property
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Position.Property>> {
        styled(position)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func positionAnchor(
        _ positionAnchor: W3C.CSS.PositionAnchor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.PositionAnchor>> {
        styled(positionAnchor)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func positionArea(
        _ positionArea: W3C.CSS.PositionArea
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.PositionArea>> {
        styled(positionArea)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func positionTryFallbacks(
        _ positionTryFallbacks: W3C.CSS.PositionTryFallbacks
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.PositionTryFallbacks>> {
        styled(positionTryFallbacks)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func positionTryOrder(
        _ positionTryOrder: W3C.CSS.PositionTryOrder
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.PositionTryOrder>> {
        styled(positionTryOrder)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func positionVisibility(
        _ positionVisibility: W3C.CSS.PositionVisibility
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.PositionVisibility>> {
        styled(positionVisibility)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func printColorAdjust(
        _ printColorAdjust: W3C.CSS.PrintColorAdjust
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.PrintColorAdjust>> {
        styled(printColorAdjust)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func punctuationWrap(
        _ punctuationWrap: W3C.CSS.PunctuationWrap
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.PunctuationWrap>> {
        styled(punctuationWrap)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func quotes(
        _ quotes: W3C.CSS.Quotes
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Quotes>> {
        styled(quotes)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func r(
        _ r: W3C.CSS.R
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.R>> {
        styled(r)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func resize(
        _ resize: W3C.CSS.Resize
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Resize>> {
        styled(resize)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func right(
        _ right: W3C.CSS.Right
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Right>> {
        styled(right)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func rotate(
        _ rotate: W3C.CSS.Rotate
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Rotate>> {
        styled(rotate)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func rowGap(
        _ rowGap: W3C.CSS.RowGap
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.RowGap>> {
        styled(rowGap)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func rubyAlign(
        _ rubyAlign: W3C.CSS.RubyAlign
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.RubyAlign>> {
        styled(rubyAlign)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func rubyPosition(
        _ rubyPosition: W3C.CSS.RubyPosition
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.RubyPosition>> {
        styled(rubyPosition)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func rx(
        _ rx: W3C.CSS.Rx
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Rx>> {
        styled(rx)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func ry(
        _ ry: W3C.CSS.Ry
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Ry>> {
        styled(ry)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func scale(
        _ scale: W3C.CSS.Scale
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Scale>> {
        styled(scale)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func scrollBehavior(
        _ scrollBehavior: W3C.CSS.ScrollBehavior
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ScrollBehavior>> {
        styled(scrollBehavior)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func scrollMargin(
        _ scrollMargin: W3C.CSS.ScrollMargin
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ScrollMargin>> {
        styled(scrollMargin)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func scrollMarginBlock(
        _ scrollMarginBlock: W3C.CSS.ScrollMarginBlock
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ScrollMarginBlock>> {
        styled(scrollMarginBlock)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func scrollMarginBlockEnd(
        _ scrollMarginBlockEnd: W3C.CSS.ScrollMarginBlockEnd
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ScrollMarginBlockEnd>> {
        styled(scrollMarginBlockEnd)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func scrollMarginBlockStart(
        _ scrollMarginBlockStart: W3C.CSS.ScrollMarginBlockStart
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ScrollMarginBlockStart>> {
        styled(scrollMarginBlockStart)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func scrollMarginBottom(
        _ scrollMarginBottom: W3C.CSS.ScrollMarginBottom
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ScrollMarginBottom>> {
        styled(scrollMarginBottom)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func scrollMarginInline(
        _ scrollMarginInline: W3C.CSS.ScrollMarginInline
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ScrollMarginInline>> {
        styled(scrollMarginInline)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func scrollMarginInlineEnd(
        _ scrollMarginInlineEnd: W3C.CSS.ScrollMarginInlineEnd
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ScrollMarginInlineEnd>> {
        styled(scrollMarginInlineEnd)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func scrollMarginInlineStart(
        _ scrollMarginInlineStart: W3C.CSS.ScrollMarginInlineStart
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ScrollMarginInlineStart>> {
        styled(scrollMarginInlineStart)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func scrollMarginLeft(
        _ scrollMarginLeft: W3C.CSS.ScrollMarginLeft
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ScrollMarginLeft>> {
        styled(scrollMarginLeft)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func scrollMarginRight(
        _ scrollMarginRight: W3C.CSS.ScrollMarginRight
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ScrollMarginRight>> {
        styled(scrollMarginRight)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func scrollMarginTop(
        _ scrollMarginTop: W3C.CSS.ScrollMarginTop
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ScrollMarginTop>> {
        styled(scrollMarginTop)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func scrollPadding(
        _ scrollPadding: W3C.CSS.ScrollPadding
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ScrollPadding>> {
        styled(scrollPadding)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func scrollPaddingBlock(
        _ scrollPaddingBlock: W3C.CSS.ScrollPaddingBlock
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ScrollPaddingBlock>> {
        styled(scrollPaddingBlock)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func scrollPaddingBlockEnd(
        _ scrollPaddingBlockEnd: W3C.CSS.ScrollPaddingBlockEnd
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ScrollPaddingBlockEnd>> {
        styled(scrollPaddingBlockEnd)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func scrollPaddingBlockStart(
        _ scrollPaddingBlockStart: W3C.CSS.ScrollPaddingBlockStart
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ScrollPaddingBlockStart>> {
        styled(scrollPaddingBlockStart)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func scrollPaddingBottom(
        _ scrollPaddingBottom: W3C.CSS.ScrollPaddingBottom
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ScrollPaddingBottom>> {
        styled(scrollPaddingBottom)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func scrollPaddingInline(
        _ scrollPaddingInline: W3C.CSS.ScrollPaddingInline
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ScrollPaddingInline>> {
        styled(scrollPaddingInline)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func scrollPaddingInlineEnd(
        _ scrollPaddingInlineEnd: W3C.CSS.ScrollPaddingInlineEnd
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ScrollPaddingInlineEnd>> {
        styled(scrollPaddingInlineEnd)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func scrollPaddingInlineStart(
        _ scrollPaddingInlineStart: W3C.CSS.ScrollPaddingInlineStart
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ScrollPaddingInlineStart>> {
        styled(scrollPaddingInlineStart)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func scrollPaddingLeft(
        _ scrollPaddingLeft: W3C.CSS.ScrollPaddingLeft
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ScrollPaddingLeft>> {
        styled(scrollPaddingLeft)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func scrollPaddingRight(
        _ scrollPaddingRight: W3C.CSS.ScrollPaddingRight
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ScrollPaddingRight>> {
        styled(scrollPaddingRight)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func scrollPaddingTop(
        _ scrollPaddingTop: W3C.CSS.ScrollPaddingTop
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ScrollPaddingTop>> {
        styled(scrollPaddingTop)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func scrollSnapAlign(
        _ scrollSnapAlign: W3C.CSS.ScrollSnapAlign
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ScrollSnapAlign>> {
        styled(scrollSnapAlign)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func scrollSnapStop(
        _ scrollSnapStop: W3C.CSS.ScrollSnapStop
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ScrollSnapStop>> {
        styled(scrollSnapStop)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func scrollSnapType(
        _ scrollSnapType: W3C.CSS.ScrollSnapType
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ScrollSnapType>> {
        styled(scrollSnapType)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func scrollTimeline(
        _ scrollTimeline: W3C.CSS.ScrollTimeline
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ScrollTimeline>> {
        styled(scrollTimeline)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func scrollTimelineAxis(
        _ scrollTimelineAxis: W3C.CSS.ScrollTimelineAxis
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ScrollTimelineAxis>> {
        styled(scrollTimelineAxis)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func scrollTimelineName(
        _ scrollTimelineName: W3C.CSS.ScrollTimelineName
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ScrollTimelineName>> {
        styled(scrollTimelineName)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func scrollbarColor(
        _ scrollbarColor: W3C.CSS.ScrollbarColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ScrollbarColor>> {
        styled(scrollbarColor)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func scrollbarGutter(
        _ scrollbarGutter: W3C.CSS.ScrollbarGutter
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ScrollbarGutter>> {
        styled(scrollbarGutter)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func scrollbarWidth(
        _ scrollbarWidth: W3C.CSS.ScrollbarWidth
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ScrollbarWidth>> {
        styled(scrollbarWidth)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func shapeImageThreshold(
        _ shapeImageThreshold: W3C.CSS.ShapeImageThreshold
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ShapeImageThreshold>> {
        styled(shapeImageThreshold)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func shapeMargin(
        _ shapeMargin: W3C.CSS.ShapeMargin
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ShapeMargin>> {
        styled(shapeMargin)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func shapeOutside(
        _ shapeOutside: W3C.CSS.ShapeOutside
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ShapeOutside>> {
        styled(shapeOutside)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func shapeRendering(
        _ shapeRendering: W3C.CSS.ShapeRendering
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ShapeRendering>> {
        styled(shapeRendering)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func size(
        _ size: W3C.CSS.Size
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Size>> {
        styled(size)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func speakAs(
        _ speakAs: W3C.CSS.SpeakAs
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.SpeakAs>> {
        styled(speakAs)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func stopColor(
        _ stopColor: W3C.CSS.StopColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.StopColor>> {
        styled(stopColor)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func stopOpacity(
        _ stopOpacity: W3C.CSS.StopOpacity
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.StopOpacity>> {
        styled(stopOpacity)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func stroke(
        _ stroke: W3C.CSS.Stroke
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Stroke>> {
        styled(stroke)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func strokeDasharray(
        _ strokeDasharray: W3C.CSS.StrokeDasharray
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.StrokeDasharray>> {
        styled(strokeDasharray)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func strokeDashoffset(
        _ strokeDashoffset: W3C.CSS.StrokeDashoffset
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.StrokeDashoffset>> {
        styled(strokeDashoffset)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func strokeLinecap(
        _ strokeLinecap: W3C.CSS.StrokeLinecap
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.StrokeLinecap>> {
        styled(strokeLinecap)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func strokeLinejoin(
        _ strokeLinejoin: W3C.CSS.StrokeLinejoin
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.StrokeLinejoin>> {
        styled(strokeLinejoin)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func strokeMiterlimit(
        _ strokeMiterlimit: W3C.CSS.StrokeMiterlimit
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.StrokeMiterlimit>> {
        styled(strokeMiterlimit)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func strokeOpacity(
        _ strokeOpacity: W3C.CSS.StrokeOpacity
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.StrokeOpacity>> {
        styled(strokeOpacity)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func strokeWidth(
        _ strokeWidth: W3C.CSS.StrokeWidth
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.StrokeWidth>> {
        styled(strokeWidth)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func tabSize(
        _ tabSize: W3C.CSS.TabSize
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TabSize>> {
        styled(tabSize)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func tableLayout(
        _ tableLayout: W3C.CSS.TableLayout
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TableLayout>> {
        styled(tableLayout)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func textAlign(
        _ textAlign: W3C.CSS.TextAlign
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TextAlign>> {
        styled(textAlign)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func textAlignLast(
        _ textAlignLast: W3C.CSS.TextAlignLast
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TextAlignLast>> {
        styled(textAlignLast)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func textAnchor(
        _ textAnchor: W3C.CSS.TextAnchor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TextAnchor>> {
        styled(textAnchor)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func textAutospace(
        _ textAutospace: W3C.CSS.TextAutospace
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TextAutospace>> {
        styled(textAutospace)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func textBox(
        _ textBox: W3C.CSS.TextBox
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TextBox>> {
        styled(textBox)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func textBoxEdge(
        _ textBoxEdge: W3C.CSS.TextBoxEdge
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TextBoxEdge>> {
        styled(textBoxEdge)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func textBoxTrim(
        _ textBoxTrim: W3C.CSS.TextBoxTrim
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TextBoxTrim>> {
        styled(textBoxTrim)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func textCombineUpright(
        _ textCombineUpright: W3C.CSS.TextCombineUpright
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TextCombineUpright>> {
        styled(textCombineUpright)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func textDecoration(
        _ textDecoration: W3C.CSS.TextDecoration
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TextDecoration>> {
        styled(textDecoration)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func textDecorationColor(
        _ textDecorationColor: W3C.CSS.TextDecorationColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TextDecorationColor>> {
        styled(textDecorationColor)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func textDecorationLine(
        _ textDecorationLine: W3C.CSS.TextDecorationLine
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TextDecorationLine>> {
        styled(textDecorationLine)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func textDecorationSkip(
        _ textDecorationSkip: W3C.CSS.TextDecorationSkip
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TextDecorationSkip>> {
        styled(textDecorationSkip)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func textDecorationSkipInk(
        _ textDecorationSkipInk: W3C.CSS.TextDecorationSkipInk
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TextDecorationSkipInk>> {
        styled(textDecorationSkipInk)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func textDecorationStyle(
        _ textDecorationStyle: W3C.CSS.TextDecorationStyle
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TextDecorationStyle>> {
        styled(textDecorationStyle)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func textDecorationThickness(
        _ textDecorationThickness: W3C.CSS.TextDecorationThickness
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TextDecorationThickness>> {
        styled(textDecorationThickness)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func textEmphasis(
        _ textEmphasis: W3C.CSS.TextEmphasis
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TextEmphasis>> {
        styled(textEmphasis)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func textEmphasisColor(
        _ textEmphasisColor: W3C.CSS.TextEmphasisColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TextEmphasisColor>> {
        styled(textEmphasisColor)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func textEmphasisPosition(
        _ textEmphasisPosition: W3C.CSS.TextEmphasisPosition
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TextEmphasisPosition>> {
        styled(textEmphasisPosition)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func textEmphasisStyle(
        _ textEmphasisStyle: W3C.CSS.TextEmphasisStyle
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TextEmphasisStyle>> {
        styled(textEmphasisStyle)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func textIndent(
        _ textIndent: W3C.CSS.TextIndent
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TextIndent>> {
        styled(textIndent)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func textJustify(
        _ textJustify: W3C.CSS.TextJustify
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TextJustify>> {
        styled(textJustify)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func textKashidaSpace(
        _ textKashidaSpace: W3C.CSS.TextKashidaSpace
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TextKashidaSpace>> {
        styled(textKashidaSpace)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func textOrientation(
        _ textOrientation: W3C.CSS.TextOrientation
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TextOrientation>> {
        styled(textOrientation)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func textOverflow(
        _ textOverflow: W3C.CSS.TextOverflow
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TextOverflow>> {
        styled(textOverflow)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func textRendering(
        _ textRendering: W3C.CSS.TextRendering
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TextRendering>> {
        styled(textRendering)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func textShadow(
        _ textShadow: W3C.CSS.TextShadow
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TextShadow>> {
        styled(textShadow)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func textSizeAdjust(
        _ textSizeAdjust: W3C.CSS.TextSizeAdjust
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TextSizeAdjust>> {
        styled(textSizeAdjust)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func textSpacing(
        _ textSpacing: W3C.CSS.TextSpacing
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TextSpacing>> {
        styled(textSpacing)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func textSpacingTrim(
        _ textSpacingTrim: W3C.CSS.TextSpacingTrim
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TextSpacingTrim>> {
        styled(textSpacingTrim)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func textTransform(
        _ textTransform: W3C.CSS.TextTransform
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TextTransform>> {
        styled(textTransform)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func textUnderlineOffset(
        _ textUnderlineOffset: W3C.CSS.TextUnderlineOffset
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TextUnderlineOffset>> {
        styled(textUnderlineOffset)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func textUnderlinePosition(
        _ textUnderlinePosition: W3C.CSS.TextUnderlinePosition
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TextUnderlinePosition>> {
        styled(textUnderlinePosition)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func textWrap(
        _ textWrap: W3C.CSS.TextWrap
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TextWrap>> {
        styled(textWrap)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func textWrapMode(
        _ textWrapMode: W3C.CSS.TextWrapMode
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TextWrapMode>> {
        styled(textWrapMode)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func textWrapStyle(
        _ textWrapStyle: W3C.CSS.TextWrapStyle
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TextWrapStyle>> {
        styled(textWrapStyle)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func timelineScope(
        _ timelineScope: W3C.CSS.TimelineScope
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TimelineScope>> {
        styled(timelineScope)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func top(
        _ top: W3C.CSS.Top
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Top>> {
        styled(top)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func touchAction(
        _ touchAction: W3C.CSS.TouchAction
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TouchAction>> {
        styled(touchAction)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func transform(
        _ transform: W3C.CSS.Transform
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Transform>> {
        styled(transform)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func transformBox(
        _ transformBox: W3C.CSS.TransformBox
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TransformBox>> {
        styled(transformBox)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func transformOrigin(
        _ transformOrigin: W3C.CSS.TransformOrigin
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TransformOrigin>> {
        styled(transformOrigin)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func transformStyle(
        _ transformStyle: W3C.CSS.TransformStyle
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TransformStyle>> {
        styled(transformStyle)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func transition(
        _ transition: W3C.CSS.Transition
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Transition>> {
        styled(transition)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func transitionBehavior(
        _ transitionBehavior: W3C.CSS.TransitionBehavior
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TransitionBehavior>> {
        styled(transitionBehavior)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func transitionDelay(
        _ transitionDelay: W3C.CSS.TransitionDelay
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TransitionDelay>> {
        styled(transitionDelay)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func transitionDuration(
        _ transitionDuration: W3C.CSS.TransitionDuration
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TransitionDuration>> {
        styled(transitionDuration)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func transitionProperty(
        _ transitionProperty: W3C.CSS.TransitionProperty
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TransitionProperty>> {
        styled(transitionProperty)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func transitionTimingFunction(
        _ transitionTimingFunction: W3C.CSS.TransitionTimingFunction
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TransitionTimingFunction>> {
        styled(transitionTimingFunction)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func translate(
        _ translate: W3C.CSS.Translate
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Translate>> {
        styled(translate)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func unicodeBidi(
        _ unicodeBidi: W3C.CSS.UnicodeBidi
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.UnicodeBidi>> {
        styled(unicodeBidi)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func userModify(
        _ userModify: W3C.CSS.UserModify
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.UserModify>> {
        styled(userModify)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func userSelect(
        _ userSelect: W3C.CSS.UserSelect
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.UserSelect>> {
        styled(userSelect)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func vectorEffect(
        _ vectorEffect: W3C.CSS.VectorEffect
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.VectorEffect>> {
        styled(vectorEffect)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func verticalAlign(
        _ verticalAlign: W3C.CSS.VerticalAlign
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.VerticalAlign>> {
        styled(verticalAlign)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func viewTimeline(
        _ viewTimeline: W3C.CSS.ViewTimeline
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ViewTimeline>> {
        styled(viewTimeline)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func viewTimelineAxis(
        _ viewTimelineAxis: W3C.CSS.ViewTimelineAxis
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ViewTimelineAxis>> {
        styled(viewTimelineAxis)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func viewTimelineInset(
        _ viewTimelineInset: W3C.CSS.ViewTimelineInset
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ViewTimelineInset>> {
        styled(viewTimelineInset)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func viewTimelineName(
        _ viewTimelineName: W3C.CSS.ViewTimelineName
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ViewTimelineName>> {
        styled(viewTimelineName)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func viewTransitionName(
        _ viewTransitionName: W3C.CSS.ViewTransitionName
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ViewTransitionName>> {
        styled(viewTransitionName)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func visibility(
        _ visibility: W3C.CSS.Visibility
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Visibility>> {
        styled(visibility)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func webkitBorderBefore(
        _ webkitBorderBefore: W3C.CSS.WebkitBorderBefore
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.WebkitBorderBefore>> {
        styled(webkitBorderBefore)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func webkitBoxReflect(
        _ webkitBoxReflect: W3C.CSS.WebkitBoxReflect
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.WebkitBoxReflect>> {
        styled(webkitBoxReflect)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func webkitMaskBoxImage(
        _ webkitMaskBoxImage: W3C.CSS.WebkitMaskBoxImage
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.WebkitMaskBoxImage>> {
        styled(webkitMaskBoxImage)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func webkitMaskComposite(
        _ webkitMaskComposite: W3C.CSS.WebkitMaskComposite
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.WebkitMaskComposite>> {
        styled(webkitMaskComposite)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func webkitMaskPositionX(
        _ webkitMaskPositionX: W3C.CSS.WebkitMaskPositionX
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.WebkitMaskPositionX>> {
        styled(webkitMaskPositionX)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func webkitMaskPositionY(
        _ webkitMaskPositionY: W3C.CSS.WebkitMaskPositionY
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.WebkitMaskPositionY>> {
        styled(webkitMaskPositionY)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func webkitMaskRepeatX(
        _ webkitMaskRepeatX: W3C.CSS.WebkitMaskRepeatX
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.WebkitMaskRepeatX>> {
        styled(webkitMaskRepeatX)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func webkitMaskRepeatY(
        _ webkitMaskRepeatY: W3C.CSS.WebkitMaskRepeatY
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.WebkitMaskRepeatY>> {
        styled(webkitMaskRepeatY)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func webkitTapHighlightColor(
        _ webkitTapHighlightColor: W3C.CSS.WebkitTapHighlightColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.WebkitTapHighlightColor>> {
        styled(webkitTapHighlightColor)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func webkitTextFillColor(
        _ webkitTextFillColor: W3C.CSS.WebkitTextFillColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.WebkitTextFillColor>> {
        styled(webkitTextFillColor)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func webkitTextSecurity(
        _ webkitTextSecurity: W3C.CSS.WebkitTextSecurity
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.WebkitTextSecurity>> {
        styled(webkitTextSecurity)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func webkitTextStroke(
        _ webkitTextStroke: W3C.CSS.WebkitTextStroke
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.WebkitTextStroke>> {
        styled(webkitTextStroke)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func webkitTextStrokeColor(
        _ webkitTextStrokeColor: W3C.CSS.WebkitTextStrokeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.WebkitTextStrokeColor>> {
        styled(webkitTextStrokeColor)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func webkitTextStrokeWidth(
        _ webkitTextStrokeWidth: W3C.CSS.WebkitTextStrokeWidth
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.WebkitTextStrokeWidth>> {
        styled(webkitTextStrokeWidth)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func webkitTouchCallout(
        _ webkitTouchCallout: W3C.CSS.WebkitTouchCallout
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.WebkitTouchCallout>> {
        styled(webkitTouchCallout)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func whiteSpace(
        _ whiteSpace: W3C.CSS.WhiteSpace
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.WhiteSpace>> {
        styled(whiteSpace)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func whiteSpaceCollapse(
        _ whiteSpaceCollapse: W3C.CSS.WhiteSpaceCollapse
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.WhiteSpaceCollapse>> {
        styled(whiteSpaceCollapse)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func widows(
        _ widows: W3C.CSS.Widows
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Widows>> {
        styled(widows)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func width(
        _ width: W3C.CSS.Width
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Width>> {
        styled(width)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func willChange(
        _ willChange: W3C.CSS.WillChange
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.WillChange>> {
        styled(willChange)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func wordBreak(
        _ wordBreak: W3C.CSS.WordBreak
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.WordBreak>> {
        styled(wordBreak)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func wordSpacing(
        _ wordSpacing: W3C.CSS.WordSpacing
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.WordSpacing>> {
        styled(wordSpacing)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func writingMode(
        _ writingMode: W3C.CSS.WritingMode
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.WritingMode>> {
        styled(writingMode)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func x(
        _ x: W3C.CSS.X
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.X>> {
        styled(x)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func y(
        _ y: W3C.CSS.Y
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Y>> {
        styled(y)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func zIndex(
        _ zIndex: W3C.CSS.ZIndex
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ZIndex>> {
        styled(zIndex)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    public func zoom(
        _ zoom: W3C.CSS.Zoom
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Zoom>> {
        styled(zoom)
    }
}
