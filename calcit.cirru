
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |recollect
  :entries $ {}
    :default $ {} (:init-fn 'recollect.edn-diff/test!) (:mode :native) (:reload-fn 'recollect.edn-diff/test!) (:target :native)
      :modules $ []
    :demo $ {} (:init-fn 'recollect.app.main/main!) (:mode :js) (:reload-fn 'recollect.app.main/reload!) (:target :browser)
      :modules $ [] |respo.calcit/ |respo-ui.calcit/ |respo-value.calcit/ |js-ffi/
      :type-slots $ {} $ :dispatch-op 'recollect.app.updater/Op
    :test $ {} (:init-fn 'recollect.edn-diff/test!) (:mode :native) (:reload-fn 'recollect.edn-diff/test!) (:target :native)
      :modules $ []
  :files $ {}
    'recollect.app.comp.container $ %{} 'FileEntry
      :defs $ {}
        'comp-container $ %{} 'CodeEntry
          :doc "|Root Respo demo component rendering closed TwigVal trees and diff frames"
          :code $ quote $ defcomp comp-container (data-twig client-twig)
            div
              {} $ :style $ &merge ui/global ui/fullscreen
              div
                {} $ :style ui/row
                memo-comp-by :panel comp-panel
                div
                  {} $ :style ui/expand
                  div
                    {} $ :style $ .assoc ui/row :padding |8px
                    pre $ {} (:class-name css-code-block)
                      :inner-text $ match data-twig
                        (:some twig)
                          trim $ format-twig-val twig
                        (:none) |nil
                    space-x 8
                    pre $ {} (:class-name css-code-block)
                      :inner-text $ trim $ format-twig-val client-twig
              div ({})
                let
                    changes $ diff-twig-val deep-a deep-b
                  pre $ {}
                    :style $ {} (:line-height |1.4) (:margin "|0 8px")
                    :inner-text $ format-patch-frame changes
          :schema $ quote $ Fn (Option TwigVal) TwigVal (-> respo.schema/Component) (:features :state)
        'css-code-block $ %{} 'CodeEntry
          :code $ quote $ defstyle css-code-block
            {} $ |$0 $ {} (:line-height |20px) (:margin 0) (:padding |8px) (:border-radius |4px)
              :background-color $ hsl 0 0 90
          :schema $ quote String
        'deep-a $ %{} 'CodeEntry
          :doc "|Sample initial TwigVal tree for visual diff display"
          :code $ quote $ def deep-a
            TwigVal :map $ [] $ twig-entry-tag |a
              TwigVal :map $ []
                twig-entry-tag |b $ TwigVal :number 1
                twig-entry-tag |c $ TwigVal :list $ [] (TwigVal :number 1) (TwigVal :number 2)
          :schema $ quote TwigVal
        'deep-b $ %{} 'CodeEntry
          :doc "|Sample updated TwigVal tree for visual diff display"
          :code $ quote $ def deep-b
            TwigVal :map $ [] $ twig-entry-tag |a
              TwigVal :map $ []
                twig-entry-tag |b $ TwigVal :number 2
                twig-entry-tag |c $ TwigVal :list $ [] (TwigVal :number 1) (TwigVal :number 2) (TwigVal :number 3)
          :schema $ quote TwigVal
      :ns $ %{} 'NsEntry $ :code
        quote $ ns recollect.app.comp.container $ :require
          respo-ui.core :refer $ hsl
          respo-ui.core :as ui
          respo.core :refer $ defcomp <> div pre memo-comp-by
          respo.css :refer $ defstyle
          respo.comp.space :refer $ space-x
          recollect.app.comp.panel :refer $ comp-panel
          recollect.edn-diff :refer $ TwigVal TwigEntry twig-entry-tag diff-twig-val format-twig-val format-patch-frame
    'recollect.app.comp.panel $ %{} 'FileEntry
      :defs $ {}
        'ButtonAction $ %{} 'CodeEntry
          :code $ quote $ defenum ButtonAction (:direct recollect.app.updater/Op)
            :random $ Fn Number $ -> recollect.app.updater/Op
          :schema $ quote EnumDef
        'comp-panel $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-panel ()
            div ({})
              div
                {} $ :style style-line
                render-button "|Change lit-0" $ ButtonAction :random $ fn (n)
                  fn-type $ Fn Number $ -> recollect.app.updater/Op
                  recollect.app.updater/Op :lit-0 n
                space-x 8
                render-button "|Change lit-1" $ ButtonAction :random $ fn (n)
                  fn-type $ Fn Number $ -> recollect.app.updater/Op
                  recollect.app.updater/Op :lit-1 n
              div
                {} $ :style style-line
                render-button "|Change map-0" $ ButtonAction :random $ fn (n)
                  fn-type $ Fn Number $ -> recollect.app.updater/Op
                  recollect.app.updater/Op :map-0 n
                space-x 8
                render-button "|Remove map-0" $ ButtonAction :direct $ recollect.app.updater/Op :map-0-rm
              div
                {} $ :style style-line
                render-button "|Change vec-0" $ ButtonAction :random $ fn (n)
                  fn-type $ Fn Number $ -> recollect.app.updater/Op
                  recollect.app.updater/Op :vec-0 n
                space-x 8
                render-button "|Remove vec-0" $ ButtonAction :direct $ recollect.app.updater/Op :vec-0-rm
              div
                {} $ :style style-line
                render-button "|Change vec-0" $ ButtonAction :random $ fn (n)
                  fn-type $ Fn Number $ -> recollect.app.updater/Op
                  recollect.app.updater/Op :vec-0 n
                space-x 8
                render-button "|Change vec-0 remove" $ ButtonAction :direct $ recollect.app.updater/Op :vec-0-rm
              div
                {} $ :style style-line
                render-button "|Change set-0" $ ButtonAction :random $ fn (n)
                  fn-type $ Fn Number $ -> recollect.app.updater/Op
                  recollect.app.updater/Op :set-0 n
                space-x 8
                render-button "|Change set-0 remove" $ ButtonAction :direct $ recollect.app.updater/Op :set-0-rm
              div
                {} $ :style style-line
                render-button "|Change date" $ ButtonAction :direct $ recollect.app.updater/Op :date
              div
                {} $ :style style-line
                render-button "|Change types" $ ButtonAction :random $ fn (n)
                  fn-type $ Fn Number $ -> recollect.app.updater/Op
                  recollect.app.updater/Op :types n
          :schema $ quote $ Fn (-> respo.schema/Component)
        'on-click $ %{} 'CodeEntry
          :code $ quote $ defn on-click (action)
            fn (e dispatch!)
              fn-type $ Fn respo.schema/RespoEvent
                Fn recollect.app.updater/Op $ -> Unit
                -> Unit
                :features :js-ffi
              match action
                (:direct op) (dispatch! op)
                (:random make-op)
                  dispatch! $ make-op $ round
                    * 100 $ js-ffi.contract/expect-number |Math.random $ js/Math.random
          :schema $ quote $ Fn ButtonAction
            -> $ Fn respo.schema/RespoEvent
              Fn recollect.app.updater/Op $ -> Unit
              -> Unit
              :features :js-ffi
            :features :js-ffi
        'render-button $ %{} 'CodeEntry
          :code $ quote $ defn render-button (title op)
            div $ {} (:style ui/button) (:inner-text title)
              :on-click $ on-click op
          :schema $ quote $ Fn String ButtonAction (-> respo.schema/Element) (:features :js-ffi)
        'style-line $ %{} 'CodeEntry
          :code $ quote $ def style-line
            {} $ :height |40px
          :schema $ quote $ Map Tag String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns recollect.app.comp.panel $ :require
          hsl.core :refer $ hsl
          respo-ui.core :as ui
          respo.core :refer $ defcomp <> span div
          respo.comp.space :refer $ space-x
    'recollect.app.config $ %{} 'FileEntry
      :defs $ {}
        'dev? $ %{} 'CodeEntry
          :code $ quote $ def dev? true
          :schema $ quote Bool
        'site $ %{} 'CodeEntry
          :code $ quote $ def site
            {} (:dev-ui |http://localhost:8100/main-fonts.css) (:release-ui |http://cdn.tiye.me/favored-fonts/main-fonts.css) (:cdn-url |http://cdn.tiye.me/recollect/) (:cdn-folder |tiye.me:cdn/recollect) (:title |Recollect) (:icon |http://cdn.tiye.me/logo/cirru.png) (:storage-key |recollect) (:upload-folder |tiye.me:repo/Cumulo/recollect/)
          :schema $ quote $ Map Tag String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns recollect.app.config
    'recollect.app.main $ %{} 'FileEntry
      :defs $ {}
        '*client-twig $ %{} 'CodeEntry
          :doc "|Client-side TwigVal synchronized via diff-twig-val and patch-twig-val"
          :code $ quote $ defref *client-twig
            demo-store->twig-val $ initial-store
          :schema $ quote $ Ref TwigVal
        '*data-twig $ %{} 'CodeEntry (:doc "|Latest projected TwigVal snapshot")
          :code $ quote $ defref *data-twig
            assert-type None $ Option TwigVal
          :schema $ quote $ Ref (Option TwigVal)
        '*store $ %{} 'CodeEntry (:doc "|Demo application store reference")
          :code $ quote $ defref *store (initial-store)
          :schema $ quote $ Ref DemoStore
        'dispatch! $ %{} 'CodeEntry (:doc "|Apply Op to demo store and sync client TwigVal")
          :code $ quote $ defn dispatch! (op)
            reset! *store $ updater @*store op
            render-data-twig!
            , &unit
          :schema $ quote $ Fn Op (-> Unit) (:features :io :js-ffi :state)
        'hud-notify! $ %{} 'CodeEntry (:doc "|Typed wrapper around bottom-tip default export")
          :code $ quote $ defn hud-notify! (kind msg)
            let
                notify! $ js-cast hud! $ Fn String String (-> Unit) (:features :js-ffi)
              notify! kind msg
              , &unit
          :schema $ quote $ Fn String String (-> Unit) (:features :js-ffi)
        'main! $ %{} 'CodeEntry (:doc "|Browser demo entry point")
          :code $ quote $ defn main! ()
            println "|Running mode:" $ if config/dev? |dev |release
            if
              .some? $ browser/query-selector |meta.respo-ssr
              render-app! realize-ssr!
            render-app! render!
            println "|app started!"
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'reload! $ %{} 'CodeEntry (:doc "|Hot-reload entry point")
          :code $ quote $ defn reload! ()
            if (js-nullish? build-errors)
              do (clear-cache!) (render-app! render!) (hud-notify! |ok~ |Ok)
              hud-notify! |error $ str build-errors
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry (:doc "|Render demo app into .app mount target")
          :code $ quote $ defn render-app! (renderer)
            match (browser/query-selector |.app)
              (:some mount-target)
                renderer (js-cast mount-target respo.dom/DomElement) (comp-container @*data-twig @*client-twig) dispatch!
              (:none) &unit
            , &unit
          :schema $ quote $ Fn
            Fn respo.dom/DomElement respo.schema/Component
              Fn Op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :js-ffi :state
            -> Unit
            :features :io :js-ffi :state
        'render-data-twig! $ %{} 'CodeEntry
          :doc "|Diff projected TwigVal and patch client-side TwigVal"
          :code $ quote $ defn render-data-twig! ()
            let
                next-twig $ demo-store->twig-val @*store
                prev-twig $ .unwrap-or @*data-twig next-twig
                changes $ diff-twig-val prev-twig next-twig
              reset! *data-twig $ Some next-twig
              reset! *client-twig $ patch-twig-val @*client-twig changes
              render-app! render!
              , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns recollect.app.main $ :require
          respo.core :refer $ render! clear-cache! realize-ssr!
          recollect.app.comp.container :refer $ comp-container
          recollect.edn-diff :refer $ TwigVal TwigKey TwigEntry TwigChange TwigPatchError twig-entry-tag twig-val= diff-twig-val format-patch-frame parse-patch-frame try-patch-twig-val patch-twig-val
          recollect.app.updater :refer $ DemoStore Op initial-store demo-store->twig-val updater
          recollect.app.config :as config
          |./calcit.build-errors.mjs :default build-errors
          |bottom-tip :default hud!
          js-ffi.browser :as browser
    'recollect.app.updater $ %{} 'FileEntry
      :defs $ {}
        'DemoStore $ %{} 'CodeEntry (:doc "|Closed RefSafe store for the Recollect demo app")
          :code $ quote $ defstruct DemoStore (:lit-0 Number) (:lit-1 Number)
            :map-0 $ Map Tag Number
            :vec-0 $ List Number
            :set-0 $ List Number
            :month Number
            :kind-num Number
            :impls ToTwigVal
          :schema $ quote StructDef
        'DemoStore-ToTwigVal $ %{} 'CodeEntry (:doc "|ToTwigVal projection for DemoStore")
          :code $ quote $ defimpl DemoStore ToTwigVal
            .to-twig-val $ fn (store)
              twig-fields $ []
                twig-field :lit-0 $ TwigVal :number $ :lit-0 store
                twig-field :lit-1 $ TwigVal :number $ :lit-1 store
                twig-field :map-0 $ twig-tag-num-map $ :map-0 store
                twig-field :vec-0 $ twig-num-list $ :vec-0 store
                twig-field :set-0 $ twig-num-list $ :set-0 store
                twig-field :month $ TwigVal :number $ :month store
                twig-field :kind-num $ TwigVal :number $ :kind-num store
          :schema $ quote Impl
        'Op $ %{} 'CodeEntry
          :doc "|Dispatch Op of the demo app, bound to the :dispatch-op type slot."
          :code $ quote $ defenum Op
            :states (List respo.schema/CoordKey) respo.schema/StateValue
            :lit-0 Number
            :lit-1 Number
            :map-0 Number
            :map-0-rm
            :vec-0 Number
            :vec-0-rm
            :set-0 Number
            :set-0-rm
            :date
            :types Number
          :schema $ quote EnumDef
        'demo-store->twig-val $ %{} 'CodeEntry
          :doc "|Project closed DemoStore into a closed TwigVal tree for diffing and syncing"
          :code $ quote $ defn demo-store->twig-val (store) (.to-twig-val store)
          :schema $ quote $ Fn DemoStore (-> TwigVal)
        'initial-store $ %{} 'CodeEntry (:doc "|Construct the initial closed DemoStore")
          :code $ quote $ defn initial-store ()
            DemoStore :lit-0 0 :lit-1 0 :map-0
              assert-type
                {} $ :x 1
                Map Tag Number
              , :vec-0
                assert-type ([] 1 2) (List Number)
                , :set-0
                  assert-type ([] 1 2) (List Number)
                  , :month 1 :kind-num 0
          :schema $ quote $ Fn (-> DemoStore)
        'updater $ %{} 'CodeEntry
          :doc "|Pure closed state updater for the Recollect demo app"
          :code $ quote $ defn updater (store op)
            match op
              (:states _cursor _s) store
              (:lit-0 d)
                struct-with store $ :lit-0 d
              (:lit-1 d)
                struct-with store $ :lit-1 d
              (:map-0 d)
                struct-with store $ :map-0 $ .assoc (:map-0 store) :y d
              (:map-0-rm)
                struct-with store $ :map-0 $ .dissoc (:map-0 store) :y
              (:vec-0 d)
                struct-with store $ :vec-0 $ conj (:vec-0 store) d
              (:vec-0-rm)
                let
                    xs $ :vec-0 store
                    len $ &list:count xs
                  struct-with store $ :vec-0 $ if (&> len 0)
                    &list:slice xs 0 $ &- len 1
                    , xs
              (:set-0 d)
                let
                    xs $ :set-0 store
                  if (.includes? xs d) store $ struct-with store $ :set-0 (conj xs d)
              (:set-0-rm)
                let
                    xs $ :set-0 store
                    len $ &list:count xs
                  struct-with store $ :set-0 $ if (&> len 0)
                    &list:slice xs 0 $ &- len 1
                    , xs
              (:date)
                struct-with store $ :month $ &+ (:month store) 1
              (:types d)
                struct-with store $ :kind-num d
          :schema $ quote $ Fn DemoStore Op (-> DemoStore)
          :tests $ [] $ %{} 'TestEntry (:name |updates-closed-demo-store-fields)
            :code $ quote $ let
                s0 $ initial-store
                s1 $ updater s0 $ Op :lit-0 42
                s2 $ updater s1 $ Op :map-0 9
                s3 $ updater s2 $ Op :vec-0 3
                s4 $ updater s3 $ Op :date
              assert= 42 $ :lit-0 s4
              assert= (Some 9)
                get (:map-0 s4) :y
              assert= ([] 1 2 3) (:vec-0 s4)
              assert= 2 $ :month s4
            :tags $ #{} :unit
      :ns $ %{} 'NsEntry $ :code
        quote $ ns recollect.app.updater $ :require
          recollect.edn-diff :refer $ TwigVal ToTwigVal twig-field twig-fields twig-num-list twig-tag-num-map
    'recollect.edn-diff $ %{} 'FileEntry
      :defs $ {}
        'EdnTwig $ %{} 'CodeEntry
          :doc "|Nominal wrapper equipping a closed EdnValue with ToTwigVal"
          :code $ quote $ defstruct EdnTwig (:value EdnValue) (:impls ToTwigVal)
          :schema $ quote StructDef
        'EdnTwig-ToTwigVal $ %{} 'CodeEntry
          :doc "|ToTwigVal implementation for EdnTwig via pure closed match on EdnValue"
          :code $ quote $ defimpl EdnTwig ToTwigVal
            .to-twig-val $ fn (self)
              edn-value->twig-val $ :value self
          :schema $ quote Impl
        'ToTwigKey $ %{} 'CodeEntry
          :doc "|Closed static-core trait for projecting a nominal key into a TwigKey"
          :code $ quote $ deftrait ToTwigKey
            .to-twig-key $ Fn Self $ -> recollect.edn-diff/TwigKey
          :schema $ quote Trait
        'ToTwigVal $ %{} 'CodeEntry
          :doc "|Closed static-core trait for projecting a nominal value into a TwigVal"
          :code $ quote $ deftrait ToTwigVal
            .to-twig-val $ Fn Self $ -> recollect.edn-diff/TwigVal
          :schema $ quote Trait
        'TwigChange $ %{} 'CodeEntry
          :doc "|Closed incremental diff operation targeting recollect wire patches"
          :code $ quote $ defenum TwigChange (:replace recollect.edn-diff/TwigVal) (:assoc recollect.edn-diff/TwigKey recollect.edn-diff/TwigVal)
            :map-splice (List recollect.edn-diff/TwigKey) (List recollect.edn-diff/TwigEntry)
            :update recollect.edn-diff/TwigKey recollect.edn-diff/TwigChange
            :vec-append $ List recollect.edn-diff/TwigVal
            :vec-drop Number
          :schema $ quote EnumDef
        'TwigEntry $ %{} 'CodeEntry (:doc "|Key-value pair inside a closed TwigVal map")
          :code $ quote $ defstruct TwigEntry (:key recollect.edn-diff/TwigKey) (:val recollect.edn-diff/TwigVal)
          :schema $ quote StructDef
        'TwigKey $ %{} 'CodeEntry
          :doc "|Closed map key representation for recollect.edn-diff"
          :code $ quote $ defenum TwigKey (:tag String) (:string String) (:number Number) (:impls ToTwigKey ToTwigVal)
          :schema $ quote EnumDef
        'TwigKey-ToTwigKey $ %{} 'CodeEntry (:doc "|Identity ToTwigKey implementation for TwigKey")
          :code $ quote $ defimpl TwigKey ToTwigKey
            .to-twig-key $ fn (self) self
          :schema $ quote Impl
        'TwigKey-ToTwigVal $ %{} 'CodeEntry
          :doc "|ToTwigVal implementation projecting TwigKey into scalar TwigVal"
          :code $ quote $ defimpl TwigKey ToTwigVal (.to-twig-val twig-key->twig-val)
          :schema $ quote Impl
        'TwigPatchError $ %{} 'CodeEntry
          :doc "|Structured closed patch error for try-patch-twig-val"
          :code $ quote $ defenum TwigPatchError (:type-mismatch String String) (:missing-key recollect.edn-diff/TwigKey) (:invalid-index Number Number) (:invalid-drop Number Number)
          :schema $ quote EnumDef
        'TwigVal $ %{} 'CodeEntry
          :doc "|Closed structural tree value for WASM-compatible diffing and patch formatting"
          :code $ quote $ defenum TwigVal (:nil) (:bool Bool) (:number Number) (:string String) (:tag String)
            :list $ List recollect.edn-diff/TwigVal
            :map $ List recollect.edn-diff/TwigEntry
            :impls ToTwigVal
          :schema $ quote EnumDef
        'TwigVal-ToTwigVal $ %{} 'CodeEntry (:doc "|Identity ToTwigVal implementation for TwigVal")
          :code $ quote $ defimpl TwigVal ToTwigVal
            .to-twig-val $ fn (self) self
          :schema $ quote Impl
        'bool->twig-val $ %{} 'CodeEntry (:doc "|Convert Bool into TwigVal :bool")
          :code $ quote $ defn bool->twig-val (b) (TwigVal :bool b)
          :schema $ quote $ Fn Bool (-> TwigVal)
        'collect-added-entries $ %{} 'CodeEntry
          :doc "|Collect entries present in new-entries whose key is absent in old-entries"
          :code $ quote $ defn collect-added-entries (old-entries new-entries idx total acc)
            if (&>= idx total) acc $ let
                e $ &list:nth new-entries idx
                next-acc $ if
                  twig-map-has? old-entries $ :key e
                  , acc $ append acc e
              recur old-entries new-entries (&+ idx 1) total next-acc
          :schema $ quote $ Fn (List TwigEntry) (List TwigEntry) Number Number (List TwigEntry)
            -> $ List TwigEntry
        'collect-removed-keys $ %{} 'CodeEntry
          :doc "|Collect keys present in old-entries that are absent in new-entries"
          :code $ quote $ defn collect-removed-keys (old-entries new-entries idx total acc)
            if (&>= idx total) acc $ let
                e $ &list:nth old-entries idx
                k $ :key e
                next-acc $ if (twig-map-has? new-entries k) acc $ append acc k
              recur old-entries new-entries (&+ idx 1) total next-acc
          :schema $ quote $ Fn (List TwigEntry) (List TwigEntry) Number Number (List TwigKey)
            -> $ List TwigKey
        'collect-updated-changes $ %{} 'CodeEntry
          :doc "|Collect recursive :update changes for keys present in both maps with differing values"
          :code $ quote $ defn collect-updated-changes (old-entries new-entries idx total acc)
            if (&>= idx total) acc $ let
                e $ &list:nth new-entries idx
                k $ :key e
                new-v $ :val e
                next-acc $ match (twig-map-find old-entries k)
                  (:none) acc
                  (:some old-v)
                    if (twig-val= old-v new-v) acc $ wrap-key-updates k (diff-twig-val old-v new-v) 0 acc
              recur old-entries new-entries (&+ idx 1) total next-acc
          :schema $ quote $ Fn (List TwigEntry) (List TwigEntry) Number Number (List TwigChange)
            -> $ List TwigChange
        'diff-client-twig $ %{} 'CodeEntry
          :doc "|Diff previous TwigVal option against next TwigVal and emit :patch ws-edn frame when changed"
          :code $ quote $ defn diff-client-twig (prev? next-view)
            let
                changes $ match prev?
                  (:none)
                    [] $ TwigChange :replace next-view
                  (:some prev-view) (diff-twig-val prev-view next-view)
              if
                &= 0 $ &list:count changes
                , None $ Some $ format-patch-frame changes
          :schema $ quote $ Fn (Option TwigVal) TwigVal
            -> $ Option String
          :tests $ [] $ %{} 'TestEntry (:name |cases)
            :code $ quote $ let
                a $ TwigVal :number 1
                b $ TwigVal :number 2
              assert=
                diff-client-twig (Some a) a
                , None
              assert= (diff-client-twig None a)
                Some $ format-patch-frame $ [] (TwigChange :replace a)
              assert=
                diff-client-twig (Some a) b
                Some $ format-patch-frame $ [] (TwigChange :replace b)
        'diff-list-elements $ %{} 'CodeEntry
          :doc "|Emit index-addressed :update changes for equal-length TwigVal lists"
          :code $ quote $ defn diff-list-elements (old-items new-items idx total acc)
            if (&>= idx total) acc $ let
                ov $ &list:nth old-items idx
                nv $ &list:nth new-items idx
                next-acc $ if (twig-val= ov nv) acc $ wrap-key-updates (TwigKey :number idx) (diff-twig-val ov nv) 0 acc
              recur old-items new-items (&+ idx 1) total next-acc
          :schema $ quote $ Fn (List TwigVal) (List TwigVal) Number Number (List TwigChange)
            -> $ List TwigChange
        'diff-twig-list $ %{} 'CodeEntry
          :doc "|Diff two TwigVal :list sequences using :vec-append, :vec-drop, indexed :update, or :replace"
          :code $ quote $ defn diff-twig-list (old-items new-items)
            let
                old-len $ &list:count old-items
                new-len $ &list:count new-items
              cond
                  and (&< old-len new-len) (list-prefix-eq? old-items new-items 0 old-len)
                  [] $ TwigChange :vec-append $ &list:slice new-items old-len new-len
                (and (&> old-len new-len) (list-prefix-eq? new-items old-items 0 new-len))
                  [] $ TwigChange :vec-drop new-len
                (&= old-len new-len)
                  diff-list-elements old-items new-items 0 old-len $ []
                true $ [] $ TwigChange :replace (TwigVal :list new-items)
          :schema $ quote $ Fn (List TwigVal) (List TwigVal)
            -> $ List TwigChange
        'diff-twig-map $ %{} 'CodeEntry
          :doc "|Diff two TwigVal :map entry lists into :assoc, :map-splice, and recursive :update operations"
          :code $ quote $ defn diff-twig-map (old-entries new-entries)
            let
                removed $ collect-removed-keys old-entries new-entries 0 (&list:count old-entries) ([])
                added $ collect-added-entries old-entries new-entries 0 (&list:count new-entries) ([])
                updates $ collect-updated-changes old-entries new-entries 0 (&list:count new-entries) ([])
                rem-n $ &list:count removed
                add-n $ &list:count added
                base-ops $ if
                  or (&> rem-n 0) (&> add-n 1)
                  [] $ TwigChange :map-splice removed added
                  if (&= add-n 1)
                    let
                        e0 $ &list:nth added 0
                      [] $ TwigChange :assoc (:key e0) (:val e0)
                    []
              concat base-ops updates
          :schema $ quote $ Fn (List TwigEntry) (List TwigEntry)
            -> $ List TwigChange
        'diff-twig-val $ %{} 'CodeEntry
          :doc "|Pure closed-type structural diff between two TwigVal trees returning List TwigChange"
          :code $ quote $ defn diff-twig-val (old-val new-val)
            if (twig-val= old-val new-val) ([])
              match old-val
                (:map old-entries)
                  match new-val
                    (:map new-entries) (diff-twig-map old-entries new-entries)
                    _ $ [] $ TwigChange :replace new-val
                (:list old-items)
                  match new-val
                    (:list new-items) (diff-twig-list old-items new-items)
                    _ $ [] $ TwigChange :replace new-val
                _ $ [] $ TwigChange :replace new-val
          :schema $ quote $ Fn TwigVal TwigVal
            -> $ List TwigChange
          :tests $ [] $ %{} 'TestEntry (:name |closed-map-list-and-scalar-diffs)
            :code $ quote $ let
                a $ TwigVal :map $ []
                  twig-entry-tag |count $ TwigVal :number 1
                  twig-entry-tag |items $ TwigVal :list $ [] (TwigVal :string |one)
                  twig-entry-tag |drop-me $ TwigVal :bool true
                b $ TwigVal :map $ []
                  twig-entry-tag |count $ TwigVal :number 2
                  twig-entry-tag |items $ TwigVal :list $ [] (TwigVal :string |one) (TwigVal :string |two)
                  twig-entry-tag |added $ TwigVal :tag |ready
                same $ diff-twig-val a a
                changes $ diff-twig-val a b
              assert= 0 $ &list:count same
              assert= 3 $ &list:count changes
            :tags $ #{} :unit
        'edn->twig-change $ %{} 'CodeEntry
          :doc "|Decode a closed EdnValue wire node into a TwigChange"
          :code $ quote $ defn edn->twig-change (node)
            match node
              (:list items)
                let
                    len $ &list:count items
                  if (&< len 2)
                    Result :err "|TwigChange requires at least a tag and 1 payload"
                    match (&list:nth items 0)
                      (:tag op-name)
                        cond
                            &= op-name |replace
                            if (&= len 2)
                              match
                                edn->twig-val $ &list:nth items 1
                                (:ok v)
                                  Result :ok $ TwigChange :replace v
                                (:err msg) (Result :err msg)
                              Result :err "|replace op expects 1 payload"
                          (&= op-name |assoc)
                            if (&= len 3)
                              match
                                edn->twig-key $ &list:nth items 1
                                (:err msg) (Result :err msg)
                                (:ok k)
                                  match
                                    edn->twig-val $ &list:nth items 2
                                    (:err msg) (Result :err msg)
                                    (:ok v)
                                      Result :ok $ TwigChange :assoc k v
                              Result :err "|assoc op expects 2 payloads"
                          (&= op-name |map-splice)
                            if (&= len 3)
                              match (&list:nth items 1)
                                (:set rem-set)
                                  match (&list:nth items 2)
                                    (:map add-map)
                                      let
                                          rem-list $ .to-list rem-set
                                          add-pairs $ map-entries add-map
                                        match
                                          edn-set->twig-keys rem-list 0 (&list:count rem-list) ([])
                                          (:err msg) (Result :err msg)
                                          (:ok rem-keys)
                                            match
                                              edn-map-entries->twig-entries add-pairs 0 (&list:count add-pairs) ([])
                                              (:err msg) (Result :err msg)
                                              (:ok add-entries)
                                                Result :ok $ TwigChange :map-splice rem-keys add-entries
                                    _ $ Result :err "|map-splice expects a map as 2nd payload"
                                _ $ Result :err "|map-splice expects a set as 1st payload"
                              Result :err "|map-splice op expects 2 payloads"
                          (&= op-name |update)
                            if (&= len 3)
                              match
                                edn->twig-key $ &list:nth items 1
                                (:err msg) (Result :err msg)
                                (:ok k)
                                  match
                                    edn->twig-change $ &list:nth items 2
                                    (:err msg) (Result :err msg)
                                    (:ok sub-ch)
                                      Result :ok $ TwigChange :update k sub-ch
                              Result :err "|update op expects 2 payloads"
                          (&= op-name |vec-append)
                            if (&= len 2)
                              match (&list:nth items 1)
                                (:list xs)
                                  match
                                    edn-list->twig-vals xs 0 (&list:count xs) ([])
                                    (:ok vals)
                                      Result :ok $ TwigChange :vec-append vals
                                    (:err msg) (Result :err msg)
                                _ $ Result :err "|vec-append expects a list payload"
                              Result :err "|vec-append op expects 1 payload"
                          (&= op-name |vec-drop)
                            if (&= len 2)
                              match (&list:nth items 1)
                                (:number n)
                                  Result :ok $ TwigChange :vec-drop n
                                _ $ Result :err "|vec-drop expects a number payload"
                              Result :err "|vec-drop op expects 1 payload"
                          true $ Result :err $ str "|Unknown TwigChange op: :" op-name
                      _ $ Result :err "|TwigChange op head must be a tag"
              _ $ Result :err "|TwigChange must be an EdnValue :list"
          :schema $ quote $ Fn EdnValue
            -> $ Result TwigChange String
        'edn->twig-changes $ %{} 'CodeEntry
          :doc "|Decode a list of EdnValue wire ops into List TwigChange"
          :code $ quote $ defn edn->twig-changes (xs)
            edn->twig-changes-loop xs 0 (&list:count xs) ([])
          :schema $ quote $ Fn (List EdnValue)
            -> $ Result (List TwigChange) String
        'edn->twig-changes-loop $ %{} 'CodeEntry
          :doc "|Indexed loop decoding List EdnValue into List TwigChange"
          :code $ quote $ defn edn->twig-changes-loop (xs idx len acc)
            if (&>= idx len) (Result :ok acc)
              match
                edn->twig-change $ &list:nth xs idx
                (:ok ch)
                  recur xs (&+ idx 1) len $ conj acc ch
                (:err msg) (Result :err msg)
          :schema $ quote $ Fn (List EdnValue) Number Number (List TwigChange)
            -> $ Result (List TwigChange) String
        'edn->twig-key $ %{} 'CodeEntry (:doc "|Decode a closed EdnValue into a TwigKey")
          :code $ quote $ defn edn->twig-key (v)
            match v
              (:tag name)
                Result :ok $ TwigKey :tag name
              (:string s)
                Result :ok $ TwigKey :string s
              (:number n)
                Result :ok $ TwigKey :number n
              _ $ Result :err "|Expected tag, string, or number key in EdnValue"
          :schema $ quote $ Fn EdnValue
            -> $ Result TwigKey String
        'edn->twig-val $ %{} 'CodeEntry
          :doc "|Decode a closed EdnValue into a TwigVal using exhaustive pattern matching"
          :code $ quote $ defn edn->twig-val (v)
            match v
              (:nil)
                Result :ok $ TwigVal :nil
              (:bool b)
                Result :ok $ TwigVal :bool b
              (:number n)
                Result :ok $ TwigVal :number n
              (:string s)
                Result :ok $ TwigVal :string s
              (:tag t)
                Result :ok $ TwigVal :tag t
              (:symbol s)
                Result :ok $ TwigVal :string s
              (:list xs)
                match
                  edn-list->twig-vals xs 0 (&list:count xs) ([])
                  (:ok vals)
                    Result :ok $ TwigVal :list vals
                  (:err msg) (Result :err msg)
              (:set xs)
                let
                    items $ .to-list xs
                  match
                    edn-list->twig-vals items 0 (&list:count items) ([])
                    (:ok vals)
                      Result :ok $ TwigVal :list vals
                    (:err msg) (Result :err msg)
              (:map m)
                let
                    pairs $ map-entries m
                  match
                    edn-map-entries->twig-entries pairs 0 (&list:count pairs) ([])
                    (:ok entries)
                      Result :ok $ TwigVal :map entries
                    (:err msg) (Result :err msg)
          :schema $ quote $ Fn EdnValue
            -> $ Result TwigVal String
        'edn-list->twig-vals $ %{} 'CodeEntry
          :doc "|Decode a list of EdnValue elements into List TwigVal"
          :code $ quote $ defn edn-list->twig-vals (xs idx len acc)
            if (&>= idx len) (Result :ok acc)
              match
                edn->twig-val $ &list:nth xs idx
                (:ok v)
                  recur xs (&+ idx 1) len $ conj acc v
                (:err msg) (Result :err msg)
          :schema $ quote $ Fn (List EdnValue) Number Number (List TwigVal)
            -> $ Result (List TwigVal) String
        'edn-list->twig-vals-total $ %{} 'CodeEntry
          :doc "|Indexed loop converting List EdnValue into List TwigVal infallibly"
          :code $ quote $ defn edn-list->twig-vals-total (xs idx len acc)
            if (&>= idx len) acc $ recur xs (&+ idx 1) len $ conj acc
              edn-value->twig-val $ &list:nth xs idx
          :schema $ quote $ Fn (List EdnValue) Number Number (List TwigVal)
            -> $ List TwigVal
        'edn-map-entries->twig-entries $ %{} 'CodeEntry (:doc "|Decode EdnValue map entries into List TwigEntry")
          :code $ quote $ defn edn-map-entries->twig-entries (pairs idx len acc)
            if (&>= idx len) (Result :ok acc)
              let
                  entry $ &list:nth pairs idx
                  ek $ :key entry
                  ev $ :value entry
                match (edn->twig-key ek)
                  (:err msg) (Result :err msg)
                  (:ok tk)
                    match (edn->twig-val ev)
                      (:err msg) (Result :err msg)
                      (:ok tv)
                        recur pairs (&+ idx 1) len $ conj acc $ TwigEntry :key tk :val tv
          :schema $ quote $ Fn
            List $ MapEntry EdnValue EdnValue
            , Number Number (List TwigEntry)
              -> $ Result (List TwigEntry) String
        'edn-map-entries->twig-entries-total $ %{} 'CodeEntry
          :doc "|Indexed loop converting EdnValue map entries into List TwigEntry infallibly"
          :code $ quote $ defn edn-map-entries->twig-entries-total (pairs idx len acc)
            if (&>= idx len) acc $ let
                entry $ &list:nth pairs idx
                tk $ unique-twig-key acc $ edn-value->twig-key (:key entry)
                tv $ edn-value->twig-val $ :value entry
              recur pairs (&+ idx 1) len $ conj acc $ TwigEntry :key tk :val tv
          :schema $ quote $ Fn
            List $ MapEntry EdnValue EdnValue
            , Number Number (List TwigEntry)
              -> $ List TwigEntry
        'edn-set->twig-keys $ %{} 'CodeEntry
          :doc "|Decode a list of EdnValue keys into List TwigKey"
          :code $ quote $ defn edn-set->twig-keys (items idx len acc)
            if (&>= idx len) (Result :ok acc)
              match
                edn->twig-key $ &list:nth items idx
                (:ok k)
                  recur items (&+ idx 1) len $ conj acc k
                (:err msg) (Result :err msg)
          :schema $ quote $ Fn (List EdnValue) Number Number (List TwigKey)
            -> $ Result (List TwigKey) String
        'edn-value->twig-key $ %{} 'CodeEntry
          :doc "|Total closed conversion from EdnValue into TwigKey without runtime predicates"
          :code $ quote $ defn edn-value->twig-key (k)
            match k
              (:tag name) (TwigKey :tag name)
              (:string s) (TwigKey :string s)
              (:number n) (TwigKey :number n)
              (:symbol s) (TwigKey :string s)
              (:nil) (TwigKey :string |nil)
              (:bool b)
                TwigKey :string $ if b |true |false
              (:list _)
                TwigKey :string $ edn:format k
              (:set _)
                TwigKey :string $ edn:format k
              (:map _)
                TwigKey :string $ edn:format k
          :schema $ quote $ Fn EdnValue (-> TwigKey)
        'edn-value->twig-val $ %{} 'CodeEntry
          :doc "|Total closed conversion from EdnValue into TwigVal using pure pattern matching"
          :code $ quote $ defn edn-value->twig-val (v)
            match v
              (:nil) (TwigVal :nil)
              (:bool b) (TwigVal :bool b)
              (:number n) (TwigVal :number n)
              (:string s) (TwigVal :string s)
              (:tag t) (TwigVal :tag t)
              (:symbol s) (TwigVal :string s)
              (:list xs)
                TwigVal :list $ edn-list->twig-vals-total xs 0 (&list:count xs) ([])
              (:set xs)
                let
                    items $ .to-list xs
                  TwigVal :list $ edn-list->twig-vals-total items 0 (&list:count items) ([])
              (:map m)
                let
                    pairs $ map-entries m
                  TwigVal :map $ edn-map-entries->twig-entries-total pairs 0 (&list:count pairs) ([])
          :schema $ quote $ Fn EdnValue (-> TwigVal)
          :tests $ [] $ %{} 'TestEntry (:name |closed-edn-and-edntwig-conversion)
            :code $ quote $ let
                sample $ EdnValue :map $ {}
                    EdnValue :tag |sym
                    EdnValue :symbol |demo-sym
                  (EdnValue :tag |items)
                    EdnValue :set $ #{} $ EdnValue :number 4
                  (EdnValue :string |k) (EdnValue :bool true)
                  (EdnValue :number 1) (EdnValue :nil)
                decoded $ .unwrap $ edn->twig-val sample
                total $ edn-value->twig-val sample
                wrapped $ .to-twig-val $ EdnTwig :value sample
                non-scalar-key-edn $ EdnValue :map $ {}
                    EdnValue :bool true
                    EdnValue :string |flag-key
                colliding-edn $ EdnValue :map $ {}
                    EdnValue :bool true
                    EdnValue :string |from-bool
                  (EdnValue :string |true) (EdnValue :string |from-str)
                colliding-twig $ edn-value->twig-val colliding-edn
                empty-map $ TwigVal :map $ []
                colliding-patched $ patch-twig-val empty-map $ diff-twig-val empty-map colliding-twig
              assert= true $ twig-val= decoded total
              assert= true $ twig-val= total wrapped
              assert= true $ .err? $ edn->twig-val non-scalar-key-edn
              assert= true $ twig-val= (edn-value->twig-val non-scalar-key-edn)
                TwigVal :map $ [] $ twig-entry-str |true (TwigVal :string |flag-key)
              assert= true $ twig-val= colliding-twig $ .unwrap
                parse-twig-val $ format-twig-val colliding-twig
              assert= true $ twig-val= colliding-twig colliding-patched
            :tags $ #{} :unit
        'fmt-change-list $ %{} 'CodeEntry
          :doc "|Format List TwigChange into Cirru EDN expression strings"
          :code $ quote $ defn fmt-change-list (xs idx total acc)
            if (&>= idx total) acc $ recur xs (&+ idx 1) total $ append acc
              fmt-twig-change $ &list:nth xs idx
          :schema $ quote $ Fn (List TwigChange) Number Number (List String)
            -> $ List String
        'fmt-edn-num $ %{} 'CodeEntry (:doc "|Format Number into Cirru EDN scalar token")
          :code $ quote $ defn fmt-edn-num (n)
            strip-edn-wrapper $ format-cirru-edn n true
          :schema $ quote $ Fn Number (-> String)
        'fmt-edn-str $ %{} 'CodeEntry (:doc "|Format String into Cirru EDN string token")
          :code $ quote $ defn fmt-edn-str (s)
            strip-edn-wrapper $ format-cirru-edn s true
          :schema $ quote $ Fn String (-> String)
        'fmt-edn-tag $ %{} 'CodeEntry
          :doc "|Format Tag payload string into a valid single-token Cirru EDN keyword"
          :code $ quote $ defn fmt-edn-tag (t)
            let
                s $ fmt-edn-str t
                n $ &str:count s
              if
                and (&>= n 2)
                  and
                    &= 34 $ get-char-code $ &str:slice s 0 1
                    &= 124 $ get-char-code $ &str:slice s 1 2
                &str:concat (&str:slice s 0 1)
                  &str:concat |: $ &str:slice s 2 n
                if
                  and (&>= n 1)
                    &= 124 $ get-char-code $ &str:slice s 0 1
                  &str:concat |: $ &str:slice s 1 n
                  &str:concat |: t
          :schema $ quote $ Fn String (-> String)
        'fmt-entry-list $ %{} 'CodeEntry
          :doc "|Format List TwigEntry into (key val) pair expressions"
          :code $ quote $ defn fmt-entry-list (xs idx total acc)
            if (&>= idx total) acc $ let
                e $ &list:nth xs idx
                pair-str $ &str:concat "|(" $ &str:concat
                  fmt-twig-key $ :key e
                  &str:concat "| " $ &str:concat
                    fmt-twig-val $ :val e
                    , "|)"
              recur xs (&+ idx 1) total $ append acc pair-str
          :schema $ quote $ Fn (List TwigEntry) Number Number (List String)
            -> $ List String
        'fmt-key-list $ %{} 'CodeEntry (:doc "|Format List TwigKey into Cirru EDN tokens")
          :code $ quote $ defn fmt-key-list (xs idx total acc)
            if (&>= idx total) acc $ recur xs (&+ idx 1) total $ append acc
              fmt-twig-key $ &list:nth xs idx
          :schema $ quote $ Fn (List TwigKey) Number Number (List String)
            -> $ List String
        'fmt-twig-change $ %{} 'CodeEntry
          :doc "|Format a single TwigChange into closed EdnValue-compatible Cirru EDN wire syntax"
          :code $ quote $ defn fmt-twig-change (ch)
            match ch
              (:replace v)
                &str:concat "|([] :replace " $ &str:concat (fmt-twig-val v) "|)"
              (:assoc k v)
                &str:concat "|([] :assoc " $ &str:concat (fmt-twig-key k)
                  &str:concat "| " $ &str:concat (fmt-twig-val v) "|)"
              (:map-splice removed added)
                let
                    rem-str $ if
                      &= 0 $ &list:count removed
                      , "|(#{})" $ &str:concat "|(#{} "
                        &str:concat
                          join-spaces $ fmt-key-list removed 0 (&list:count removed) ([])
                          , "|)"
                    add-str $ if
                      &= 0 $ &list:count added
                      , "|({})" $ &str:concat "|({} "
                        &str:concat
                          join-spaces $ fmt-entry-list added 0 (&list:count added) ([])
                          , "|)"
                  &str:concat "|([] :map-splice " $ &str:concat rem-str $ &str:concat "| " (&str:concat add-str "|)")
              (:update k sub-ch)
                &str:concat "|([] :update " $ &str:concat (fmt-twig-key k)
                  &str:concat "| " $ &str:concat (fmt-twig-change sub-ch) "|)"
              (:vec-append items)
                let
                    items-str $ if
                      &= 0 $ &list:count items
                      , "|([])" $ &str:concat "|([] "
                        &str:concat
                          join-spaces $ fmt-val-list items 0 (&list:count items) ([])
                          , "|)"
                  &str:concat "|([] :vec-append " $ &str:concat items-str "|)"
              (:vec-drop n)
                &str:concat "|([] :vec-drop " $ &str:concat (fmt-edn-num n) "|)"
          :schema $ quote $ Fn TwigChange (-> String)
        'fmt-twig-key $ %{} 'CodeEntry (:doc "|Format TwigKey into Cirru EDN token")
          :code $ quote $ defn fmt-twig-key (k)
            match k
              (:tag t) (fmt-edn-tag t)
              (:string s) (fmt-edn-str s)
              (:number n) (fmt-edn-num n)
          :schema $ quote $ Fn TwigKey (-> String)
        'fmt-twig-val $ %{} 'CodeEntry
          :doc "|Format TwigVal recursively into plain Cirru EDN compatible with recollect"
          :code $ quote $ defn fmt-twig-val (v)
            match v
              (:nil) |nil
              (:bool b) (if b |true |false)
              (:number n) (fmt-edn-num n)
              (:string s) (fmt-edn-str s)
              (:tag t) (fmt-edn-tag t)
              (:list items)
                if
                  &= 0 $ &list:count items
                  , "|([])" $ &str:concat "|([] " $ &str:concat
                    join-spaces $ fmt-val-list items 0 (&list:count items) ([])
                    , "|)"
              (:map entries)
                if
                  &= 0 $ &list:count entries
                  , "|({})" $ &str:concat "|({} " $ &str:concat
                    join-spaces $ fmt-entry-list entries 0 (&list:count entries) ([])
                    , "|)"
          :schema $ quote $ Fn TwigVal (-> String)
        'fmt-val-list $ %{} 'CodeEntry (:doc "|Format List TwigVal into Cirru EDN expressions")
          :code $ quote $ defn fmt-val-list (xs idx total acc)
            if (&>= idx total) acc $ recur xs (&+ idx 1) total $ append acc
              fmt-twig-val $ &list:nth xs idx
          :schema $ quote $ Fn (List TwigVal) Number Number (List String)
            -> $ List String
        'format-patch-frame $ %{} 'CodeEntry
          :doc "|Format List TwigChange into [] :patch $ [] ... closed Cirru EDN wire frame"
          :code $ quote $ defn format-patch-frame (changes)
            if
              &= 0 $ &list:count changes
              , "|[] :patch $ []" $ &str:concat "|[] :patch $ [] " $ join-spaces
                fmt-change-list changes 0 (&list:count changes) ([])
          :schema $ quote $ Fn (List TwigChange) (-> String)
          :tests $ []
            %{} 'TestEntry
              :name |roundtrips-with-parse-patch-frame-and-try-patch-twig-val
              :code $ quote $ let
                  old-tree $ TwigVal :map $ []
                    twig-entry-tag |logged-in? $ TwigVal :bool true
                    twig-entry-tag |reel-length $ TwigVal :number 1
                    twig-entry-tag |tags $ TwigVal :list $ [] (TwigVal :string |a)
                    twig-entry-tag |emotions $ TwigVal :map $ []
                      twig-entry-str |e1 $ TwigVal :map $ []
                        twig-entry-tag |text $ TwigVal :string |Calm
                        twig-entry-tag |score $ TwigVal :number 1
                      twig-entry-str |e2 $ TwigVal :map $ []
                        twig-entry-tag |text $ TwigVal :string |Old
                        twig-entry-tag |score $ TwigVal :number 0
                  new-tree $ TwigVal :map $ []
                    twig-entry-tag |logged-in? $ TwigVal :bool true
                    twig-entry-tag |reel-length $ TwigVal :number 2
                    twig-entry-tag |tags $ TwigVal :list $ [] (TwigVal :string |a) (TwigVal :string |b)
                    twig-entry-tag |emotions $ TwigVal :map $ []
                      twig-entry-str |e1 $ TwigVal :map $ []
                        twig-entry-tag |text $ TwigVal :string "|Very Calm"
                        twig-entry-tag |score $ TwigVal :number 2
                      twig-entry-str |e3 $ TwigVal :map $ []
                        twig-entry-tag |text $ TwigVal :string |Joy
                        twig-entry-tag |score $ TwigVal :number 3
                    twig-entry-tag |count $ TwigVal :number 5
                  init-frame $ format-patch-frame $ [] (TwigChange :replace old-tree)
                  init-ops $ .unwrap $ parse-patch-frame init-frame
                  applied-init $ patch-twig-val (TwigVal :nil) init-ops
                  delta-changes $ diff-twig-val old-tree new-tree
                  delta-frame $ format-patch-frame delta-changes
                  delta-ops $ .unwrap $ parse-patch-frame delta-frame
                  applied-delta $ patch-twig-val applied-init delta-ops
                assert= true $ twig-val= old-tree applied-init
                assert= true $ twig-val= new-tree applied-delta
              :tags $ #{} :unit
            %{} 'TestEntry (:name |vec-drop-and-escaped-tag-roundtrips)
              :code $ quote $ let
                  v4 $ TwigVal :list $ [] (TwigVal :number 1) (TwigVal :number 2) (TwigVal :number 3) (TwigVal :number 4)
                  v1 $ TwigVal :list $ [] (TwigVal :number 1)
                  v0 $ TwigVal :list $ []
                  drop-to-1 $ diff-twig-val v4 v1
                  drop-to-0 $ diff-twig-val v4 v0
                  patched-1 $ patch-twig-val v4 $ .unwrap
                    parse-patch-frame $ format-patch-frame drop-to-1
                  patched-0 $ patch-twig-val v4 $ .unwrap
                    parse-patch-frame $ format-patch-frame drop-to-0
                  tag-old $ TwigVal :map $ []
                  tag-new $ TwigVal :map $ []
                    TwigEntry :key (TwigKey :tag "|a b") :val $ TwigVal :tag "|x(y)"
                  tag-changes $ diff-twig-val tag-old tag-new
                  tag-ops $ .unwrap $ parse-patch-frame (format-patch-frame tag-changes)
                  tag-patched $ patch-twig-val tag-old tag-ops
                assert= true $ twig-val= v1 patched-1
                assert= true $ twig-val= v0 patched-0
                assert= true $ twig-val= tag-new tag-patched
              :tags $ #{} :unit
        'format-twig-val $ %{} 'CodeEntry
          :doc "|Format a closed TwigVal into top-level Cirru EDN text via edn:format"
          :code $ quote $ defn format-twig-val (v)
            edn:format $ twig-val->edn v
          :schema $ quote $ Fn TwigVal (-> String)
        'join-spaces $ %{} 'CodeEntry (:doc "|Join strings with single space separators")
          :code $ quote $ defn join-spaces (xs)
            foldl xs | $ fn (acc s)
              if (&= acc |) s $ &str:concat acc $ &str:concat "| " s
          :schema $ quote $ Fn (List String) (-> String)
        'list-prefix-eq? $ %{} 'CodeEntry
          :doc "|Check whether xs[0..len) matches ys[0..len) by twig-val="
          :code $ quote $ defn list-prefix-eq? (xs ys idx len)
            if (&>= idx len) true $ if
              twig-val= (&list:nth xs idx) (&list:nth ys idx)
              recur xs ys (&+ idx 1) len
              , false
          :schema $ quote $ Fn (List TwigVal) (List TwigVal) Number Number (-> Bool)
        'num->twig-key $ %{} 'CodeEntry (:doc "|Convert Number into TwigKey :number")
          :code $ quote $ defn num->twig-key (n) (TwigKey :number n)
          :schema $ quote $ Fn Number (-> TwigKey)
        'num->twig-val $ %{} 'CodeEntry (:doc "|Convert Number into TwigVal :number")
          :code $ quote $ defn num->twig-val (n) (TwigVal :number n)
          :schema $ quote $ Fn Number (-> TwigVal)
        'parse-patch-frame $ %{} 'CodeEntry
          :doc "|Parse a Cirru EDN patch frame formatted by format-patch-frame into Result (List TwigChange) String"
          :code $ quote $ defn parse-patch-frame (frame)
            match (edn:parse frame)
              (:err msg) (Result :err msg)
              (:ok edn-v)
                match edn-v
                  (:list items)
                    if
                      &= 2 $ &list:count items
                      match (&list:nth items 0)
                        (:tag head-tag)
                          if (&= head-tag |patch)
                            match (&list:nth items 1)
                              (:list raw-changes) (edn->twig-changes raw-changes)
                              _ $ Result :err "|Patch frame payload must be a list of changes"
                            Result :err $ str "|Expected :patch frame tag, got :" head-tag
                        _ $ Result :err "|Patch frame head must be :patch tag"
                      Result :err "|Patch frame must have 2 elements: [:patch changes]"
                  _ $ Result :err "|Patch frame must be a list"
          :schema $ quote $ Fn String
            -> $ Result (List TwigChange) String
        'parse-twig-val $ %{} 'CodeEntry
          :doc "|Parse Cirru EDN text directly into a closed TwigVal"
          :code $ quote $ defn parse-twig-val (source)
            match (edn:parse source)
              (:ok edn-v) (edn->twig-val edn-v)
              (:err msg) (Result :err msg)
          :schema $ quote $ Fn String
            -> $ Result TwigVal String
          :tests $ [] $ %{} 'TestEntry (:name |roundtrips-with-edn-value)
            :code $ quote $ let
                v $ TwigVal :map $ []
                  twig-entry-tag |name $ TwigVal :string |Ada
                  twig-entry-tag |scores $ TwigVal :list $ [] (TwigVal :number 1) (TwigVal :number 2)
                  twig-entry-tag |active? $ TwigVal :bool true
                  twig-entry-tag |empty $ TwigVal :nil
                edn-v $ twig-val->edn v
                back $ .unwrap $ edn->twig-val edn-v
                from-str $ .unwrap $ parse-twig-val (format-twig-val v)
              assert= true $ twig-val= v back
              assert= true $ twig-val= v from-str
            :tags $ #{} :unit
        'patch-twig-val $ %{} 'CodeEntry
          :doc "|Apply a batch of TwigChange operations to a TwigVal tree, raising on TwigPatchError"
          :code $ quote $ defn patch-twig-val (tree changes)
            match (try-patch-twig-val tree changes)
              (:ok next-tree) next-tree
              (:err err)
                raise $ twig-patch-error-message err
          :schema $ quote $ Fn TwigVal (List TwigChange) (-> TwigVal)
        'patch-twig-val-one $ %{} 'CodeEntry
          :doc "|Apply a single TwigChange to a closed TwigVal tree with structured error reporting"
          :code $ quote $ defn patch-twig-val-one (tree ch)
            match ch
              (:replace v) (Result :ok v)
              (:assoc k v)
                match tree
                  (:map entries)
                    Result :ok $ TwigVal :map $ twig-map-set entries k v
                  _ $ Result :err $ TwigPatchError :type-mismatch |map (twig-val-kind tree)
              (:map-splice removed added)
                match tree
                  (:map entries)
                    Result :ok $ TwigVal :map $ twig-map-splice entries removed added
                  _ $ Result :err $ TwigPatchError :type-mismatch |map (twig-val-kind tree)
              (:update k child-ch)
                match tree
                  (:map entries)
                    match (twig-map-find entries k)
                      (:some child)
                        match (patch-twig-val-one child child-ch)
                          (:ok next-child)
                            Result :ok $ TwigVal :map $ twig-map-set entries k next-child
                          (:err err) (Result :err err)
                      (:none)
                        Result :err $ TwigPatchError :missing-key k
                  (:list items)
                    match k
                      (:number idx)
                        let
                            len $ &list:count items
                          if
                            and
                              = idx $ floor idx
                              &>= idx 0
                              &< idx len
                            let
                                child $ &list:nth items idx
                              match (patch-twig-val-one child child-ch)
                                (:ok next-child)
                                  Result :ok $ TwigVal :list $ twig-list-set items idx next-child
                                (:err err) (Result :err err)
                            Result :err $ TwigPatchError :invalid-index idx len
                      _ $ Result :err $ TwigPatchError :type-mismatch |number-key (fmt-twig-key k)
                  _ $ Result :err $ TwigPatchError :type-mismatch |map-or-list (twig-val-kind tree)
              (:vec-append items)
                match tree
                  (:list xs)
                    Result :ok $ TwigVal :list $ twig-list-concat xs items
                  _ $ Result :err $ TwigPatchError :type-mismatch |list (twig-val-kind tree)
              (:vec-drop n)
                match tree
                  (:list xs)
                    let
                        len $ &list:count xs
                      if
                        and
                          = n $ floor n
                          &>= n 0
                          &<= n len
                        Result :ok $ TwigVal :list $ twig-list-drop xs n
                        Result :err $ TwigPatchError :invalid-drop n len
                  _ $ Result :err $ TwigPatchError :type-mismatch |list (twig-val-kind tree)
          :schema $ quote $ Fn TwigVal TwigChange
            -> $ Result TwigVal TwigPatchError
        'str->twig-key $ %{} 'CodeEntry (:doc "|Convert String into TwigKey :string")
          :code $ quote $ defn str->twig-key (s) (TwigKey :string s)
          :schema $ quote $ Fn String (-> TwigKey)
        'str->twig-val $ %{} 'CodeEntry (:doc "|Convert String into TwigVal :string")
          :code $ quote $ defn str->twig-val (s) (TwigVal :string s)
          :schema $ quote $ Fn String (-> TwigVal)
        'strip-edn-wrapper $ %{} 'CodeEntry
          :doc "|Strip optional leading/trailing newlines and top-level `do ` emitted by format-cirru-edn"
          :code $ quote $ defn strip-edn-wrapper (raw)
            let
                n0 $ &str:count raw
                s1 $ if
                  and (&> n0 0)
                    &= 10 $ get-char-code $ &str:slice raw 0 1
                  &str:slice raw 1 n0
                  , raw
                n1 $ &str:count s1
                s2 $ if
                  and (&> n1 0)
                    &= 10 $ get-char-code $ &str:slice s1 (&- n1 1) n1
                  &str:slice s1 0 $ &- n1 1
                  , s1
                n2 $ &str:count s2
              if
                and (&>= n2 3)
                  &= (&str:slice s2 0 3) "|do "
                &str:slice s2 3 n2
                , s2
          :schema $ quote $ Fn String (-> String)
        'sym->twig-val $ %{} 'CodeEntry (:doc "|Convert Symbol into TwigVal :string")
          :code $ quote $ defn sym->twig-val (s)
            TwigVal :string $ to-string s
          :schema $ quote $ Fn Symbol (-> TwigVal)
        'tag->twig-key $ %{} 'CodeEntry (:doc "|Convert Tag into TwigKey :tag")
          :code $ quote $ defn tag->twig-key (k)
            TwigKey :tag $ to-string k
          :schema $ quote $ Fn Tag (-> TwigKey)
        'tag->twig-val $ %{} 'CodeEntry (:doc "|Convert Tag into TwigVal :tag")
          :code $ quote $ defn tag->twig-val (t)
            TwigVal :tag $ to-string t
          :schema $ quote $ Fn Tag (-> TwigVal)
        'test! $ %{} 'CodeEntry
          :doc "|Cross-backend Native/JS/WASM closed TwigVal roundtrip test entry"
          :code $ quote $ defn test! ()
            let
                old $ TwigVal :map $ []
                  twig-entry-tag |id $ TwigVal :number 1
                  twig-entry-tag |items $ TwigVal :list $ [] (TwigVal :number 1) (TwigVal :number 2) (TwigVal :number 3)
                updated $ TwigVal :map $ []
                  twig-entry-tag |id $ TwigVal :number 1
                  twig-entry-tag |items $ TwigVal :list $ [] (TwigVal :number 1) (TwigVal :number 6) (TwigVal :number 7)
                changes $ diff-twig-val old updated
                frame $ format-patch-frame changes
                decoded $ .unwrap $ parse-patch-frame frame
                patched $ patch-twig-val old decoded
                bad $ try-patch-twig-val old $ []
                  TwigChange :update (TwigKey :tag |missing)
                    TwigChange :replace $ TwigVal :number 0
                projected $ twig-fields $ []
                  twig-field :name $ str->twig-val |Ada
                  twig-field :score $ num->twig-val 42
                  twig-field :active? $ bool->twig-val true
                  twig-field :role $ tag->twig-val :admin
                  twig-field :extra $ twig-opt $ Some
                    EdnTwig :value $ EdnValue :symbol |ready
                  twig-field :keys $ twig-list $ []
                    to-twig-key $ TwigKey :tag |k
                  twig-field :dict $ twig-map $ {}
                      TwigKey :tag |a
                      TwigVal :number 1
              if
                not $ twig-val= updated patched
                raise |closed-diff-and-patch-roundtrip
                , &unit
              if
                not $ &= bad $ Result :err
                  TwigPatchError :missing-key $ TwigKey :tag |missing
                raise |atomic-patch-error-reported
                , &unit
              if
                not $ twig-val= projected $ to-twig-val projected
                raise |typed-to-twig-val-roundtrip
                , &unit
              , &unit
          :schema $ quote $ Fn (-> Unit)
        'to-twig-key $ %{} 'CodeEntry (:doc "|Project any ToTwigKey value into a TwigKey")
          :code $ quote $ defn to-twig-key (k) (.to-twig-key k)
          :schema $ quote $ Fn T (-> TwigKey) (:generics T)
            :where $ T ToTwigKey
          :tests $ [] $ %{} 'TestEntry (:name |key-traits-and-scalars)
            :code $ quote $ let
                tk $ TwigKey :tag |name
                sk $ str->twig-key |row-1
                nk $ num->twig-key 42
                from-tag $ tag->twig-key :status
              assert= true $ twig-key= tk $ to-twig-key tk
              assert= true $ twig-key= tk $ .to-twig-key tk
              assert= true $ twig-key= (TwigKey :tag |status) from-tag
              assert= true $ twig-key= (TwigKey :string |row-1) sk
              assert= true $ twig-key= (TwigKey :number 42) nk
            :tags $ #{} :unit
        'to-twig-val $ %{} 'CodeEntry (:doc "|Project any ToTwigVal value into a TwigVal")
          :code $ quote $ defn to-twig-val (v) (.to-twig-val v)
          :schema $ quote $ Fn T (-> TwigVal) (:generics T)
            :where $ T ToTwigVal
          :tests $ [] $ %{} 'TestEntry (:name |val-traits-containers-and-scalars)
            :code $ quote $ let
                tv $ TwigVal :string |hello
                tk $ TwigKey :tag |ready
                opt-none $ assert-type None $ Option TwigVal
                opt-some $ Some tv
                lst $ twig-list $ [] tk (TwigKey :number 7)
                st $ twig-set $ #{} (TwigKey :string |x)
                mp $ twig-map $ {} (tk tv)
                mp-tag $ twig-map-tag $ {} (:k tv)
                mp-str $ twig-map-str $ {}
                  |id $ TwigKey :number 9
                mp-num $ twig-map-num $ {} (1 tk)
                built $ twig-fields $ []
                  twig-field :unit $ unit->twig-val &unit
                  twig-field :flag $ bool->twig-val true
                  twig-field :count $ num->twig-val 3
                  twig-field :label $ str->twig-val |ok
                  twig-field :kind $ tag->twig-val :active
                  twig-field :sym $ sym->twig-val $ quote alpha
                  twig-field :opt-b $ twig-opt-bool $ Some false
                  twig-field :opt-n $ twig-opt-num $ Some 12
                  twig-field :opt-t $ twig-opt-tag $ Some :done
              assert= true $ twig-val= tv $ to-twig-val tv
              assert= true $ twig-val= (TwigVal :tag |ready) (.to-twig-val tk)
              assert= true $ twig-val= (TwigVal :nil) (twig-opt opt-none)
              assert= true $ twig-val= tv $ twig-opt opt-some
              assert= true $ twig-val= lst $ TwigVal :list
                [] (TwigVal :tag |ready) (TwigVal :number 7)
              assert= true $ twig-val= st $ TwigVal :list
                [] $ TwigVal :string |x
              assert= true $ twig-val= mp $ TwigVal :map
                [] $ twig-entry-tag |ready tv
              assert= true $ twig-val= mp-tag $ TwigVal :map
                [] $ twig-entry-tag |k tv
              assert= true $ twig-val= mp-str $ TwigVal :map
                [] $ twig-entry-str |id $ TwigVal :number 9
              assert= true $ twig-val= mp-num $ TwigVal :map
                [] $ twig-entry-num 1 $ TwigVal :tag |ready
              assert= true $ twig-val= built $ TwigVal :map
                []
                  twig-entry-tag |unit $ TwigVal :nil
                  twig-entry-tag |flag $ TwigVal :bool true
                  twig-entry-tag |count $ TwigVal :number 3
                  twig-entry-tag |label $ TwigVal :string |ok
                  twig-entry-tag |kind $ TwigVal :tag |active
                  twig-entry-tag |sym $ TwigVal :string |alpha
                  twig-entry-tag |opt-b $ TwigVal :bool false
                  twig-entry-tag |opt-n $ TwigVal :number 12
                  twig-entry-tag |opt-t $ TwigVal :tag |done
            :tags $ #{} :unit
        'try-patch-twig-val $ %{} 'CodeEntry
          :doc "|Apply a batch of TwigChange operations atomically, returning Result TwigVal TwigPatchError"
          :code $ quote $ defn try-patch-twig-val (tree changes)
            try-patch-twig-val-loop tree changes 0 $ &list:count changes
          :schema $ quote $ Fn TwigVal (List TwigChange)
            -> $ Result TwigVal TwigPatchError
          :tests $ [] $ %{} 'TestEntry (:name |applies-valid-and-rejects-invalid-atomically)
            :code $ quote $ let
                base $ TwigVal :map $ []
                  twig-entry-tag |count $ TwigVal :number 1
                  twig-entry-tag |items $ TwigVal :list $ [] (TwigVal :number 10) (TwigVal :number 20)
                bad-missing $ try-patch-twig-val base $ []
                  TwigChange :assoc (TwigKey :tag |count) (TwigVal :number 2)
                  TwigChange :update (TwigKey :tag |missing)
                    TwigChange :replace $ TwigVal :number 3
                bad-index $ try-patch-twig-val base $ []
                  TwigChange :update (TwigKey :tag |items)
                    TwigChange :update (TwigKey :number 5)
                      TwigChange :replace $ TwigVal :number 9
                bad-drop $ try-patch-twig-val base $ []
                  TwigChange :update (TwigKey :tag |items) (TwigChange :vec-drop 3)
                bad-type $ try-patch-twig-val (TwigVal :number 42)
                  [] $ TwigChange :assoc (TwigKey :tag |k) (TwigVal :number 1)
              assert=
                Result :err $ TwigPatchError :missing-key $ TwigKey :tag |missing
                , bad-missing
              assert=
                Result :err $ TwigPatchError :invalid-index 5 2
                , bad-index
              assert=
                Result :err $ TwigPatchError :invalid-drop 3 2
                , bad-drop
              assert=
                Result :err $ TwigPatchError :type-mismatch |map |number
                , bad-type
            :tags $ #{} :unit
        'try-patch-twig-val-loop $ %{} 'CodeEntry
          :doc "|Indexed loop for atomic batch patching of TwigVal"
          :code $ quote $ defn try-patch-twig-val-loop (tree changes idx len)
            if (&>= idx len) (Result :ok tree)
              match
                patch-twig-val-one tree $ &list:nth changes idx
                (:ok next-tree)
                  recur next-tree changes (&+ idx 1) len
                (:err err) (Result :err err)
          :schema $ quote $ Fn TwigVal (List TwigChange) Number Number
            -> $ Result TwigVal TwigPatchError
        'twig-bool-list $ %{} 'CodeEntry (:doc "|Encode List Bool into TwigVal :list")
          :code $ quote $ defn twig-bool-list (xs)
            TwigVal :list $ twig-bool-list-loop xs 0 (&list:count xs) ([])
          :schema $ quote $ Fn (List Bool) (-> TwigVal)
        'twig-bool-list-loop $ %{} 'CodeEntry
          :doc "|Indexed loop converting List Bool into List TwigVal"
          :code $ quote $ defn twig-bool-list-loop (xs idx len acc)
            if (&>= idx len) acc $ recur xs (&+ idx 1) len $ conj acc
              TwigVal :bool $ &list:nth xs idx
          :schema $ quote $ Fn (List Bool) Number Number (List TwigVal)
            -> $ List TwigVal
        'twig-entries->edn-map $ %{} 'CodeEntry
          :doc "|Convert List TwigEntry into Map EdnValue EdnValue"
          :code $ quote $ defn twig-entries->edn-map (entries idx len acc)
            if (&>= idx len) acc $ let
                entry $ &list:nth entries idx
              recur entries (&+ idx 1) len $ .assoc acc
                twig-key->edn $ :key entry
                twig-val->edn $ :val entry
          :schema $ quote $ Fn (List TwigEntry) Number Number (Map EdnValue EdnValue)
            -> $ Map EdnValue EdnValue
        'twig-entries-subset? $ %{} 'CodeEntry
          :doc "|Check every entry in xs exists with an equal value in ys"
          :code $ quote $ defn twig-entries-subset? (xs ys idx total)
            if (&>= idx total) true $ let
                e $ &list:nth xs idx
              match
                twig-map-find ys $ :key e
                (:none) false
                (:some yv)
                  if
                    twig-val= (:val e) yv
                    recur xs ys (&+ idx 1) total
                    , false
          :schema $ quote $ Fn (List TwigEntry) (List TwigEntry) Number Number (-> Bool)
        'twig-entries= $ %{} 'CodeEntry
          :doc "|Order-independent equality between two TwigEntry maps"
          :code $ quote $ defn twig-entries= (xs ys)
            if
              not $ &= (&list:count xs) (&list:count ys)
              , false $ twig-entries-subset? xs ys 0 $ &list:count xs
          :schema $ quote $ Fn (List TwigEntry) (List TwigEntry) (-> Bool)
        'twig-entry-num $ %{} 'CodeEntry (:doc "|Construct a TwigEntry with a :number TwigKey")
          :code $ quote $ defn twig-entry-num (k v)
            TwigEntry :key (TwigKey :number k) :val v
          :schema $ quote $ Fn Number TwigVal (-> TwigEntry)
        'twig-entry-str $ %{} 'CodeEntry (:doc "|Construct a TwigEntry with a :string TwigKey")
          :code $ quote $ defn twig-entry-str (k v)
            TwigEntry :key (TwigKey :string k) :val v
          :schema $ quote $ Fn String TwigVal (-> TwigEntry)
        'twig-entry-tag $ %{} 'CodeEntry (:doc "|Construct a TwigEntry with a :tag TwigKey")
          :code $ quote $ defn twig-entry-tag (k v)
            TwigEntry :key (TwigKey :tag k) :val v
          :schema $ quote $ Fn String TwigVal (-> TwigEntry)
        'twig-field $ %{} 'CodeEntry
          :doc "|Construct a TwigEntry from a Tag field name and TwigVal"
          :code $ quote $ defn twig-field (k v)
            TwigEntry :key
              TwigKey :tag $ to-string k
              , :val v
          :schema $ quote $ Fn Tag TwigVal (-> TwigEntry)
        'twig-fields $ %{} 'CodeEntry
          :doc "|Construct a TwigVal :map from an ordered list of TwigEntry fields"
          :code $ quote $ defn twig-fields (entries) (TwigVal :map entries)
          :schema $ quote $ Fn (List TwigEntry) (-> TwigVal)
          :tests $ [] $ %{} 'TestEntry (:name |scalar-collections)
            :code $ quote $ let
                none-str $ assert-type None $ Option String
                bools $ twig-bool-list $ [] true false
                nums $ twig-num-list $ [] 1 2
                strs $ twig-str-list $ [] |a |b
                tags $ twig-tag-list $ [] :x :y
                str-set $ twig-str-set $ #{} |only
                num-set $ twig-num-set $ #{} 5
                tag-set $ twig-tag-set $ #{} :z
                tag-str $ twig-tag-str-map $ {} (:a |1)
                tag-num $ twig-tag-num-map $ {} (:n 10)
                str-str $ twig-str-str-map $ {} (|k |v)
                num-str $ twig-num-str-map $ {} (1 |Ada)
                num-opt $ twig-num-opt-str-map $ {}
                  1 $ Some |Ada
                  2 none-str
                tree $ twig-fields $ [] (twig-field :bools bools) (twig-field :nums nums) (twig-field :strs strs) (twig-field :tags tags) (twig-field :str-set str-set) (twig-field :num-set num-set) (twig-field :tag-set tag-set) (twig-field :tag-str tag-str) (twig-field :tag-num tag-num) (twig-field :str-str str-str) (twig-field :num-str num-str) (twig-field :num-opt num-opt)
              assert= true $ twig-val= bools $ TwigVal :list
                [] (TwigVal :bool true) (TwigVal :bool false)
              assert= true $ twig-val= nums $ TwigVal :list
                [] (TwigVal :number 1) (TwigVal :number 2)
              assert= true $ twig-val= strs $ TwigVal :list
                [] (TwigVal :string |a) (TwigVal :string |b)
              assert= true $ twig-val= tags $ TwigVal :list
                [] (TwigVal :tag |x) (TwigVal :tag |y)
              assert= true $ twig-val= str-set $ TwigVal :list
                [] $ TwigVal :string |only
              assert= true $ twig-val= num-set $ TwigVal :list
                [] $ TwigVal :number 5
              assert= true $ twig-val= tag-set $ TwigVal :list
                [] $ TwigVal :tag |z
              assert= true $ twig-val= tag-str $ TwigVal :map
                [] $ twig-entry-tag |a $ TwigVal :string |1
              assert= true $ twig-val= tag-num $ TwigVal :map
                [] $ twig-entry-tag |n $ TwigVal :number 10
              assert= true $ twig-val= str-str $ TwigVal :map
                [] $ twig-entry-str |k $ TwigVal :string |v
              assert= true $ twig-val= num-str $ TwigVal :map
                [] $ twig-entry-num 1 $ TwigVal :string |Ada
              assert= true $ twig-val= num-opt $ TwigVal :map
                []
                  twig-entry-num 1 $ TwigVal :string |Ada
                  twig-entry-num 2 $ TwigVal :nil
              assert= true $ twig-val= tree $ .unwrap
                parse-twig-val $ format-twig-val tree
            :tags $ #{} :unit
        'twig-key->edn $ %{} 'CodeEntry (:doc "|Convert a closed TwigKey into an EdnValue")
          :code $ quote $ defn twig-key->edn (k)
            match k
              (:tag name) (EdnValue :tag name)
              (:string s) (EdnValue :string s)
              (:number n) (EdnValue :number n)
          :schema $ quote $ Fn TwigKey (-> EdnValue)
        'twig-key->twig-val $ %{} 'CodeEntry
          :doc "|Project a closed TwigKey into its corresponding scalar TwigVal"
          :code $ quote $ defn twig-key->twig-val (k)
            match k
              (:tag t) (TwigVal :tag t)
              (:string s) (TwigVal :string s)
              (:number n) (TwigVal :number n)
          :schema $ quote $ Fn TwigKey (-> TwigVal)
        'twig-key= $ %{} 'CodeEntry (:doc "|Structural equality on TwigKey")
          :code $ quote $ defn twig-key= (a b)
            match a
              (:tag ka)
                match b
                  (:tag kb) (&= ka kb)
                  _ false
              (:string ka)
                match b
                  (:string kb) (&= ka kb)
                  _ false
              (:number ka)
                match b
                  (:number kb) (&= ka kb)
                  _ false
          :schema $ quote $ Fn TwigKey TwigKey (-> Bool)
        'twig-list $ %{} 'CodeEntry
          :doc "|Encode List T (where T: ToTwigVal) into TwigVal :list"
          :code $ quote $ defn twig-list (xs)
            TwigVal :list $ twig-list-of-loop xs 0 (&list:count xs) ([])
          :schema $ quote $ Fn (List T) (-> TwigVal) (:generics T)
            :where $ T ToTwigVal
        'twig-list-concat $ %{} 'CodeEntry (:doc "|Concatenate two TwigVal lists")
          :code $ quote $ defn twig-list-concat (xs ys)
            twig-list-concat-loop ys 0 (&list:count ys) xs
          :schema $ quote $ Fn (List TwigVal) (List TwigVal)
            -> $ List TwigVal
        'twig-list-concat-loop $ %{} 'CodeEntry (:doc "|Append elements of xs to acc")
          :code $ quote $ defn twig-list-concat-loop (xs idx len acc)
            if (&>= idx len) acc $ recur xs (&+ idx 1) len $ conj acc (&list:nth xs idx)
          :schema $ quote $ Fn (List TwigVal) Number Number (List TwigVal)
            -> $ List TwigVal
        'twig-list-drop $ %{} 'CodeEntry
          :doc "|Drop drop-n trailing elements from a TwigVal list"
          :code $ quote $ defn twig-list-drop (items drop-n)
            twig-list-drop-loop items 0 drop-n $ []
          :schema $ quote $ Fn (List TwigVal) Number
            -> $ List TwigVal
        'twig-list-drop-loop $ %{} 'CodeEntry
          :doc "|Indexed loop keeping the first keep-len elements"
          :code $ quote $ defn twig-list-drop-loop (items idx keep-len acc)
            if (&>= idx keep-len) acc $ recur items (&+ idx 1) keep-len $ conj acc (&list:nth items idx)
          :schema $ quote $ Fn (List TwigVal) Number Number (List TwigVal)
            -> $ List TwigVal
        'twig-list-of-loop $ %{} 'CodeEntry
          :doc "|Indexed loop projecting List T (where T: ToTwigVal) into List TwigVal"
          :code $ quote $ defn twig-list-of-loop (xs idx len acc)
            if (&>= idx len) acc $ recur xs (&+ idx 1) len $ conj acc
              .to-twig-val $ &list:nth xs idx
          :schema $ quote $ Fn (List T) Number Number (List TwigVal)
            -> $ List TwigVal
            :generics T
            :where $ T ToTwigVal
        'twig-list-set $ %{} 'CodeEntry (:doc "|Replace an element at index in a TwigVal list")
          :code $ quote $ defn twig-list-set (items target-idx v)
            twig-list-set-loop items target-idx v 0 (&list:count items) ([])
          :schema $ quote $ Fn (List TwigVal) Number TwigVal
            -> $ List TwigVal
        'twig-list-set-loop $ %{} 'CodeEntry (:doc "|Indexed loop for replacing a TwigVal element")
          :code $ quote $ defn twig-list-set-loop (items target-idx v idx len acc)
            if (&>= idx len) acc $ let
                next-item $ if (&= idx target-idx) v $ &list:nth items idx
              recur items target-idx v (&+ idx 1) len $ conj acc next-item
          :schema $ quote $ Fn (List TwigVal) Number TwigVal Number Number (List TwigVal)
            -> $ List TwigVal
        'twig-list= $ %{} 'CodeEntry (:doc "|Element-wise equality on two TwigVal lists")
          :code $ quote $ defn twig-list= (xs ys idx total)
            if (&>= idx total) true $ if
              twig-val= (&list:nth xs idx) (&list:nth ys idx)
              recur xs ys (&+ idx 1) total
              , false
          :schema $ quote $ Fn (List TwigVal) (List TwigVal) Number Number (-> Bool)
        'twig-map $ %{} 'CodeEntry
          :doc "|Encode Map K V (where K: ToTwigKey, V: ToTwigVal) into TwigVal :map"
          :code $ quote $ defn twig-map (m)
            let
                pairs $ map-entries m
              TwigVal :map $ twig-map-of-loop pairs 0 (&list:count pairs) ([])
          :schema $ quote $ Fn (Map K V) (-> TwigVal) (:generics K V)
            :where (K ToTwigKey) (V ToTwigVal)
        'twig-map-find $ %{} 'CodeEntry (:doc "|Find TwigVal by TwigKey inside a TwigEntry list")
          :code $ quote $ defn twig-map-find (entries k)
            twig-map-find-loop entries k 0 $ &list:count entries
          :schema $ quote $ Fn (List TwigEntry) TwigKey
            -> $ Option TwigVal
        'twig-map-find-loop $ %{} 'CodeEntry (:doc "|Indexed lookup loop over TwigEntry list")
          :code $ quote $ defn twig-map-find-loop (entries k idx total)
            if (&>= idx total) None $ let
                e $ &list:nth entries idx
              if
                twig-key= (:key e) k
                Some $ :val e
                recur entries k (&+ idx 1) total
          :schema $ quote $ Fn (List TwigEntry) TwigKey Number Number
            -> $ Option TwigVal
        'twig-map-has? $ %{} 'CodeEntry (:doc "|Check if TwigKey is present in TwigEntry list")
          :code $ quote $ defn twig-map-has? (entries k)
            match (twig-map-find entries k)
              (:some _) true
              (:none) false
          :schema $ quote $ Fn (List TwigEntry) TwigKey (-> Bool)
        'twig-map-num $ %{} 'CodeEntry
          :doc "|Encode Map Number V (where V: ToTwigVal) into TwigVal :map"
          :code $ quote $ defn twig-map-num (m)
            let
                pairs $ map-entries m
              TwigVal :map $ twig-map-num-loop pairs 0 (&list:count pairs) ([])
          :schema $ quote $ Fn (Map Number V) (-> TwigVal) (:generics V)
            :where $ V ToTwigVal
        'twig-map-num-loop $ %{} 'CodeEntry
          :doc "|Indexed loop projecting Map Number V entries into List TwigEntry"
          :code $ quote $ defn twig-map-num-loop (pairs idx len acc)
            if (&>= idx len) acc $ let
                entry $ &list:nth pairs idx
              recur pairs (&+ idx 1) len $ conj acc $ twig-entry-num (:key entry)
                .to-twig-val $ :value entry
          :schema $ quote $ Fn
            List $ MapEntry Number V
            , Number Number (List TwigEntry)
              -> $ List TwigEntry
              :generics V
              :where $ V ToTwigVal
        'twig-map-of-loop $ %{} 'CodeEntry
          :doc "|Indexed loop projecting Map entries (where K: ToTwigKey, V: ToTwigVal) into List TwigEntry"
          :code $ quote $ defn twig-map-of-loop (pairs idx len acc)
            if (&>= idx len) acc $ let
                entry $ &list:nth pairs idx
                tk $ unique-twig-key acc $ .to-twig-key (:key entry)
                tv $ .to-twig-val $ :value entry
              recur pairs (&+ idx 1) len $ conj acc $ TwigEntry :key tk :val tv
          :schema $ quote $ Fn
            List $ MapEntry K V
            , Number Number (List TwigEntry)
              -> $ List TwigEntry
              :generics K V
              :where (K ToTwigKey) (V ToTwigVal)
        'twig-map-remove $ %{} 'CodeEntry (:doc "|Remove a key from a closed TwigEntry list")
          :code $ quote $ defn twig-map-remove (entries k)
            twig-map-remove-loop entries k 0 (&list:count entries) ([])
          :schema $ quote $ Fn (List TwigEntry) TwigKey
            -> $ List TwigEntry
        'twig-map-remove-loop $ %{} 'CodeEntry
          :doc "|Indexed loop for removing a TwigKey from a TwigEntry list"
          :code $ quote $ defn twig-map-remove-loop (entries k idx len acc)
            if (&>= idx len) acc $ let
                entry $ &list:nth entries idx
              if
                twig-key= (:key entry) k
                recur entries k (&+ idx 1) len acc
                recur entries k (&+ idx 1) len $ conj acc entry
          :schema $ quote $ Fn (List TwigEntry) TwigKey Number Number (List TwigEntry)
            -> $ List TwigEntry
        'twig-map-set $ %{} 'CodeEntry
          :doc "|Set or append a key-value entry in a closed TwigEntry list"
          :code $ quote $ defn twig-map-set (entries k v)
            twig-map-set-loop entries k v 0 (&list:count entries) ([]) false
          :schema $ quote $ Fn (List TwigEntry) TwigKey TwigVal
            -> $ List TwigEntry
        'twig-map-set-loop $ %{} 'CodeEntry
          :doc "|Indexed loop for updating or appending a TwigEntry"
          :code $ quote $ defn twig-map-set-loop (entries k v idx len acc found?)
            if (&>= idx len)
              if found? acc $ conj acc $ TwigEntry :key k :val v
              let
                  entry $ &list:nth entries idx
                if
                  twig-key= (:key entry) k
                  recur entries k v (&+ idx 1) len
                    conj acc $ TwigEntry :key k :val v
                    , true
                  recur entries k v (&+ idx 1) len (conj acc entry) found?
          :schema $ quote $ Fn (List TwigEntry) TwigKey TwigVal Number Number (List TwigEntry) Bool
            -> $ List TwigEntry
        'twig-map-splice $ %{} 'CodeEntry
          :doc "|Apply key removals and entry additions to a TwigEntry list"
          :code $ quote $ defn twig-map-splice (entries removed added)
            let
                after-rem $ twig-map-splice-removes entries removed 0 $ &list:count removed
              twig-map-splice-adds after-rem added 0 $ &list:count added
          :schema $ quote $ Fn (List TwigEntry) (List TwigKey) (List TwigEntry)
            -> $ List TwigEntry
        'twig-map-splice-adds $ %{} 'CodeEntry (:doc "|Insert or update a list of TwigEntry pairs")
          :code $ quote $ defn twig-map-splice-adds (entries added idx len)
            if (&>= idx len) entries $ let
                entry $ &list:nth added idx
              recur
                twig-map-set entries (:key entry) (:val entry)
                , added (&+ idx 1) len
          :schema $ quote $ Fn (List TwigEntry) (List TwigEntry) Number Number
            -> $ List TwigEntry
        'twig-map-splice-removes $ %{} 'CodeEntry (:doc "|Remove a list of keys from a TwigEntry list")
          :code $ quote $ defn twig-map-splice-removes (entries removed idx len)
            if (&>= idx len) entries $ let
                k $ &list:nth removed idx
              recur (twig-map-remove entries k) removed (&+ idx 1) len
          :schema $ quote $ Fn (List TwigEntry) (List TwigKey) Number Number
            -> $ List TwigEntry
        'twig-map-str $ %{} 'CodeEntry
          :doc "|Encode Map String V (where V: ToTwigVal) into TwigVal :map"
          :code $ quote $ defn twig-map-str (m)
            let
                pairs $ map-entries m
              TwigVal :map $ twig-map-str-loop pairs 0 (&list:count pairs) ([])
          :schema $ quote $ Fn (Map String V) (-> TwigVal) (:generics V)
            :where $ V ToTwigVal
        'twig-map-str-loop $ %{} 'CodeEntry
          :doc "|Indexed loop projecting Map String V entries into List TwigEntry"
          :code $ quote $ defn twig-map-str-loop (pairs idx len acc)
            if (&>= idx len) acc $ let
                entry $ &list:nth pairs idx
              recur pairs (&+ idx 1) len $ conj acc $ twig-entry-str (:key entry)
                .to-twig-val $ :value entry
          :schema $ quote $ Fn
            List $ MapEntry String V
            , Number Number (List TwigEntry)
              -> $ List TwigEntry
              :generics V
              :where $ V ToTwigVal
        'twig-map-tag $ %{} 'CodeEntry
          :doc "|Encode Map Tag V (where V: ToTwigVal) into TwigVal :map"
          :code $ quote $ defn twig-map-tag (m)
            let
                pairs $ map-entries m
              TwigVal :map $ twig-map-tag-loop pairs 0 (&list:count pairs) ([])
          :schema $ quote $ Fn (Map Tag V) (-> TwigVal) (:generics V)
            :where $ V ToTwigVal
        'twig-map-tag-loop $ %{} 'CodeEntry
          :doc "|Indexed loop projecting Map Tag V entries into List TwigEntry"
          :code $ quote $ defn twig-map-tag-loop (pairs idx len acc)
            if (&>= idx len) acc $ let
                entry $ &list:nth pairs idx
              recur pairs (&+ idx 1) len $ conj acc $ twig-entry-tag
                to-string $ :key entry
                .to-twig-val $ :value entry
          :schema $ quote $ Fn
            List $ MapEntry Tag V
            , Number Number (List TwigEntry)
              -> $ List TwigEntry
              :generics V
              :where $ V ToTwigVal
        'twig-num-list $ %{} 'CodeEntry (:doc "|Encode List Number into TwigVal :list")
          :code $ quote $ defn twig-num-list (xs)
            TwigVal :list $ twig-num-list-loop xs 0 (&list:count xs) ([])
          :schema $ quote $ Fn (List Number) (-> TwigVal)
        'twig-num-list-loop $ %{} 'CodeEntry
          :doc "|Indexed loop converting List Number into List TwigVal"
          :code $ quote $ defn twig-num-list-loop (xs idx len acc)
            if (&>= idx len) acc $ recur xs (&+ idx 1) len $ conj acc
              TwigVal :number $ &list:nth xs idx
          :schema $ quote $ Fn (List Number) Number Number (List TwigVal)
            -> $ List TwigVal
        'twig-num-opt-str-map $ %{} 'CodeEntry
          :doc "|Encode Map Number (Option String) into TwigVal :map"
          :code $ quote $ defn twig-num-opt-str-map (m)
            let
                pairs $ map-entries m
              TwigVal :map $ twig-num-opt-str-map-loop pairs 0 (&list:count pairs) ([])
          :schema $ quote $ Fn
            Map Number $ Option String
            -> TwigVal
        'twig-num-opt-str-map-loop $ %{} 'CodeEntry
          :doc "|Indexed loop converting Map Number (Option String) entries into List TwigEntry"
          :code $ quote $ defn twig-num-opt-str-map-loop (pairs idx len acc)
            if (&>= idx len) acc $ let
                entry $ &list:nth pairs idx
              recur pairs (&+ idx 1) len $ conj acc $ twig-entry-num (:key entry)
                twig-opt-str $ :value entry
          :schema $ quote $ Fn
            List $ MapEntry Number $ Option String
            , Number Number (List TwigEntry)
              -> $ List TwigEntry
        'twig-num-set $ %{} 'CodeEntry (:doc "|Encode Set Number into TwigVal :list")
          :code $ quote $ defn twig-num-set (xs)
            twig-num-list $ .to-list xs
          :schema $ quote $ Fn (Set Number) (-> TwigVal)
        'twig-num-str-map $ %{} 'CodeEntry (:doc "|Encode Map Number String into TwigVal :map")
          :code $ quote $ defn twig-num-str-map (m)
            let
                pairs $ map-entries m
              TwigVal :map $ twig-num-str-map-loop pairs 0 (&list:count pairs) ([])
          :schema $ quote $ Fn (Map Number String) (-> TwigVal)
        'twig-num-str-map-loop $ %{} 'CodeEntry
          :doc "|Indexed loop converting Map Number String entries into List TwigEntry"
          :code $ quote $ defn twig-num-str-map-loop (pairs idx len acc)
            if (&>= idx len) acc $ let
                entry $ &list:nth pairs idx
              recur pairs (&+ idx 1) len $ conj acc $ twig-entry-num (:key entry)
                TwigVal :string $ :value entry
          :schema $ quote $ Fn
            List $ MapEntry Number String
            , Number Number (List TwigEntry)
              -> $ List TwigEntry
        'twig-opt $ %{} 'CodeEntry
          :doc "|Encode Option T (where T: ToTwigVal) into TwigVal :nil or projected TwigVal"
          :code $ quote $ defn twig-opt (o)
            match o
              (:none) (TwigVal :nil)
              (:some v) (.to-twig-val v)
          :schema $ quote $ Fn (Option T) (-> TwigVal) (:generics T)
            :where $ T ToTwigVal
        'twig-opt-bool $ %{} 'CodeEntry (:doc "|Encode Option Bool into TwigVal :nil or :bool")
          :code $ quote $ defn twig-opt-bool (o)
            match o
              (:none) (TwigVal :nil)
              (:some b) (TwigVal :bool b)
          :schema $ quote $ Fn (Option Bool) (-> TwigVal)
        'twig-opt-num $ %{} 'CodeEntry
          :doc "|Encode Option Number into TwigVal :nil or :number"
          :code $ quote $ defn twig-opt-num (o)
            match o
              (:none) (TwigVal :nil)
              (:some n) (TwigVal :number n)
          :schema $ quote $ Fn (Option Number) (-> TwigVal)
        'twig-opt-str $ %{} 'CodeEntry
          :doc "|Encode Option String into closed TwigVal :nil or :string"
          :code $ quote $ defn twig-opt-str (o)
            match o
              (:none) (TwigVal :nil)
              (:some s) (TwigVal :string s)
          :schema $ quote $ Fn (Option String) (-> TwigVal)
          :tests $ [] $ %{} 'TestEntry (:name |cases)
            :code $ quote $ do
              assert= (twig-opt-str None) (TwigVal :nil)
              assert=
                twig-opt-str $ Some |hi
                TwigVal :string |hi
        'twig-opt-tag $ %{} 'CodeEntry (:doc "|Encode Option Tag into TwigVal :nil or :tag")
          :code $ quote $ defn twig-opt-tag (o)
            match o
              (:none) (TwigVal :nil)
              (:some t)
                TwigVal :tag $ to-string t
          :schema $ quote $ Fn (Option Tag) (-> TwigVal)
        'twig-patch-error-message $ %{} 'CodeEntry
          :doc "|Format a TwigPatchError into a human-readable message"
          :code $ quote $ defn twig-patch-error-message (err)
            match err
              (:type-mismatch expected actual) (str "|Patch type mismatch: expected " expected "|, got " actual)
              (:missing-key k)
                str "|Patch missing key: " $ fmt-twig-key k
              (:invalid-index idx len) (str "|Patch invalid index " idx "| for list length " len)
              (:invalid-drop n len) (str "|Patch invalid drop " n "| for list length " len)
          :schema $ quote $ Fn TwigPatchError (-> String)
        'twig-set $ %{} 'CodeEntry
          :doc "|Encode Set T (where T: ToTwigVal) into TwigVal :list"
          :code $ quote $ defn twig-set (xs)
            let
                items $ .to-list xs
              TwigVal :list $ twig-list-of-loop items 0 (&list:count items) ([])
          :schema $ quote $ Fn (Set T) (-> TwigVal) (:generics T)
            :where $ T ToTwigVal
        'twig-str-list $ %{} 'CodeEntry (:doc "|Encode List String into TwigVal :list")
          :code $ quote $ defn twig-str-list (xs)
            TwigVal :list $ twig-str-list-loop xs 0 (&list:count xs) ([])
          :schema $ quote $ Fn (List String) (-> TwigVal)
        'twig-str-list-loop $ %{} 'CodeEntry
          :doc "|Indexed loop converting List String into List TwigVal"
          :code $ quote $ defn twig-str-list-loop (xs idx len acc)
            if (&>= idx len) acc $ recur xs (&+ idx 1) len $ conj acc
              TwigVal :string $ &list:nth xs idx
          :schema $ quote $ Fn (List String) Number Number (List TwigVal)
            -> $ List TwigVal
        'twig-str-set $ %{} 'CodeEntry (:doc "|Encode Set String into TwigVal :list")
          :code $ quote $ defn twig-str-set (xs)
            twig-str-list $ .to-list xs
          :schema $ quote $ Fn (Set String) (-> TwigVal)
        'twig-str-str-map $ %{} 'CodeEntry (:doc "|Encode Map String String into TwigVal :map")
          :code $ quote $ defn twig-str-str-map (m)
            let
                pairs $ map-entries m
              TwigVal :map $ twig-str-str-map-loop pairs 0 (&list:count pairs) ([])
          :schema $ quote $ Fn (Map String String) (-> TwigVal)
        'twig-str-str-map-loop $ %{} 'CodeEntry
          :doc "|Indexed loop converting Map String String entries into List TwigEntry"
          :code $ quote $ defn twig-str-str-map-loop (pairs idx len acc)
            if (&>= idx len) acc $ let
                entry $ &list:nth pairs idx
              recur pairs (&+ idx 1) len $ conj acc $ twig-entry-str (:key entry)
                TwigVal :string $ :value entry
          :schema $ quote $ Fn
            List $ MapEntry String String
            , Number Number (List TwigEntry)
              -> $ List TwigEntry
        'twig-tag-list $ %{} 'CodeEntry (:doc "|Encode List Tag into TwigVal :list")
          :code $ quote $ defn twig-tag-list (xs)
            TwigVal :list $ twig-tag-list-loop xs 0 (&list:count xs) ([])
          :schema $ quote $ Fn (List Tag) (-> TwigVal)
        'twig-tag-list-loop $ %{} 'CodeEntry
          :doc "|Indexed loop converting List Tag into List TwigVal"
          :code $ quote $ defn twig-tag-list-loop (xs idx len acc)
            if (&>= idx len) acc $ recur xs (&+ idx 1) len $ conj acc
              TwigVal :tag $ to-string $ &list:nth xs idx
          :schema $ quote $ Fn (List Tag) Number Number (List TwigVal)
            -> $ List TwigVal
        'twig-tag-num-map $ %{} 'CodeEntry (:doc "|Encode Map Tag Number into TwigVal :map")
          :code $ quote $ defn twig-tag-num-map (m)
            let
                pairs $ map-entries m
              TwigVal :map $ twig-tag-num-map-loop pairs 0 (&list:count pairs) ([])
          :schema $ quote $ Fn (Map Tag Number) (-> TwigVal)
        'twig-tag-num-map-loop $ %{} 'CodeEntry
          :doc "|Indexed loop converting Map Tag Number entries into List TwigEntry"
          :code $ quote $ defn twig-tag-num-map-loop (pairs idx len acc)
            if (&>= idx len) acc $ let
                entry $ &list:nth pairs idx
              recur pairs (&+ idx 1) len $ conj acc $ twig-entry-tag
                to-string $ :key entry
                TwigVal :number $ :value entry
          :schema $ quote $ Fn
            List $ MapEntry Tag Number
            , Number Number (List TwigEntry)
              -> $ List TwigEntry
        'twig-tag-set $ %{} 'CodeEntry (:doc "|Encode Set Tag into TwigVal :list")
          :code $ quote $ defn twig-tag-set (xs)
            twig-tag-list $ .to-list xs
          :schema $ quote $ Fn (Set Tag) (-> TwigVal)
        'twig-tag-str-map $ %{} 'CodeEntry (:doc "|Encode Map Tag String into TwigVal :map")
          :code $ quote $ defn twig-tag-str-map (m)
            let
                pairs $ map-entries m
              TwigVal :map $ twig-tag-str-map-loop pairs 0 (&list:count pairs) ([])
          :schema $ quote $ Fn (Map Tag String) (-> TwigVal)
        'twig-tag-str-map-loop $ %{} 'CodeEntry
          :doc "|Indexed loop converting Map Tag String entries into List TwigEntry"
          :code $ quote $ defn twig-tag-str-map-loop (pairs idx len acc)
            if (&>= idx len) acc $ let
                entry $ &list:nth pairs idx
              recur pairs (&+ idx 1) len $ conj acc $ twig-entry-tag
                to-string $ :key entry
                TwigVal :string $ :value entry
          :schema $ quote $ Fn
            List $ MapEntry Tag String
            , Number Number (List TwigEntry)
              -> $ List TwigEntry
        'twig-val->edn $ %{} 'CodeEntry (:doc "|Convert a closed TwigVal into a closed EdnValue")
          :code $ quote $ defn twig-val->edn (v)
            match v
              (:nil) (EdnValue :nil)
              (:bool b) (EdnValue :bool b)
              (:number n) (EdnValue :number n)
              (:string s) (EdnValue :string s)
              (:tag t) (EdnValue :tag t)
              (:list xs)
                EdnValue :list $ twig-val->edn-list xs 0 (&list:count xs) ([])
              (:map entries)
                EdnValue :map $ twig-entries->edn-map entries 0 (&list:count entries)
                  assert-type ({}) (Map EdnValue EdnValue)
          :schema $ quote $ Fn TwigVal (-> EdnValue)
        'twig-val->edn-list $ %{} 'CodeEntry (:doc "|Convert List TwigVal into List EdnValue")
          :code $ quote $ defn twig-val->edn-list (xs idx len acc)
            if (&>= idx len) acc $ recur xs (&+ idx 1) len $ conj acc
              twig-val->edn $ &list:nth xs idx
          :schema $ quote $ Fn (List TwigVal) Number Number (List EdnValue)
            -> $ List EdnValue
        'twig-val-kind $ %{} 'CodeEntry (:doc "|Return kind label for a closed TwigVal")
          :code $ quote $ defn twig-val-kind (v)
            match v
              (:nil) |nil
              (:bool _) |bool
              (:number _) |number
              (:string _) |string
              (:tag _) |tag
              (:list _) |list
              (:map _) |map
          :schema $ quote $ Fn TwigVal (-> String)
        'twig-val= $ %{} 'CodeEntry (:doc "|Structural equality on closed TwigVal trees")
          :code $ quote $ defn twig-val= (a b)
            match a
              (:nil)
                match b
                  (:nil) true
                  _ false
              (:bool ba)
                match b
                  (:bool bb) (&= ba bb)
                  _ false
              (:number na)
                match b
                  (:number nb) (&= na nb)
                  _ false
              (:string sa)
                match b
                  (:string sb) (&= sa sb)
                  _ false
              (:tag ta)
                match b
                  (:tag tb) (&= ta tb)
                  _ false
              (:list xs)
                match b
                  (:list ys)
                    if
                      &= (&list:count xs) (&list:count ys)
                      twig-list= xs ys 0 $ &list:count xs
                      , false
                  _ false
              (:map xs)
                match b
                  (:map ys) (twig-entries= xs ys)
                  _ false
          :schema $ quote $ Fn TwigVal TwigVal (-> Bool)
        'unique-twig-key $ %{} 'CodeEntry
          :doc "|Preserve TwigKey when unused or disambiguate projected key collisions"
          :code $ quote $ defn unique-twig-key (entries k)
            if (twig-map-has? entries k) (unique-twig-key-loop entries k 1) k
          :schema $ quote $ Fn (List TwigEntry) TwigKey (-> TwigKey)
        'unique-twig-key-loop $ %{} 'CodeEntry
          :doc "|Find the first unused suffixed TwigKey when a projected key collides"
          :code $ quote $ defn unique-twig-key-loop (entries base suffix)
            let
                suffix-str $ &str:concat |# $ fmt-edn-num suffix
                candidate $ match base
                  (:tag t)
                    TwigKey :tag $ &str:concat t suffix-str
                  (:string s)
                    TwigKey :string $ &str:concat s suffix-str
                  (:number n)
                    TwigKey :string $ &str:concat (fmt-edn-num n) suffix-str
              if (twig-map-has? entries candidate)
                recur entries base $ &+ suffix 1
                , candidate
          :schema $ quote $ Fn (List TwigEntry) TwigKey Number (-> TwigKey)
        'unit->twig-val $ %{} 'CodeEntry (:doc "|Convert Unit into TwigVal :nil")
          :code $ quote $ defn unit->twig-val (_u) (TwigVal :nil)
          :schema $ quote $ Fn Unit (-> TwigVal)
        'wrap-key-updates $ %{} 'CodeEntry
          :doc "|Append TwigChange items wrapped with :update k into acc"
          :code $ quote $ defn wrap-key-updates (k cs idx acc)
            if
              &>= idx $ &list:count cs
              , acc $ recur k cs (&+ idx 1)
                append acc $ TwigChange :update k $ &list:nth cs idx
          :schema $ quote $ Fn TwigKey (List TwigChange) Number (List TwigChange)
            -> $ List TwigChange
      :ns $ %{} 'NsEntry
        :doc "|Closed-type structural diff and Cirru EDN patch formatter for Native, JS, and WASM"
        :code $ quote $ ns recollect.edn-diff
    'recollect.util $ %{} 'FileEntry
      :defs $ {}
        '=seq $ %{} 'CodeEntry
          :doc "|Check if two sequences are equal by comparing elements one by one using identical?."
          :code $ quote $ defn =seq (xs ys)
            match (destruct-list xs)
              (:none) (empty? ys)
              (:some x0 xss)
                match (destruct-list ys)
                  (:none) false
                  (:some y0 yss)
                    if (identical? x0 y0) (recur xss yss) false
          :examples $ [] $ quote
            =seq ([] 1 2 3) ([] 1 2 3)
          :schema $ quote $ Fn (List Left) (List Right) (-> Bool) (:generics Left Right)
        'compare $ %{} 'CodeEntry
          :doc "|Compare two numbers. Returns -1 if x < y, 1 if x > y, otherwise 0; preserves the existing unordered-NaN behavior."
          :code $ quote $ defn compare (x y)
            cond
                &< x y
                , -1
              (&> x y) 1
              true 0
          :examples $ [] $ quote (compare 1 2)
          :schema $ quote $ Fn Number Number (-> Number)
        'vec-add $ %{} 'CodeEntry
          :doc "|Append vector ys to vector xs. Returns a new vector with all elements from xs followed by all elements from ys."
          :code $ quote $ defn vec-add (xs ys)
            match (destruct-list ys)
              (:none) xs
              (:some y0 yss)
                recur (xs .append y0) yss
          :examples $ [] $ quote
            vec-add ([] 1 2) ([] 3 4)
          :schema $ quote $ Fn (List T) (List T)
            -> $ List T
            :generics T
          :tests $ [] $ %{} 'TestEntry (:name |appends-immutable-lists)
            :code $ quote $ do
              let
                  empty-numbers $ assert-type ([]) (List Number)
                assert |empty-left-is-identity $ &= ([] 5 6)
                  vec-add empty-numbers $ [] 5 6
                assert |empty-right-is-identity $ &= ([] 1 2)
                  vec-add ([] 1 2) empty-numbers
              assert |values-are-appended-in-order $ &=
                [] 1 2 3 4 5 6 7 8
                vec-add ([] 1 2 3 4) ([] 5 6 7 8)
            :tags $ #{} :unit
      :ns $ %{} 'NsEntry $ :code
        quote $ ns recollect.util
