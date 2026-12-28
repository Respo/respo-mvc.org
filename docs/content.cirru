
[]
  %:: 'ContentNode 'pair
    %:: 'ContentNode 'list $ [] (%:: 'ContentNode 'text "|Create elements in Calcit indentation syntax")
      %:: 'ContentNode 'tiny-snippet $ quote $ respo.core/div
    %:: 'ContentNode 'snippet $ quote $ div
      {} (:class-name |demo)
        :style $ {} (:color :red) (:font-size 16) (:font-family "|Josefin Sans")
        :on-click $ fn (event dispatch!) (println |TODO)
  %:: 'ContentNode 'pair
    %:: 'ContentNode 'list $ [] (%:: 'ContentNode 'text "|Add nested elements")
      %:: 'ContentNode 'tiny-snippet $ quote $ respo.core/span
    %:: 'ContentNode 'snippet $ quote $ div ({})
      span $ {}
      div $ {}
  %:: 'ContentNode 'pair
    %:: 'ContentNode 'list $ [] (%:: 'ContentNode 'text "|Add text nodes")
      %:: 'ContentNode 'tiny-snippet $ quote $ respo.core/<>
    %:: 'ContentNode 'snippet $ quote $ div ({}) (<> |text)
      <> "|text with style" $ {} $ :color :red
  %:: 'ContentNode 'pair
    %:: 'ContentNode 'list $ [] (%:: 'ContentNode 'text "|CSS in Calcit")
      %:: 'ContentNode 'tiny-snippet $ quote $ respo.css/defstyle
    %:: 'ContentNode 'snippet $ quote $ defstyle css-hover
      {}
        |$0 $ {} $ :color |#fff
        |$0:hover $ {} $ :color |#eee
  %:: 'ContentNode 'title "|Create Components"
  %:: 'ContentNode 'pair
    %:: 'ContentNode 'list $ [] (%:: 'ContentNode 'text "|To define components, use the macro `defcomp`")
      %:: 'ContentNode 'tiny-snippet $ quote $ respo.core/defcomp
    %:: 'ContentNode 'list $ []
      %:: 'ContentNode 'snippet $ quote $ defcomp comp-demo (p1 p2)
        div ({}) (<> p1) (<> p2)
      %:: 'ContentNode 'snippet $ quote $ comp-demo :a :b
  %:: 'ContentNode 'pair
    %:: 'ContentNode 'text "|Use `render-with!` to build and mount a component within a managed memo frame. Later calls update the mounted tree."
    %:: 'ContentNode 'list $ []
      %:: 'ContentNode 'snippet $ quote $ defref *store ({})
      %:: 'ContentNode 'snippet $ quote $ defn dispatch! (op) (swap! *store assoc :a 1)
      %:: 'ContentNode 'snippet $ quote $ render-with! mount-target
        fn () $ comp-container @*store
        , dispatch!
  %:: 'ContentNode 'pair
    %:: 'ContentNode 'list $ []
      %:: 'ContentNode 'text "|For hot replacement, call `clear-cache!` and rebuild the tree through `render-with!`."
      %:: 'ContentNode 'tiny-snippet $ quote $ respo.core/clear-cache!
    %:: 'ContentNode 'snippet $ quote $ defn reload! () (clear-cache!)
      render-with! mount-target
        fn () $ comp-container @*store
        , dispatch!
  %:: 'ContentNode 'title "|Adding Effects"
  %:: 'ContentNode 'pair
    %:: 'ContentNode 'text "|Define effects with the macro `defeffect`. You may also detect arguments to decide what to do"
    %:: 'ContentNode 'list $ [] $ %:: 'ContentNode 'snippet
      quote $ defeffect effect-focus (a) (action el at-place?)
        when (= :mount action)
          let
              input $ el .query-selector |.input
            when-not (js-nullish? input) (input .focus!)
        , &unit
  %:: 'ContentNode 'pair
    %:: 'ContentNode 'text "|Return an effect and the component tree together in a List."
    %:: 'ContentNode 'list $ [] $ %:: 'ContentNode 'snippet
      quote $ defcomp comp-draft (data)
        [] (effect-focus data)
          div ({})
            input $ {}
  %:: 'ContentNode 'text "|The effect will be called during with action in `:mount` `:before-update` `:update` and `:unmount`. \nRespo would call with `:mount` and `:unmount`, also compare the list of arguments `(data)` passed to `effect-focus` with arguments in previous render phase and trigger `:before-update` and `:update` on changes."
  %:: 'ContentNode 'title "|States Management"
  %:: 'ContentNode 'pair
    %:: 'ContentNode 'text "|Stateful Respo applications keep their model in a typed Ref, updated through operations and an updater."
    %:: 'ContentNode 'list $ []
      %:: 'ContentNode 'snippet $ quote $ defref *store
        {} $ :states $ {}
          :cursor $ []
      %:: 'ContentNode 'snippet $ quote $ defn dispatch! (op) (swap! *store assoc :a 1)
      %:: 'ContentNode 'snippet $ quote $ add-watch! *store :changes
        fn (current previous)
          render-with! mount-target
            fn () $ comp-container @*store
            , dispatch!
  %:: 'ContentNode 'text "|Respo has supports for [component-level states](https://github.com/Respo/respo/wiki/component-states). But states is designed in an explicit syntax in order to make sure it obeys \"Single Source of Truth\". Read about `cursor` and `>>` in the docs."
  %:: 'ContentNode 'title "|Polymorphic Hooks"
  %:: 'ContentNode 'pair
    %:: 'ContentNode 'list $ []
      %:: 'ContentNode 'text "|Bind your nominal state operation once with `bind-states-op`, then manage typed local state slots via `use-state`."
      %:: 'ContentNode 'tiny-snippet $ quote $ respo.hooks/use-state
    %:: 'ContentNode 'snippet $ quote $ let
        states $ bind-states-op (:states store) make-states-op
        query-slot $ use-state (>> states :search) String |
      comp-input (.get query-slot) None
  %:: 'ContentNode 'pair
    %:: 'ContentNode 'list $ []
      %:: 'ContentNode 'text "|Compose headless DOM behaviors (`DomBehavior`, `use-scroll`) onto `DomProps`, and render stateful UI plugins through `RespoPlugin` (`.ui`)."
      %:: 'ContentNode 'tiny-snippet $ quote $ respo.hooks/use-scroll
    %:: 'ContentNode 'snippet $ quote $ let
        scroll $ use-scroll (>> states :page) (scroll-options)
      div
        ->
          DomProps :class-name $ Some style-page
          .attach-behavior scroll
        comp-sticky-bar (comp-header) scroll None
        comp-back-top scroll None
  %:: 'ContentNode 'title |Ecosystem
  %:: 'ContentNode 'text "|Official packages built around Respo nominal types, design tokens, and polymorphic hooks:"
  %:: 'ContentNode 'cards $ []
    %:: 'ContentNode 'link |ui |https://github.com/Respo/respo-ui.calcit $ %:: 'Option 'some "|Design tokens, Flexbox layouts, typed controls, and Scrollable sticky/back-top widgets"
    %:: 'ContentNode 'link |markdown |https://github.com/Respo/respo-markdown.calcit $ %:: 'Option 'some "|Incremental Markdown virtual DOM renderer and use-markdown-viewer RespoPlugin"
    %:: 'ContentNode 'link |router |https://github.com/Respo/respo-router.calcit $ %:: 'Option 'some "|Declarative rule-based URL router and use-route-tab hook decoupled from views"
    %:: 'ContentNode 'link |alerts |https://github.com/Respo/alerts.calcit $ %:: 'Option 'some "|Modal, confirm, prompt, select, and drawer plugins implementing RespoPlugin"
    %:: 'ContentNode 'link |reel |https://github.com/Respo/reel.calcit $ %:: 'Option 'some "|Time-travel store recorder with bind-reel-states hook integration"
    %:: 'ContentNode 'link |value |https://github.com/Respo/respo-value.calcit $ %:: 'Option 'some "|Interactive Calcit data inspector with ValueInspectorPlugin"
    %:: 'ContentNode 'link |feather |https://github.com/Respo/respo-feather.calcit $ %:: 'Option 'some "|Feather vector icon components for Respo"
    %:: 'ContentNode 'link |message |https://github.com/Respo/respo-message.calcit $ %:: 'Option 'some "|Corner toast notification stack driven by typed operations"
    %:: 'ContentNode 'link |form |https://github.com/Respo/form.calcit $ %:: 'Option 'some "|Schema-driven form builder and field validation components"
  %:: 'ContentNode 'title "|Try Respo"
  %:: 'ContentNode 'text "|Read guides, starter workflows, and examples:"
  %:: 'ContentNode 'cards $ []
    %:: 'ContentNode 'link "|Respo Guidebook" |https://guide.respo-mvc.org/ $ %:: 'Option 'some "|Interactive tutorials, architecture walkthroughs, and patterns"
    %:: 'ContentNode 'link "|Respo Calcit Workflow" |https://github.com/calcit-lang/respo-calcit-workflow $ %:: 'Option 'some "|Starter app template with hot reload, typed store, and hooks"
    %:: 'ContentNode 'link "|Calcit Examples" |https://github.com/Respo/respo-example.calcit $ %:: 'Option 'some "|Runnable Respo + Calcit example components"
    %:: 'ContentNode 'link "|Agent & LLM Guide" |https://respo-mvc.org/Agents.md $ %:: 'Option 'some "|Structured CLI mutation contract and typed boundary workflow"
  %:: 'ContentNode 'text "|For Advanced developers, probably the best way to understand Respo is to [read code of how the author is using it](https://github.com/calcit-lang/respo-calcit-workflow/blob/main/calcit.cirru)."
  %:: 'ContentNode 'text "|[Find me on Twitter](https://twitter.com/tiyecirru). [Send feedbacks on issues](https://github.com/Respo/respo-mvc.org/) if you want to improve this page."
  %:: 'ContentNode 'title "|Respo in Rust"
  %:: 'ContentNode 'text "|There's also [Respo.rs](https://docs.rs/crate/respo/latest) which reimplemented Respo in Rust. It contains experiments running Respo in a language with builtin sum types, pattern matching, and traits(type class)."
