
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |app
  :entries $ {} $ :default
    {} (:description |) (:init-fn 'app.main/main!) (:mode :js) (:reload-fn 'app.main/reload!) (:target :browser)
      :feature-policy $ {}
      :modules $ [] |respo.calcit/ |respo-ui.calcit/ |phlox/ |touch-control/ |respo-markdown.calcit/ |js-ffi/
      :type-slots $ {} $ :dispatch-op 'app.schema/UiOp
  :files $ {}
    'app.comp.container $ %{} 'FileEntry
      :defs $ {} $ 'comp-container
        %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-container (store)
            container
              {} $ :position $ [] -200 -100
              comp-kaleidoscope
                decode-map-as
                  >> (:controls store) :kaleidoscope
                  Map respo.schema/CoordKey app.schema/RenderControlNode
                :sketch store
          :examples $ []
          :schema $ quote $ Fn app.schema/Store (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.container
          :require
            phlox.core :refer $ g hslx rect circle text container graphics create-list >>
            phlox.comp.button :refer $ comp-button
            phlox.comp.drag-point :refer $ comp-drag-point
            respo-ui.core :as ui
            app.comp.kaleidoscope :refer $ comp-kaleidoscope
    'app.comp.kaleidoscope $ %{} 'FileEntry
      :defs $ {}
        'comp-kaleidoscope $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-kaleidoscope (states state)
            let
                shift $ :shift state
              group ({})
                mesh $ {}
                  :position $ [] 100 100
                  :geometry $ {}
                    :attributes $ []
                      {} (:id |aVertexPosition) (:size 2)
                        :buffer $ [] -400 -400 400 -400 400 400 -400 400
                      {} (:id |aUvs) (:size 2)
                        :buffer $ [] -1 -1 1 -1 1 1 -1 1
                    :index $ [] 0 1 2 0 3 2
                  :shader $ {}
                    :vertex-source $ inline-shader |kaleidoscope.vert
                    :fragment-source $ inline-shader |kaleidoscope.frag
                  :draw-mode :triangles
                  :uniforms $ js-cast
                    js-object
                      :n $ :n state
                      :shift $ calcit.js/js-array
                        * 0.01 $ .unwrap-or (nth shift 0) 0
                        * 0.01 $ .unwrap-or (nth shift 1) 0
                      :colorTexture $ if
                        = | $ file-image-src
                        .!from PIXI/Texture |https://cdn.tiye.me/logo/tiye.jpg
                        .!from PIXI/Texture file-image
                      ; :color2Texture $ .!from PIXI/Texture |https://cdn.tiye.me/logo/tiye.jpg
                      :scale $ :scale state
                      :parts $ :parts state
                      :radius $ :radius state
                      :regress $ :regress state
                      :spin $ :spin state
                      :moveX $ :move-x state
                      :shapeSpin $ :shape-spin state
                      :skip $ :skip state
                    quote phlox.schema/PhloxHostObject
                group
                  {} $ :position $ [] 520 0
                  comp-spin-slider (>> states :parts)
                    {} (:label |Parts) (:unit 0.08) (:min 1.9) (:max 12)
                      :position $ [] 80 -240
                      :value $ :parts state
                      :fraction 3
                      :on-change $ on-sketch-number $ fn (value) (&struct:assoc state :parts value)
                  comp-slider (>> states :scale)
                    {} (:title |scale) (:unit 0.01) (:min 0.2) (:max 5.0)
                      :position $ [] 0 -160
                      :fill $ hslx 50 90 70
                      :color $ hslx 200 90 30
                      :value $ :scale state
                      :on-change $ on-sketch-number $ fn (value) (&struct:assoc state :scale value)
                  comp-slider (>> states :radius)
                    {} (:title |radius) (:unit 0.01) (:min 0.02) (:max 2)
                      :position $ [] 0 -100
                      :fill $ hslx 50 90 70
                      :color $ hslx 200 90 30
                      :value $ :radius state
                      :on-change $ on-sketch-number $ fn (value) (&struct:assoc state :radius value)
                  comp-slider (>> states :regress)
                    {} (:title |regress) (:unit 0.01) (:min 0.2) (:max 2)
                      :position $ [] 0 -40
                      :fill $ hslx 50 90 40
                      :color $ hslx 200 60 90
                      :value $ :regress state
                      :on-change $ on-sketch-number $ fn (value) (&struct:assoc state :regress value)
                  comp-slider (>> states :move-x)
                    {} (:title |move-x) (:unit 1)
                      :position $ [] 0 20
                      :fill $ hslx 50 90 40
                      :color $ hslx 200 60 90
                      :value $ :move-x state
                      :on-change $ on-sketch-number $ fn (value) (&struct:assoc state :move-x value)
                  comp-slider-point (>> states :skip)
                    {} (:title |toss) (:unit 0.001) (:min -0.2) (:max 0.2)
                      :position $ [] 0 80
                      :fill $ hslx 50 90 40
                      :color $ hslx 200 60 90
                      :value $ :skip state
                      :on-change $ on-sketch-number $ fn (value) (&struct:assoc state :skip value)
                  comp-spin-slider (>> states :spin)
                    {} (:unit 1) (:min 0) (:fraction 1) (:label "|Texture spin")
                      :position $ :spin-position state
                      :value $ :spin state
                      :on-change $ on-sketch-number $ fn (value) (&struct:assoc state :spin value)
                      :on-move $ on-sketch-numbers $ fn (pos) (&struct:assoc state :spin-position pos)
                  comp-spin-slider (>> states :shape-spin)
                    {} (:unit 0.5) (:min 0) (:fraction 1) (:label "|Shape spin")
                      :position $ :shape-spin-position state
                      :value $ :shape-spin state
                      :on-change $ on-sketch-number $ fn (value) (&struct:assoc state :shape-spin value)
                      :on-move $ on-sketch-numbers $ fn (pos) (&struct:assoc state :shape-spin-position pos)
                  comp-drag-point (>> states :p3)
                    {} (:position shift) (:unit 0.5) (:radius 12)
                      :fill $ hslx 30 90 80
                      :alpha 1
                      :hide-text? true
                      :on-change $ on-sketch-numbers $ fn (position) (&struct:assoc state :shift position)
          :examples $ []
          :schema $ quote $ Fn (Map respo.schema/CoordKey app.schema/RenderControlNode) app.schema/KaleidoscopeState (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
        'create-file-image $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn create-file-image () (browser/image-create)
          :examples $ []
          :schema $ quote $ Fn (-> browser/ImageHost) (:features :js-ffi)
        'file-image $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def file-image (create-file-image)
          :examples $ []
          :schema $ quote browser/ImageHost
        'file-image-src $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn file-image-src ()
            ffi/expect-string |file-image.src $ ffi/object-field |file-image file-image |src
          :examples $ []
          :schema $ quote $ Fn (-> String) (:features :js-ffi)
        'on-sketch-number $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn on-sketch-number (updater-fn)
            phlox.core/on-fn $ fn (value _d!)
              match (phlox.util/val->number value)
                (:some n)
                  dispatch! $ app.schema/SketchOp :set-sketch $ updater-fn n
                (:none) &unit
              , &unit
          :examples $ []
          :schema $ quote $ Fn
            Fn Number $ -> app.schema/KaleidoscopeState
            -> phlox.schema/PhloxEventHandler
            :features :io :js-ffi :state
        'on-sketch-numbers $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn on-sketch-numbers (updater-fn)
            phlox.core/on-fn $ fn (value _d!)
              match (phlox.util/val->numbers value)
                (:some pos)
                  dispatch! $ app.schema/SketchOp :set-sketch $ updater-fn pos
                (:none) &unit
              , &unit
          :examples $ []
          :schema $ quote $ Fn
            Fn (List Number) (-> app.schema/KaleidoscopeState)
            -> phlox.schema/PhloxEventHandler
            :features :io :js-ffi :state
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.kaleidoscope
          :require
            phlox.core :refer $ g hslx rect circle text container graphics create-list >> mesh group
            phlox.comp.button :refer $ comp-button
            phlox.comp.drag-point :refer $ comp-drag-point
            phlox.comp.slider :refer $ comp-slider comp-spin-slider comp-slider-point
            respo-ui.core :as ui
            app.config :refer $ inline-shader
            app.store :refer $ dispatch!
            |pixi.js :as PIXI
            js-ffi.contract :as ffi
            js-ffi.browser :as browser
    'app.comp.navbar $ %{} 'FileEntry
      :defs $ {}
        'FileReaderHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait FileReaderHost
            :onload $ JsNullish $ Fn JsObject (-> Unit) (:async)
            :onerror $ JsNullish $ Fn JsObject (-> Unit)
            .readAsDataURL $ Fn FileReaderHost JsObject $ -> Unit
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'comp-help-menu $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-help-menu ()
            div
              {} $ :style style-menu
              div
                {} $ :style $ {} (:overflow :auto) (:height |100%) (:padding 16)
                comp-md-block (inline-file |README.md) ({})
                respo.comp.space/space-y 120
              span $ {} (:class-name style-close) (:inner-text "|✕")
                :on-click $ fn (e d!)
                  fn-type $ Fn respo.schema/RespoEvent
                    Fn app.schema/UiOp (-> Unit) (:features :io :state)
                    -> Unit
                    :features :io :state
                  d! $ app.schema/UiOp :toggle-help
          :examples $ []
          :schema $ quote $ Fn (-> respo.schema/Component) (:features :state)
        'comp-navbar $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-navbar (store)
            div
              {} $ :style style-navbar
              div
                {} $ :style ui/column
                div ({})
                  button $ {} (:inner-text "|Usages(用法)") (:style ui/button)
                    :on-click $ fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn app.schema/UiOp $ -> Unit
                        -> Unit
                        :features :js-ffi
                      d! $ app.schema/UiOp :toggle-help
                      , &unit
                div ({}) (respo.comp.space/space-y 6)
                div ({})
                  input $ {} (:type |file)
                    :accept "|image/apng, image/avif, image/gif, image/jpeg, image/png, image/svg+xml, image/webp"
                    :on-change $ fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn app.schema/UiOp $ -> Unit
                        -> Unit
                        :features :js-ffi
                      let
                          event $ :event e
                        let
                            file $ ffi-event-file event
                            reader $ js-cast (calcit.js/new js/FileReader) 'FileReaderHost
                          calcit.js/set! (.-onload reader)
                            fn (e)
                              fn-type $ Fn JsObject (-> Unit) (:features :js-ffi) (:async)
                              browser/image-src! file-image $ ffi-event-result e
                              match
                                calcit.js/js-await $ browser/image-decode! file-image
                                (:ok _)
                                  d! $ app.schema/UiOp :touch
                                (:err error) (js/console.error |Failed-to-decode-image error)
                              , &unit
                          calcit.js/set! (.-onerror reader)
                            fn (e)
                              fn-type $ Fn JsObject (-> Unit) (:features :js-ffi)
                              js/console.error "|Failed to load image" e
                              , &unit
                          .!readAsDataURL reader file
                      , &unit
                if (:show-help? store)
                  div ({}) (comp-help-menu)
                  div $ {}
          :examples $ []
          :schema $ quote $ Fn app.schema/Store (-> respo.schema/Component) (:features :js-ffi :state)
        'ffi-event-file $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn ffi-event-file (event)
            let
                target $ ffi/expect-object |event.target $ ffi/object-field |event event |target
                files $ ffi/expect-object |event.target.files $ ffi/object-field |event.target target |files
              ffi/expect-object |event.target.files.0 $ ffi/object-field |event.target.files files |0
          :examples $ []
          :schema $ quote $ Fn respo.dom/DomEvent (-> JsObject) (:features :js-ffi)
        'ffi-event-result $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn ffi-event-result (event)
            let
                target $ ffi/expect-object |event.target $ ffi/object-field |event event |target
              ffi/expect-string |event.target.result $ ffi/object-field |event.target target |result
          :examples $ []
          :schema $ quote $ Fn JsObject (-> String) (:features :js-ffi)
        'inline-file $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defmacro inline-file (path)
            let
                p $ str path
              quasiquote $ include-text ~p
          :examples $ []
          :schema $ quote $ Macro Syntax
            -> $ Expr String
        'style-close $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-close
            {}
              |$0 $ {} (:position :absolute) (:top 16) (:right 16) (:color :red) (:font-size 20) (:font-weight 100) (:line-height |20px) (:cursor :pointer) (:opacity 0.6) (:transition-duration |200ms)
              |$0:hover $ {} $ :opacity 1
              |$0:active $ {} $ :transform "|scale(1.2)"
          :examples $ []
          :schema $ quote String
        'style-menu $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def style-menu
            {} (:position :fixed) (:bottom 40) (:border-radius |4px) (:right 8) (:width |60vw) (:height |70%)
              :background $ hsl 0 0 100 $ Some 0.94
          :examples $ []
          :schema $ quote $ Map Tag respo.schema/CssValue
        'style-navbar $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def style-navbar
            merge ui/global $ {} (:position :absolute) (:bottom 0) (:right 0) (:border-radius |4px) (:padding "|8px 8px") (:max-width 240)
              :background-color $ hsl 0 0 100 $ Some 0.6
          :examples $ []
          :schema $ quote $ Map Tag respo-ui.schema/StyleValue
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.navbar
          :require
            respo.core :refer $ defcomp div <> input button img span
            app.comp.kaleidoscope :refer $ file-image
            respo.comp.space :refer $ =<
            respo-ui.core :as ui
            respo-ui.core :refer $ hsl
            respo-md.comp.md :refer $ comp-md-block
            respo.css :refer $ defstyle
            js-ffi.contract :as ffi
            js-ffi.browser :as browser
    'app.config $ %{} 'FileEntry
      :defs $ {}
        'inline-shader $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defmacro inline-shader (file)
            let
                p $ str |shaders/ file
              quasiquote $ include-text ~p
          :examples $ []
          :schema $ quote $ Macro Syntax
            -> $ Expr String
        'site $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def site
            {} (:dev-ui |http://localhost:8100/main.css) (:release-ui |http://cdn.tiye.me/favored-fonts/main.css) (:cdn-url |http://cdn.tiye.me/phlox/) (:title |Phlox) (:icon |http://cdn.tiye.me/logo/quamolit.png) (:storage-key |phlox)
          :examples $ []
          :schema $ quote $ Map Tag String
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.config
          :require $ |mobile-detect :default mobile-detect
    'app.main $ %{} 'FileEntry
      :defs $ {}
        'detect-mount-target $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn detect-mount-target ()
            .unwrap $ dom/query-selector |.dom-app
          :examples $ []
          :schema $ quote $ Fn (-> respo.dom/DomElement) (:features :js-ffi)
        'load-font! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn load-font! ()
            phlox.core/ffi-load-font $ calcit.js/new FontFaceObserver "|Josefin Sans"
          :examples $ []
          :schema $ quote $ Fn (-> phlox.core/PromiseHost) (:features :js-ffi)
        'main! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn main! ()
            if dev? $ calcit.js/load-console-formatter!
            set-on-change! render-app!
            -> (load-font!)
              phlox.core/ffi-then $ fn (event) (render-app!)
                js/setTimeout
                  fn () $ dispatch! $ app.schema/UiOp :touch
                  , 200
                , &unit
            when mobile? (render-control!) (start-control-loop! 8 on-control-event)
            println "||App Started"
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'mount-target $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def mount-target (detect-mount-target)
          :examples $ []
          :schema $ quote respo.dom/DomElement
        'reload! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn reload! ()
            let
                hud-ok $ js-cast hud! $ Fn String String (-> Unit)
                hud-err $ js-cast hud! $ Fn String (JsNullish JsObject) (-> Unit)
              if (js-nullish? build-errors)
                do (clear-phlox-caches!) (set-on-change! render-app!) (render-app!)
                  when mobile? $ replace-control-loop! 8 on-control-event
                  hud-ok |ok~ |Ok
                hud-err |error build-errors
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn render-app! ()
            respo/render-with! mount-target
              fn () $ comp-navbar @*store
              fn (op)
                fn-type $ Fn schema/UiOp $ -> Unit
                dispatch! op
            render! (comp-container @*store) app.store/dispatch-phlox! $ {}
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.main
          :require (|pixi.js :as PIXI)
            phlox.core :refer $ render! clear-phlox-caches! update-viewer! on-control-event
            app.comp.container :refer $ comp-container
            app.schema :as schema
            phlox.config :refer $ dev? mobile?
            app.updater :refer $ updater
            |fontfaceobserver-es :default FontFaceObserver
            |./calcit.build-errors :default build-errors
            |bottom-tip :default hud!
            touch-control.core :refer $ render-control! start-control-loop! replace-control-loop!
            app.store :refer $ *store dispatch! set-on-change!
            respo.core :as respo
            app.comp.navbar :refer $ comp-navbar
            respo.ffi.browser :as dom
    'app.schema $ %{} 'FileEntry
      :defs $ {}
        'ControlNode $ %{} 'CodeEntry
          :doc "|A pointer value or a nested branch of the Phlox control tree."
          :code $ quote $ defunion ControlNode WidgetValue (Map respo.schema/CoordKey ControlNode)
          :examples $ []
          :schema $ quote UnionDef
        'KaleidoscopeState $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct KaleidoscopeState (:n Number) (:scale Number) (:parts Number) (:radius Number) (:regress Number) (:rotate Number) (:spin Number) (:shape-spin Number) (:move-x Number) (:skip Number)
            :shift $ List Number
            :spin-position $ List Number
            :shape-spin-position $ List Number
          :examples $ []
          :schema $ quote StructDef
        'Op $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion Op SketchOp UiOp
          :examples $ []
          :schema $ quote UnionDef
        'RenderControlNode $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion RenderControlNode Bool Number (List respo.schema/CoordKey) (Map respo.schema/CoordKey app.schema/ControlNode)
          :examples $ []
          :schema $ quote UnionDef
        'SketchOp $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum SketchOp (:set-sketch app.schema/KaleidoscopeState)
          :examples $ []
          :schema $ quote EnumDef
        'Store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct Store
            :controls $ Map respo.schema/CoordKey ControlNode
            :sketch app.schema/KaleidoscopeState
            :n Number
            :show-help? Bool
          :examples $ []
          :schema $ quote StructDef
        'UiOp $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum UiOp
            :states (List respo.schema/CoordKey) (Map Tag WidgetValue)
            :touch
            :toggle-help
          :examples $ []
          :schema $ quote EnumDef
        'WidgetValue $ %{} 'CodeEntry
          :doc "|State fields emitted by the supported Phlox sliders and drag points."
          :code $ quote $ defunion WidgetValue Bool Number (List Number)
          :examples $ []
          :schema $ quote UnionDef
        'initial-sketch $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def initial-sketch
            KaleidoscopeState :n 1 :scale 0.5 :parts 2.5 :radius 0.4 :regress 1 :rotate
              noted "|bad name, it's skewing and ratating the reflection" 0
              , :spin (noted "|rotate background image" 0) :shape-spin (noted "|rotate whole scene" 0) :move-x (noted "|move shape horizontally" 0) :shift ([] 100 100) :spin-position ([] 200 -240) :shape-spin-position ([] 200 -120) :skip 0
          :examples $ []
          :schema $ quote KaleidoscopeState
        'store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def store
            Store :controls ({}) :sketch initial-sketch :n 0 :show-help? false
          :examples $ []
          :schema $ quote Store
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.schema
    'app.store $ %{} 'FileEntry
      :defs $ {}
        '*on-change $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *on-change None
          :examples $ []
          :schema $ quote $ Ref
            Option $ Fn (-> Unit) (:features :io :js-ffi :state)
        '*store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *store schema/store
          :examples $ []
          :schema $ quote $ Ref schema/Store
        'dispatch! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn dispatch! (op)
            reset! *store $ updater @*store op
            match @*on-change
              (:some cb) (cb)
              (:none) &unit
            , &unit
          :examples $ []
          :schema $ quote $ Fn schema/Op (-> Unit) (:features :io :js-ffi :state)
        'dispatch-phlox! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn dispatch-phlox! (op)
            match op
              (:states cursor value)
                match value
                  (:some v)
                    dispatch! $ app.schema/UiOp :states
                      decode-map-as cursor $ List respo.schema/CoordKey
                      decode-map-as v $ Map Tag app.schema/WidgetValue
                  (:none) &unit
              _ $ do (eprintln "|Unknown rendering operation" op) &unit
            , &unit
          :examples $ []
          :schema $ quote $ Fn phlox.schema/PhloxOp (-> Unit) (:features :io :js-ffi :state)
        'set-on-change! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn set-on-change! (cb)
            reset! *on-change $ Some cb
            , &unit
          :examples $ []
          :schema $ quote $ Fn
            Fn (-> Unit) (:features :io :js-ffi :state)
            -> Unit
            :features :state
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.store
          :require
            app.updater :refer $ updater
            app.schema :as schema
            phlox.config :refer $ dev? mobile?
    'app.updater $ %{} 'FileEntry
      :defs $ {}
        'assoc-control-tree $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn assoc-control-tree (tree cursor data)
            match (first cursor)
              (:none) (assoc tree :data data)
              (:some head)
                let
                    child $ match (get tree head)
                      (:some node)
                        match node
                          (Map m) m
                          _ $ {}
                      (:none) ({})
                  assoc tree head $ assoc-control-tree child (rest cursor) data
          :examples $ []
          :schema $ quote $ Fn (Map respo.schema/CoordKey app.schema/ControlNode) (List respo.schema/CoordKey) (Map Tag app.schema/WidgetValue)
            -> $ Map respo.schema/CoordKey app.schema/ControlNode
        'updater $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn updater (store op)
            match op
              (app.schema/SketchOp drawing)
                match drawing $
                  :set-sketch state
                  &struct:assoc store :sketch state
              (app.schema/UiOp ui-op)
                match ui-op
                  (:touch)
                    &struct:assoc store :n $ inc $ :n store
                  (:toggle-help)
                    &struct:assoc store :show-help? $ not $ :show-help? store
                  (:states cursor data)
                    &struct:assoc store :controls $ assoc-control-tree (:controls store) cursor data
          :examples $ []
          :schema $ quote $ Fn app.schema/Store app.schema/Op (-> app.schema/Store)
          :tests $ []
            %{} 'TestEntry (:name |routes-controls-and-help)
              :code $ quote $ let
                  initial app.schema/store
                  changed $ updater initial $ app.schema/SketchOp :set-sketch (&struct:assoc app.schema/initial-sketch :scale 0.9)
                  controls $ updater changed $ app.schema/UiOp :states ([] :kaleidoscope)
                    {} $ :scale 0.9
                  nested $ updater controls $ app.schema/UiOp :states ([] :kaleidoscope :spin :move)
                    {} (:dragging? true)
                      :x0 $ [] 10 20
                assert= 0.9 $ :scale $ :sketch nested
                assert=
                  {} $ :kaleidoscope $ {}
                    :data $ {} $ :scale 0.9
                    :spin $ {} $ :move
                      {} $ :data $ {} (:dragging? true)
                        :x0 $ [] 10 20
                  :controls nested
                assert= 0.9 $ :scale $ :sketch changed
                assert=
                  {} $ :kaleidoscope $ {}
                    :data $ {} $ :scale 0.9
                  :controls controls
                assert= true $ :show-help? $ updater changed (app.schema/UiOp :toggle-help)
                assert= 1 $ :n $ updater changed (app.schema/UiOp :touch)
            %{} 'TestEntry (:name |phlox-render-cursor)
              :code $ quote $ assert=
                {}
                  :cursor $ [] :kaleidoscope
                  :radius $ {} $ :data
                    {} $ :dragging? true
                decode-map-as
                  phlox.core/>>
                    {} $ :kaleidoscope $ {}
                      :radius $ {} $ :data
                        {} $ :dragging? true
                    , :kaleidoscope
                  Map respo.schema/CoordKey app.schema/RenderControlNode
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.updater
