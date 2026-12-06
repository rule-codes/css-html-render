import HTML_Render_Test_Support
import Testing
import W3C_CSS_Backgrounds
import W3C_CSS_Values

@testable import CSS_HTML_Rendering

enum `ForLoopBuilder Tests` {}

extension `ForLoopBuilder Tests` {
    @Suite
    struct `For Loop Builder Tests` {

        @Test
        func `for loop over array in body`() throws {
            struct ForLoopBasic: WHATWG.HTML.View {
                let items: [String]
                var body: some WHATWG.HTML.View {
                    for item in items {
                        WHATWG.HTML.Text(item)
                    }
                }
            }

            let view = ForLoopBasic(items: ["a", "b", "c"])
            let rendered = try String(WHATWG.HTML.Document { view })
            #expect(rendered.contains("a"))
            #expect(rendered.contains("b"))
            #expect(rendered.contains("c"))
        }

        @Test
        func `for loop with siblings in tuple`() throws {
            struct ForLoopWithSiblings: WHATWG.HTML.View {
                let items: [String]
                var body: some WHATWG.HTML.View {
                    WHATWG.HTML.Text("header")
                    for item in items {
                        tag("span") { WHATWG.HTML.Text(item) }
                    }
                    WHATWG.HTML.Text("footer")
                }
            }

            let view = ForLoopWithSiblings(items: ["x", "y"])
            let rendered = try String(WHATWG.HTML.Document { view })
            #expect(rendered.contains("header"))
            #expect(rendered.contains("<span"))
            #expect(rendered.contains("footer"))
        }

        @Test
        func `for loop inside container element`() throws {
            struct ForLoopInContainer: WHATWG.HTML.View {
                let items: [String]
                var body: some WHATWG.HTML.View {
                    tag("div") {
                        for item in items {
                            tag("li") { WHATWG.HTML.Text(item) }
                        }
                    }
                }
            }

            let view = ForLoopInContainer(items: ["one", "two", "three"])
            let rendered = try String(WHATWG.HTML.Document { view })
            #expect(rendered.contains("<div"))
            #expect(rendered.contains("<li"))
        }

        @Test
        func `for loop with conditional inside`() throws {
            struct ForLoopWithConditional: WHATWG.HTML.View {
                let items: [(String, Bool)]
                var body: some WHATWG.HTML.View {
                    for (text, bold) in items {
                        if bold {
                            tag("strong") { WHATWG.HTML.Text(text) }
                        } else {
                            WHATWG.HTML.Text(text)
                        }
                    }
                }
            }

            let view = ForLoopWithConditional(items: [("yes", true), ("no", false)])
            let rendered = try String(WHATWG.HTML.Document { view })
            #expect(rendered.contains("<strong"))
            #expect(rendered.contains("yes"))
            #expect(rendered.contains("no"))
        }

        @Test
        func `opaque sub-property with if-let in builder`() throws {
            struct SubView {
                let value: String?

                @WHATWG.HTML.Builder
                var content: some WHATWG.HTML.View {
                    if let value {
                        WHATWG.HTML.Text(value)
                    }
                }
            }

            struct ParentView: WHATWG.HTML.View {
                let sub: SubView
                var body: some WHATWG.HTML.View {
                    WHATWG.HTML.Text("before")
                    sub.content
                    WHATWG.HTML.Text("after")
                }
            }

            let view = ParentView(sub: SubView(value: "middle"))
            let rendered = try String(WHATWG.HTML.Document { view })
            #expect(rendered.contains("before"))
            #expect(rendered.contains("middle"))
            #expect(rendered.contains("after"))
        }

        @Test
        func `for loop combined with opaque sub-property`() throws {
            struct Combined: WHATWG.HTML.View {
                let items: [String]
                let showTotal: Bool

                @WHATWG.HTML.Builder
                var totalRow: some WHATWG.HTML.View {
                    if showTotal {
                        tag("div") { WHATWG.HTML.Text("total: \(items.count)") }
                    }
                }

                var body: some WHATWG.HTML.View {
                    for item in items {
                        tag("span") { WHATWG.HTML.Text(item) }
                    }
                    totalRow
                }
            }

            let view = Combined(items: ["a", "b"], showTotal: true)
            let rendered = try String(WHATWG.HTML.Document { view })
            #expect(rendered.contains("<span"))
            #expect(rendered.contains("total"))
        }

        @Test
        func `for loop with css styling`() throws {
            struct StyledList: WHATWG.HTML.View {
                let items: [String]
                var body: some WHATWG.HTML.View {
                    for item in items {
                        tag("div") { WHATWG.HTML.Text(item) }
                            .css.backgroundColor(.color(.named(.red)))
                    }
                }
            }

            let view = StyledList(items: ["styled1", "styled2"])
            let rendered = try String(WHATWG.HTML.Document { view })
            #expect(rendered.contains("background-color"))
            #expect(rendered.contains("styled1"))
            #expect(rendered.contains("styled2"))
        }
    }
}
