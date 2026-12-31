
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |app
  :entries $ {} $ :default
    {} (:init-fn 'app.main/main!) (:reload-fn 'app.main/reload!) (:target :browser)
      :modules $ []
      :type-slots $ {} $ :dispatch-op 'app.schema/DispatchOp
  :files $ {}
    'app.comp.container $ %{} 'FileEntry
      :defs $ {}
        'bind-site-states $ %{} 'CodeEntry
          :code $ quote $ defn bind-site-states (store)
            bind-states-op (:states store) make-states-op
          :schema $ quote $ Fn Store (-> respo.schema/States) (:features :state)
          :tests $ [] $ %{} 'TestEntry (:name |scroll-hook-dispatches-site-states-op)
            :code $ quote $ do (clear-all-ephemeral-refs!)
              let
                  *store $ ref $ Store :states ({})
                  d! $ fn (op)
                    fn-type $ Fn DispatchOp (-> Unit) (:features :io :state)
                    reset! *store $ next-store @*store op
                    , &unit
                  s0 $ use-scroll
                    >> (bind-site-states @*store) :page-scroll
                    scroll-options
                assert= false $ .scrolled? s0
                sync-scroll-metrics! s0 2 1200 400 d!
                assert= 2 $ .raw-top s0
                assert= false $ .scrolled? s0
                sync-scroll-metrics! s0 48 1200 400 d!
                let
                    s1 $ use-scroll
                      >> (bind-site-states @*store) :page-scroll
                      scroll-options
                  assert= true $ .scrolled? s1
                  .scroll-to-top! s1
                  assert= 0 $ .raw-top s1
              clear-all-ephemeral-refs!
            :tags $ #{} :unit
        'comp-container $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-container (store)
            let
                states $ bind-site-states store
                page-scroll $ use-scroll (>> states :page-scroll) (scroll-options)
              div
                ->
                  DomProps :class-name $ Some $ str-spaced css/global style-page-scroll
                  .attach-behavior page-scroll
                comp-sticky-bar (comp-header) page-scroll $ ui-schema/opts ui-schema/PresentationOptions :class-name style-sticky-header
                comp-visual
                div
                  {} $ :class-name style-main-container
                  comp-features
                  keyed-> ({})
                    map-indexed content-data $ fn (idx item)
                      keyed-component idx $ render-item item
                comp-footer
                comp-back-top page-scroll $ ui-schema/opts ui-schema/ButtonOptions :class-name style-back-top-pos
          :schema $ quote $ Fn Store (-> respo.schema/Component) (:features :io :state)
        'comp-footer $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-footer ()
            div
              {} $ :class-name style-footer
              comp-md-block "|Previously implemented in ClojureScript, check out [cljs.respo-mvc.org](https://cljs.respo-mvc.org/)." $ {}
              render-link |Community |https://github.com/Respo/respo.calcit/wiki/Community None
          :schema $ quote $ Fn (-> respo.schema/Component) (:features :io :state)
        'content-data $ %{} 'CodeEntry
          :code $ quote $ def content-data
            parse-cirru-edn-as (include-file! |./docs/content.cirru) (List app.schema/ContentNode)
          :schema $ quote $ List ContentNode
          :tests $ [] $ %{} 'TestEntry (:name |all-site-sections)
            :code $ quote $ assert= 28 (.len content-data)
            :tags $ #{} :unit
        'format-snippet $ %{} 'CodeEntry
          :code $ quote $ defn format-snippet (code)
            trim $ format-cirru $ [] (&cirru-quote:to-list code)
          :schema $ quote $ Fn CirruQuote (-> String)
          :tests $ [] $ %{} 'TestEntry (:name |does-not-mutate-syntax)
            :code $ quote $ let
                code $ parse-cirru-edn-as "|quote\n  div ({})\n    span ({})" CirruQuote
                before $ format-cirru-edn code
                first-render $ format-snippet code
              assert= first-render $ format-snippet code
              assert= before $ format-cirru-edn code
            :tags $ #{} :unit
        'include-file! $ %{} 'CodeEntry
          :code $ quote $ defmacro include-file! (path)
            quasiquote $ include-text ~path
          :schema $ quote $ Macro Syntax
            -> $ Expr String
        'render-item $ %{} 'CodeEntry
          :code $ quote $ defcomp render-item (item)
            match item
              (:text t)
                div
                  {} $ :style $ {} (:line-height |1.4)
                  comp-md t $ {}
              (:title t)
                div
                  {} $ :class-name style-title
                  <> t
              (:pair l r)
                div
                  {} $ :class-name style-pair-container
                  div
                    {} $ :class-name style-pair-left
                    render-item l
                  div
                    {} $ :class-name style-pair-right
                    render-item r
              (:cards xs)
                keyed->
                  {} $ :class-name style-card-grid
                  map-indexed xs $ fn (idx item)
                    keyed-component idx $ render-item item
              (:list xs)
                keyed-> ({})
                  map-indexed xs $ fn (idx item)
                    keyed-component idx $ render-item item
              (:snippet code)
                div ({})
                  comp-cirru-snippet (format-snippet code)
                    Some $ ui-schema/PresentationOptions :class-name
                      Some $ str-spaced style-code-block style-syntax-theme
                      , :style None
              (:tiny-snippet code)
                div
                  {} $ :class-name style-tiny-snippet-container
                  comp-cirru-snippet (format-snippet code)
                    Some $ ui-schema/PresentationOptions :class-name (Some style-syntax-theme) :style $ Some
                      {} $ :border :none
              (:link name url desc)
                div
                  {} $ :class-name style-link-card
                  div ({})
                    div
                      {} $ :style $ {} (:margin-bottom 8)
                      a $ {} (:class-name style-card-title) (:href url) (:inner-text name) (:target |_blank)
                    match desc
                      (:none) (<> |)
                      (:some description) (<> description style-desc)
          :schema $ quote $ Fn ContentNode (-> respo.schema/Component) (:features :io :state)
        'style-back-top-pos $ %{} 'CodeEntry
          :code $ quote $ defstyle style-back-top-pos
            {} $ |& $ {} (:position :fixed) (:right |24px) (:bottom |24px) (:z-index 30)
          :schema $ quote String
        'style-card-grid $ %{} 'CodeEntry
          :code $ quote $ defstyle style-card-grid
            {} $ |& $ {} (:display :grid) (:gap |24px) (:grid-template-columns "|repeat(auto-fit, minmax(320px, 1fr))") (:margin "|24px 0 40px")
          :schema $ quote String
        'style-card-title $ %{} 'CodeEntry
          :code $ quote $ defstyle style-card-title
            {}
              |& $ {}
                :color $ hsl 0 0 20
                :font-weight 600
                :text-decoration :none
                :font-size 16
                :transition "|color 0.2s"
              |&:hover $ {} $ :color brand-color
          :schema $ quote String
        'style-code-block $ %{} 'CodeEntry
          :code $ quote $ defstyle style-code-block
            {} $ |& $ {}
              :background-color $ hsl 220 14 96
              :color $ hsl 220 10 20
              :border-radius |8px
              :padding |20px
              :border $ str "|1px solid " $ hsl 220 14 93
              :font-family "|Menlo, Monaco, Consolas, monospace"
              :font-size 13
              :line-height |1.5
              :overflow :auto
              :margin-bottom 16
          :schema $ quote String
        'style-desc $ %{} 'CodeEntry
          :code $ quote $ defstyle style-desc
            {} $ |& $ {}
              :color $ hsl 0 0 40
          :schema $ quote String
        'style-footer $ %{} 'CodeEntry
          :code $ quote $ defstyle style-footer
            {} $ |& $ {} (:max-width 1200) (:margin :auto) (:font-size 14) (:padding "|40px 20px") (:text-align :center)
              :color $ hsl 0 0 60
              :border-top $ str "|1px solid " $ hsl 0 0 96
          :schema $ quote String
        'style-hero-container $ %{} 'CodeEntry
          :code $ quote $ defstyle style-hero-container
            {} $ |& $ {} (:width |100%)
          :schema $ quote String
        'style-link-card $ %{} 'CodeEntry
          :code $ quote $ defstyle style-link-card
            {}
              |& $ {} (:border-radius |12px) (:padding "|20px 24px")
                :border $ str "|1px solid " $ hsl 0 0 92
                :background-color :white
                :transition "|all 0.3s cubic-bezier(0.25, 0.8, 0.25, 1)"
                :box-shadow "|0 4px 12px rgba(0,0,0,0.03)"
                :height |100%
                :display :flex
                :flex-direction :column
                :justify-content :center
              |&:hover $ {} (:transform "|translateY(-4px)") (:box-shadow "|0 12px 24px rgba(0,0,0,0.08)") (:border-color brand-color)
          :schema $ quote String
        'style-main-container $ %{} 'CodeEntry
          :code $ quote $ defstyle style-main-container
            {}
              |& $ {} (:max-width 1200) (:margin :auto) (:font-size 16) (:padding "|0 40px")
              "|@media (max-width: 720px)" $ {} $ |&
                {} $ :padding "|0 16px"
          :schema $ quote String
        'style-page-scroll $ %{} 'CodeEntry
          :code $ quote $ defstyle style-page-scroll
            {} $ |& $ {} (:height |100vh) (:width |100%) (:overflow-y :auto)
          :schema $ quote String
        'style-pair-container $ %{} 'CodeEntry
          :code $ quote $ defstyle style-pair-container
            {} $ |& $ {} (:display :flex) (:flex-wrap :wrap) (:gap |32px) (:margin-bottom |64px) (:align-items :flex-start)
          :schema $ quote String
        'style-pair-left $ %{} 'CodeEntry
          :code $ quote $ defstyle style-pair-left
            {}
              |& $ {} (:flex 1) (:min-width |280px) (:max-width |400px)
              "|& > div" $ {} (:display :flex) (:flex-direction :column) (:gap |16px)
              "|& > div > div:first-child" $ {} (:font-weight 600) (:font-size 18)
                :color $ hsl 0 0 20
          :schema $ quote String
        'style-pair-right $ %{} 'CodeEntry
          :code $ quote $ defstyle style-pair-right
            {} $ |& $ {} (:flex 2) (:min-width |320px) (:overflow :hidden)
          :schema $ quote String
        'style-sticky-header $ %{} 'CodeEntry
          :code $ quote $ defstyle style-sticky-header
            {} $ |& $ {} (:height 60) (:width |100%) (:padding "|0 16px")
              :background-color $ hsl 0 0 100 0.85
              :backdrop-filter "|blur(8px)"
              :z-index |999
          :schema $ quote String
        'style-syntax-theme $ %{} 'CodeEntry
          :code $ quote $ defstyle style-syntax-theme
            {}
              "|& .string" $ {} $ :color (hsl 130 60 45)
              "|& .number" $ {} $ :color (hsl 30 100 45)
              "|& .keyword" $ {} $ :color (hsl 300 80 45)
              "|& .symbol" $ {} $ :color (hsl 210 80 55)
              "|& .ex" $ {}
                :color $ hsl 210 80 55
                :font-weight :bold
          :schema $ quote String
        'style-tiny-snippet-container $ %{} 'CodeEntry
          :code $ quote $ defstyle style-tiny-snippet-container
            {} $ |& $ {}
              :background-color $ hsl 0 0 97
              :color $ hsl 220 10 20
              :border-radius |6px
              :padding "|8px 12px"
              :border $ str "|1px solid " $ hsl 0 0 92
              :font-family :monospace
              :font-size 13
              :width :fit-content
          :schema $ quote String
        'style-title $ %{} 'CodeEntry
          :code $ quote $ defstyle style-title
            {} $ |& $ {} (:font-size 24) (:font-weight 600) (:margin "|48px 0 16px")
              :color $ hsl 0 0 20
              :font-family "|Josefin Sans, sans-serif"
          :schema $ quote String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.container $ :require (respo-ui.core :as ui)
          respo.css :refer $ defstyle
          respo-ui.css :as css
          respo.util.format :refer $ hsl
          respo.core :refer $ defcomp defeffect <> >> div button textarea keyed-> keyed-component span input a
          respo.comp.space :refer $ =<
          respo-md.comp.md :refer $ comp-md comp-md-block
          app.comp.home :refer $ comp-visual render-link comp-features
          respo-ui.comp :refer $ comp-back-top comp-cirru-snippet comp-sticky-bar
          app.config :refer $ dev? brand-color
          app.comp.header :refer $ comp-header
          respo-ui.schema :as ui-schema
          app.schema :refer $ ContentNode DispatchOp Store make-states-op next-store
          respo.schema :refer $ DomProps
          respo.hooks :refer $ bind-states-op clear-all-ephemeral-refs! scroll-options sync-scroll-metrics! use-scroll
    'app.comp.header $ %{} 'FileEntry
      :defs $ {}
        'comp-header $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-header ()
            div
              {} $ :class-name style-header
              div
                {} $ :style $ {} (:font-family ui/font-fancy) (:font-weight 300) (:font-size 20)
                <> |Respo
              div ({})
                a $ {} (:href |https://guide.respo-mvc.org/) (:target |_blank) (:class-name style-link) (:inner-text |Guide)
                a $ {} (:href |https://github.com/Respo/respo-example.calcit) (:target |_blank) (:class-name style-link) (:inner-text |Examples)
                a $ {} (:href |https://github.com/Respo/respo.calcit/wiki/API) (:target |_blank) (:class-name style-link) (:inner-text |APIs)
                a $ {} (:href |https://github.com/Respo) (:target |_blank) (:class-name style-link) (:inner-text |GitHub)
          :schema $ quote $ Fn (-> respo.schema/Component) (:features :io :state)
        'style-header $ %{} 'CodeEntry
          :code $ quote $ defstyle style-header
            {} $ |& $ {} (:width |100%) (:display :flex) (:align-items :center) (:justify-content :space-between)
          :schema $ quote String
        'style-link $ %{} 'CodeEntry
          :code $ quote $ defstyle style-link
            {}
              |& $ {} (:margin-left 16)
                :color $ hsl 0 0 40
                :text-decoration :none
                :font-family ui/font-fancy
                :font-size 14
                :cursor :pointer
                :transition-duration |200ms
              |&:hover $ {} $ :color (hsl 200 80 60)
          :schema $ quote String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.header $ :require
          respo.core :refer $ defcomp div span a button img <>
          respo.css :refer $ defstyle
          respo-ui.core :as ui
          respo-ui.css :as css
          respo.util.format :refer $ hsl
    'app.comp.home $ %{} 'FileEntry
      :defs $ {}
        'comp-features $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-features ()
            div
              {} $ :class-name app.comp.container/style-card-grid
              render-feature "|Virtual DOM" "|Lightweight diff/patch rendering over immutable Calcit value trees."
              render-feature "|Calcit & Nominal Types" "|Indentation-based syntax with checked structs, enums, and traits."
              render-feature "|Polymorphic Hooks" "|Composable respo.hooks (use-state, use-scroll) via RespoPlugin and DomBehavior."
              render-feature "|Hot Reloading" "|Instant feedback with managed memo frames and reliable hot code swapping."
              render-feature |CSS-in-Calcit "|Scoped, statically checked styles with the defstyle macro."
              render-feature "|Rich Ecosystem" "|Ready-to-use UI tokens, Scrollable bars, Markdown, router, alerts, and time-travel."
          :schema $ quote $ Fn (-> respo.schema/Component) (:features :io :state)
        'comp-visual $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-visual ()
            div
              {}
                :class-name $ str-spaced css/column style-hero
                :style $ {} (:align-items :center) (:gap |32px)
              div $ {} $ :class-name style-logo
              div ({})
                div $ {}
                  :class-name $ str-spaced style-branch-name style-R
                  :inner-text |R
                  :style $ {} $ :font-size 64
                <> |espo style-branch-name
              div
                {} $ :style style-description
                <> "|Virtual DOM library on Calcit immutable data."
              div
                {} (:class-name css/row)
                  :style $ {} $ :gap |8px
                a
                  {} (:href |https://guide.respo-mvc.org/) (:target |_blank)
                  button $ {} (:inner-text |Guide)
                    :class-name $ str-spaced css/button-primary style-larger-button
                a
                  {} (:href |https://respo-mvc.org/Agents.md) (:target |_blank)
                  button $ {} (:inner-text |Agents)
                    :class-name $ str-spaced css/button style-larger-button
                span ({})
                  img $ {}
                    :style $ {} $ :vertical-align :middle
                    :src |https://img.shields.io/github/v/release/Respo/respo.calcit
          :schema $ quote $ Fn (-> respo.schema/Component) (:features :io :state)
        'render-feature $ %{} 'CodeEntry
          :code $ quote $ defn render-feature (title desc)
            div
              {} $ :class-name style-feature-card
              div $ {} (:inner-text title) (:class-name style-feature-title)
              div $ {} (:inner-text desc) (:class-name style-feature-desc)
          :schema $ quote $ Fn String String (-> respo.schema/Element) (:features :io)
        'render-link $ %{} 'CodeEntry
          :code $ quote $ defn render-link (text path target)
            div
              {} $ :style style-section
              a
                {}
                  :href $ str path
                  :target $ .unwrap-or target |_self
                button $ {} (:inner-text text)
                  :class-name $ str-spaced css/button style-ghost-button
          :schema $ quote $ Fn String String (Option String) (-> respo.schema/Element) (:features :io)
        'style-R $ %{} 'CodeEntry
          :code $ quote $ defstyle style-R
            {}
              |& $ {} (:color |#cd372d) (:transition-duration |400ms) (:display :inline-block)
              |div:hover>& $ {} $ :transform "|rotate(180deg) scale(1,-1)"
          :schema $ quote String
        'style-branch-name $ %{} 'CodeEntry
          :code $ quote $ defstyle style-branch-name
            {} $ |& $ {} (:font-size 48) (:font-family ui/font-fancy) (:line-height |1.2) (:font-weight 300)
          :schema $ quote String
        'style-description $ %{} 'CodeEntry
          :code $ quote $ def style-description
            {} (:font-size |18px) (:font-weight |400) (:line-height |1.6)
              :color $ hsl 0 0 33
              :font-family |Hind
          :schema $ quote $ Map Tag String
        'style-feature-card $ %{} 'CodeEntry
          :code $ quote $ defstyle style-feature-card
            {}
              |& $ {} (:padding |24px) (:background :white) (:border-radius |12px) (:box-shadow "|0 2px 8px rgba(0,0,0,0.05)")
                :border $ str "|1px solid " $ hsl 0 0 96
                :transition "|all 0.3s"
              |&:hover $ {} (:transform "|translateY(-4px)") (:box-shadow "|0 8px 16px rgba(0,0,0,0.1)") (:border-color brand-color)
          :schema $ quote String
        'style-feature-desc $ %{} 'CodeEntry
          :code $ quote $ defstyle style-feature-desc
            {} $ |& $ {} (:font-size 14) (:line-height |1.6)
              :color $ hsl 0 0 40
          :schema $ quote String
        'style-feature-title $ %{} 'CodeEntry
          :code $ quote $ defstyle style-feature-title
            {} $ |& $ {} (:font-size 18) (:font-weight 600) (:margin-bottom |8px)
              :color $ hsl 0 0 20
          :schema $ quote String
        'style-ghost-button $ %{} 'CodeEntry
          :code $ quote $ defstyle style-ghost-button
            {}
              |& $ {} (:background :transparent)
                :border $ str "|1px solid " $ hsl 0 0 80
                :color $ hsl 0 0 40
                :border-radius |24px
                :line-height |38px
                :padding "|0 24px"
                :font-size 15
                :font-weight 500
                :cursor :pointer
                :transition "|all 0.2s"
              |&:hover $ {} (:border-color brand-color) (:color brand-color)
                :background $ hsl 6 80 98
          :schema $ quote String
        'style-hero $ %{} 'CodeEntry
          :code $ quote $ defstyle style-hero
            {} $ |& $ {} (:padding "|80px 20px")
              :background $ str "|linear-gradient(180deg, " (hsl 0 0 98) "|, " (hsl 0 0 100) "|)"
              :border-bottom $ str "|1px solid " $ hsl 0 0 94
              :margin-bottom |40px
          :schema $ quote String
        'style-larger-button $ %{} 'CodeEntry
          :code $ quote $ defstyle style-larger-button
            {}
              |& $ {} (:border-radius |24px) (:line-height |40px) (:padding "|0 32px") (:transition-duration |200ms) (:font-size 16) (:font-weight 600) (:box-shadow "|0 4px 12px rgba(0,0,0,0.15)") (:letter-spacing |0.5px) (:border :none) (:cursor :pointer)
              |&:hover $ {} (:transform "|translateY(-2px)") (:box-shadow "|0 8px 16px rgba(0,0,0,0.2)")
              |&:active $ {} (:transform "|translateY(0)") (:box-shadow "|0 2px 6px rgba(0,0,0,0.1)")
          :schema $ quote String
        'style-logo $ %{} 'CodeEntry
          :code $ quote $ defstyle style-logo
            {} $ |& $ {} (:width 160) (:height 160)
              :background-image $ str "|url(https://cos-sh.tiye.me/cos-up/bb4c2755050318e864b56f59145d726e-SubstractRespo.png)"
              :background-size :cover
              :display :inline-block
              :vertical-align :middle
          :schema $ quote String
        'style-section $ %{} 'CodeEntry
          :code $ quote $ def style-section
            {} (:display |inline-block) (:margin-right |12px)
          :schema $ quote $ Map Tag String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.home $ :require
          respo.util.format :refer $ hsl
          respo-ui.core :as ui
          respo-ui.css :as css
          respo.core :refer $ defcomp <> span div button a img pre code
          respo.comp.space :refer $ =<
          respo-md.comp.md :refer $ comp-md-block comp-md
          |cirru-color :as cirru-color
          respo.css :refer $ defstyle
          app.config :refer $ brand-color
    'app.config $ %{} 'FileEntry
      :defs $ {}
        'brand-color $ %{} 'CodeEntry
          :code $ quote $ def brand-color (hsl 6 80 50)
          :schema $ quote String
        'dev? $ %{} 'CodeEntry
          :code $ quote $ def dev?
            = |dev $ .unwrap-or (get-env |mode) |dev
          :schema $ quote Bool
        'site $ %{} 'CodeEntry
          :code $ quote $ def site
            {} (:dev-ui |http://localhost:8100/main-fonts.css)
              :release-ui |https://cdn.tiye.me/favored-fonts/main-fonts.css
              :cdn-url |https://cos-sh.tiye.me/Respo/respo-mvc.org/
              :title |Calcit
              :icon |https://cdn.tiye.me/logo/mvc-works.png
              :storage-key |workflow
          :schema $ quote $ Map Tag String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.config $ :require
          respo.util.format :refer $ hsl
    'app.main $ %{} 'FileEntry
      :defs $ {}
        '*store $ %{} 'CodeEntry
          :code $ quote $ defref *store
            Store :states $ {}
          :schema $ quote $ Ref Store
        'dispatch! $ %{} 'CodeEntry
          :code $ quote $ defn dispatch! (op)
            reset! *store $ next-store @*store op
            render-app!
            , &unit
          :schema $ quote $ Fn DispatchOp (-> Unit) (:features :io :js-ffi :state)
        'main! $ %{} 'CodeEntry
          :code $ quote $ defn main! ()
            println "|Running mode:" $ if config/dev? |dev |release
            when config/dev? $ calcit.js/load-console-formatter!
            when ssr? $ realize-ssr! (mount-target) (comp-container @*store) dispatch!
            render-app!
            println "|App started."
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'mount-target $ %{} 'CodeEntry
          :code $ quote $ defn mount-target ()
            .unwrap $ dom/query-selector |.app
          :schema $ quote $ Fn (-> respo.dom/DomElement) (:features :js-ffi)
        'reload! $ %{} 'CodeEntry
          :code $ quote $ defn reload! ()
            if (js-nullish? build-errors)
              do (clear-cache!) (render-app!)
                let
                    show-ok! $ js-cast hud! $ Fn String String (-> Unit) (:features :js-ffi)
                  show-ok! |ok~ |Ok
              let
                  show-err! $ js-cast hud! $ Fn String JsObject (-> Unit) (:features :js-ffi)
                show-err! |error build-errors
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry
          :code $ quote $ defn render-app! ()
            render-with! (mount-target)
              fn () $ comp-container @*store
              , dispatch!
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'ssr? $ %{} 'CodeEntry
          :code $ quote $ def ssr?
            .some? $ browser/query-selector |meta.respo-ssr
          :schema $ quote Bool
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.main $ :require
          respo.core :refer $ render-with! clear-cache! realize-ssr!
          app.comp.container :refer $ comp-container
          app.config :as config
          |./calcit.build-errors.mjs :default build-errors
          |bottom-tip :default hud!
          js-ffi.browser :as browser
          respo.ffi.browser :as dom
          app.schema :refer $ DispatchOp Store next-store
    'app.schema $ %{} 'FileEntry
      :defs $ {}
        'ContentNode $ %{} 'CodeEntry
          :code $ quote $ defenum ContentNode (:text String) (:title String) (:pair app.schema/ContentNode app.schema/ContentNode)
            :cards $ List app.schema/ContentNode
            :list $ List app.schema/ContentNode
            :snippet CirruQuote
            :tiny-snippet CirruQuote
            :link String String $ Option String
          :schema $ quote EnumDef
          :tests $ []
            %{} 'TestEntry (:name |checked-content-model)
              :code $ quote $ assert= (ContentNode :text |hello) (parse-cirru-edn-as "|%:: 'ContentNode 'text |hello" ContentNode)
              :tags $ #{} :unit
            %{} 'TestEntry (:name |reject-invalid-content)
              :code $ quote $ match (try-parse-cirru-edn-as "|%:: 'ContentNode 'text 42" ContentNode)
                (:err message)
                  assert |bad-text-payload-rejected $ includes? message "|expected string"
                (:ok _) (raise "|Invalid text payload was accepted")
              :tags $ #{} :unit
        'DispatchOp $ %{} 'CodeEntry
          :doc "|官网的 Respo 事件入口合同：承载 respo.hooks 局部 UI 与滚动状态更新，无持久化业务存档。"
          :code $ quote $ defenum DispatchOp
            :states (List CoordKey) StateNode
          :schema $ quote EnumDef
        'StateNode $ %{} 'CodeEntry
          :code $ quote $ defunion StateNode ScrollFlags Bool String Number (List CoordKey) (Map CoordKey StateNode)
          :schema $ quote UnionDef
        'Store $ %{} 'CodeEntry
          :code $ quote $ defstruct Store
            :states $ Map CoordKey StateNode
          :schema $ quote StructDef
        'make-states-op $ %{} 'CodeEntry
          :code $ quote $ defn make-states-op (cursor state) (DispatchOp :states cursor state)
          :schema $ quote $ Fn (List CoordKey) StateNode (-> DispatchOp)
        'next-store $ %{} 'CodeEntry
          :code $ quote $ defn next-store (store op)
            match op $
              :states cursor state
              let
                  next-states $ decode-map-as
                    update-state-tree (:states store) cursor state
                    Map CoordKey StateNode
                .assoc store :states next-states
          :schema $ quote $ Fn Store DispatchOp (-> Store)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.schema $ :require
          respo.cursor :refer $ update-state-tree
          respo.hooks :refer $ ScrollFlags
          respo.schema :refer $ CoordKey
