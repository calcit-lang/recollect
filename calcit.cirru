
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |recollect
  :entries $ {}
    :default $ {} (:description |) (:init-fn 'recollect.app.main/main!) (:mode :js) (:reload-fn 'recollect.app.main/reload!) (:target :browser)
      :feature-policy $ {}
      :modules $ [] |respo.calcit/ |respo-ui.calcit/ |respo-value.calcit/ |js-ffi/
      :type-slots $ {} $ :dispatch-op 'recollect.app.updater/Op
    :test $ {} (:description |) (:init-fn 'recollect.app.main/test!) (:mode :native) (:reload-fn 'recollect.app.main/test!) (:target :native)
      :feature-policy $ {}
      :modules $ [] |js-ffi/
      :type-slots $ {}
  :files $ {}
    'recollect.app.comp.container $ %{} 'FileEntry
      :defs $ {}
        'DemoTree $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion DemoTree Number String Tag (List DemoTree) (Map Tag DemoTree)
          :examples $ []
          :schema $ quote UnionDef
        'comp-container $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-container (data-twig client-store)
            let
                states $ .unwrap-or (get client-store :states) ({})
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
                            trim $ format-cirru-edn twig
                          (:none)
                            trim $ format-cirru-edn nil
                      space-x 8
                      pre $ {} (:class-name css-code-block)
                        :inner-text $ trim $ format-cirru-edn client-store
                    comp-value (>> states :value) client-store 0 make-states-op
                div ({})
                  let
                      changes $ diff-twig deep-a deep-b $ {}
                      changes2 $ diff-twig deep-a 1 $ {}
                    pre $ {}
                      :style $ {} (:line-height |1.4) (:margin "|0 8px")
                      :inner-text $ format-cirru-edn changes
          :examples $ []
          :schema $ quote $ Fn
            Option $ Map Tag T
            Map Tag Dynamic
            -> respo.schema/Component
            :generics T
            :features :state
            :open :reflect
          :tests $ [] $ %{} 'TestEntry (:name |option-display-keeps-original-nil-and-map-text)
            :code $ quote $ let
                verify $ fn (input expected)
                  hint-fn $ Fn
                    Option $ Map Tag Dynamic
                    , Dynamic (-> Unit) (:features :js-ffi)
                  let
                      html $ respo.memo/with-memo-frame $ fn ()
                        respo.render.html/make-string $ comp-container input $ {}
                          :states $ {}
                          :client-proof 3
                      text $ trim $ format-cirru-edn expected
                      first-section $ .unwrap $ .get (split html |</pre>) 0
                    assert |first-pre-contains-original-encoded-value $ ends-with? first-section $ str |> text
              verify None nil
              verify
                Some $ {} $ :display-proof 7
                {} $ :display-proof 7
              verify
                Some $ {}
                {}
            :tags $ #{} :app-js
        'css-code-block $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle css-code-block
            {} $ |$0 $ {} (:line-height |20px) (:margin 0) (:padding |8px) (:border-radius |4px)
              :background-color $ hsl 0 0 90
          :examples $ []
          :schema $ quote String
        'deep-a $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def deep-a
            {}
              :a $ {} $ :b
                [] 1 2 $ {} $ :c
                  {} (:kind :leaf) (:text |demo) (:time :a) (:by |me)
                    :children $ {} (:a 1) (:b 2)
              :aa1 2
          :examples $ []
          :schema $ quote $ Map Tag DemoTree
        'deep-b $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def deep-b
            {}
              :a $ {} $ :b
                [] 1 2 $ {} $ :c
                  {} (:kind :leaf) (:text |demo2) (:time 112) (:by |me2)
                    :children $ {} (:a 1) (:b 3)
              :aa1 4
          :examples $ []
          :schema $ quote $ Map Tag DemoTree
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns recollect.app.comp.container
          :require
            respo-ui.core :refer $ hsl
            respo-ui.core :as ui
            respo.core :refer $ defcomp >> <> span div pre memo-comp-by
            respo.css :refer $ defstyle
            respo.comp.space :refer $ space-x
            recollect.app.comp.panel :refer $ comp-panel
            respo-value.comp.value :refer $ comp-value
            recollect.diff :refer $ diff-twig
            recollect.app.updater :refer $ make-states-op
    'recollect.app.comp.panel $ %{} 'FileEntry
      :defs $ {}
        'ButtonAction $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum ButtonAction (:direct recollect.app.updater/Op)
            :random $ Fn Number $ -> recollect.app.updater/Op
          :examples $ []
          :schema $ quote EnumDef
        'comp-panel $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-panel ()
            div ({})
              div
                {} $ :style style-line
                render-button "|Change lit-0" $ ButtonAction :random $ fn (n)
                  hint-fn $ Fn Number $ -> recollect.app.updater/Op
                  recollect.app.updater/Op :lit-0 n
                space-x 8
                render-button "|Change lit-1" $ ButtonAction :random $ fn (n)
                  hint-fn $ Fn Number $ -> recollect.app.updater/Op
                  recollect.app.updater/Op :lit-1 n
              div
                {} $ :style style-line
                render-button "|Change map-0" $ ButtonAction :random $ fn (n)
                  hint-fn $ Fn Number $ -> recollect.app.updater/Op
                  recollect.app.updater/Op :map-0 n
                space-x 8
                render-button "|Remove map-0" $ ButtonAction :direct $ recollect.app.updater/Op :map-0-rm
              div
                {} $ :style style-line
                render-button "|Change vec-0" $ ButtonAction :random $ fn (n)
                  hint-fn $ Fn Number $ -> recollect.app.updater/Op
                  recollect.app.updater/Op :vec-0 n
                space-x 8
                render-button "|Remove vec-0" $ ButtonAction :direct $ recollect.app.updater/Op :vec-0-rm
              div
                {} $ :style style-line
                render-button "|Change vec-0" $ ButtonAction :random $ fn (n)
                  hint-fn $ Fn Number $ -> recollect.app.updater/Op
                  recollect.app.updater/Op :vec-0 n
                space-x 8
                render-button "|Change vec-0 remove" $ ButtonAction :direct $ recollect.app.updater/Op :vec-0-rm
              div
                {} $ :style style-line
                render-button "|Change set-0" $ ButtonAction :random $ fn (n)
                  hint-fn $ Fn Number $ -> recollect.app.updater/Op
                  recollect.app.updater/Op :set-0 n
                space-x 8
                render-button "|Change set-0 remove" $ ButtonAction :direct $ recollect.app.updater/Op :set-0-rm
              div
                {} $ :style style-line
                render-button "|Change date" $ ButtonAction :direct $ recollect.app.updater/Op :date
              div
                {} $ :style style-line
                render-button "|Change types" $ ButtonAction :random $ fn (n)
                  hint-fn $ Fn Number $ -> recollect.app.updater/Op
                  recollect.app.updater/Op :types n
          :examples $ []
          :schema $ quote $ Fn (-> respo.schema/Component)
        'on-click $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn on-click (action)
            fn (e dispatch!)
              hint-fn $ Fn respo.schema/RespoEvent
                Fn recollect.app.updater/Op $ -> Unit
                -> Unit
                :features :js-ffi
              match action
                (:direct op) (dispatch! op)
                (:random make-op)
                  dispatch! $ make-op $ round
                    * 100 $ js-ffi.contract/expect-number |Math.random $ js/Math.random
          :examples $ []
          :schema $ quote $ Fn ButtonAction
            -> $ Fn respo.schema/RespoEvent
              Fn recollect.app.updater/Op $ -> Unit
              -> Unit
              :features :js-ffi
            :features :js-ffi
        'render-button $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn render-button (title op)
            div $ {} (:style ui/button) (:inner-text title)
              :on-click $ on-click op
          :examples $ []
          :schema $ quote $ Fn String ButtonAction (-> respo.schema/Element) (:features :js-ffi)
        'style-line $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def style-line
            {} $ :height |40px
          :examples $ []
          :schema $ quote $ Map Tag String
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns recollect.app.comp.panel
          :require
            hsl.core :refer $ hsl
            respo-ui.core :as ui
            respo.core :refer $ defcomp <> span div
            respo.comp.space :refer $ space-x
    'recollect.app.config $ %{} 'FileEntry
      :defs $ {}
        'dev? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def dev? true
          :examples $ []
          :schema $ quote Bool
        'site $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def site
            {} (:dev-ui |http://localhost:8100/main-fonts.css) (:release-ui |http://cdn.tiye.me/favored-fonts/main-fonts.css) (:cdn-url |http://cdn.tiye.me/recollect/) (:cdn-folder |tiye.me:cdn/recollect) (:title |Recollect) (:icon |http://cdn.tiye.me/logo/cirru.png) (:storage-key |recollect) (:upload-folder |tiye.me:repo/Cumulo/recollect/)
          :examples $ []
          :schema $ quote $ Map Tag String
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns recollect.app.config
    'recollect.app.main $ %{} 'FileEntry
      :defs $ {}
        '*client-store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *client-store schema/store
          :examples $ []
          :schema $ quote $ Ref (Map Tag Dynamic) (:open :cache)
        '*data-twig $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *data-twig
            assert-type None $ Option $ Map Tag Dynamic
          :examples $ []
          :schema $ quote $ Ref
            Option $ Map Tag Dynamic
            :open :cache
        '*store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *store
            &merge schema/store $ {} (:lit-0 1)
              :vec-0 $ [] $ {} (:a 1)
              :vec-0 $ [] $ {} (:a 1)
              :set-0 $ #{} 1 :a
              :map-0 $ {} $ :x 0
              :in-map $ {} (:lit-1 1)
                :vec-1 $ [] $ {} (:a 1)
              :date $ {} (:year 2016) (:month 10)
              :user $ {} $ :name |Chen
              :types $ {} (:name 1) (|name 2)
          :examples $ []
          :schema $ quote $ Ref (Map Tag Dynamic) (:open :cache)
        'dispatch! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn dispatch! (op)
            when (and config/dev?)
              shared/console-log! $ str |Dispatch: op
            reset! *store $ next-store op
            , &unit
          :examples $ []
          :schema $ quote $ Fn recollect.app.updater/Op (-> Unit) (:features :io :js-ffi :state)
        'main! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn main! () (calcit.js/load-console-formatter!)
            println "|Running mode:" $ if config/dev? |dev |release
            if
              .some? $ browser/query-selector |meta.respo-ssr
              render-app! realize-ssr!
            render-app! render!
            add-watch! *store :changes $ fn (store prev) (render-data-twig!)
            add-watch! *client-store :changes $ fn (client-store prev) (render-app! render!)
            ; render-data-twig!
            println "|app started!"
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'next-client-store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn next-client-store (changes)
            decode-map-as (patch-twig @*client-store changes) (Map Tag Dynamic)
          :examples $ []
          :schema $ quote $ Fn
            List $ schema/ChangeOp Dynamic Dynamic
            -> $ Map Tag Dynamic
            :features :state
            :open :reflect
        'next-data-twig $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn next-data-twig () (twig-container @*store)
          :examples $ []
          :schema $ quote $ Fn
            -> $ Map Tag Dynamic
            :features :state
            :open :reflect
        'next-store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn next-store (op) (updater @*store op)
          :examples $ []
          :schema $ quote $ Fn recollect.app.updater/Op
            -> $ Map Tag Dynamic
            :features :io :js-ffi :state
            :open :reflect
        'reload! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn reload! ()
            if (js-nullish? build-errors)
              do (remove-watch! *store :changes) (remove-watch! *client-store :changes) (clear-cache!)
                add-watch! *store :changes $ fn (store prev) (render-data-twig!)
                add-watch! *client-store :changes $ fn (client-store prev) (render-app! render!)
                clear-twig-caches!
                ; render-data-twig!
                render-app! render!
                hud! |ok~ |Ok
              hud! |error build-errors
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn render-app! (renderer)
            render-memo/with-memo-frame $ fn () $ renderer
              .unwrap $ respo.ffi.browser/query-selector |.app
              comp-container @*data-twig @*client-store
              , dispatch!
            , &unit
          :examples $ []
          :schema $ quote $ Fn
            Fn respo.dom/DomElement respo.schema/Component
              Fn recollect.app.updater/Op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :js-ffi :state
            -> Unit
            :features :io :js-ffi :state
        'render-data-twig! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn render-data-twig! ()
            let
                data-twig $ twig-container @*store
                options $ {} $ :key :id
                changes $ match @*data-twig
                  (:some previous) (diff-twig previous data-twig options)
                  (:none)
                    [] $ schema/change-op :replace data-twig
              shared/console-log! $ str |Changes changes
              ; println "|Data twig:" data-twig
              reset! *data-twig $ Some $ next-data-twig
              reset! *client-store $ next-client-store changes
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :js-ffi :state)
        'test! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test! ()
            let
                old $ {} (:id 1)
                  :items $ [] 1 2 3
                updated $ {} (:id 1)
                  :items $ [] 1 6 7
                changes $ diff-twig old updated $ {} (:key :id)
              assert |JS-diff-and-patch-roundtrip $ &= updated $ patch-twig old changes
              let
                  bounded-outcome $ diff-twig-budgeted old updated
                    {} $ :key :id
                    recollect.diff/DiffBudget :max-visited None :max-emitted None
                match bounded-outcome
                  (:complete bounded-changes stats)
                    do
                      assert |JS-budgeted-diff-matches-legacy $ &= changes bounded-changes
                      assert |JS-budgeted-diff-counts-work $ &> (:visited-nodes stats) 0
                  _ $ assert |JS-budgeted-diff-must-complete false
              assert= &unit $ memo/reset-twig-memo!
              assert= &unit $ memo/begin-twig-frame!
              assert= &unit $ memo/finish-twig-frame!
              assert= &unit $ clear-twig-caches!
              , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :js-ffi :state)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns recollect.app.main
          :require
            respo.core :refer $ render! clear-cache! realize-ssr!
            recollect.app.comp.container :refer $ comp-container
            cljs.reader :refer $ read-string
            recollect.app.twig.container :refer $ twig-container
            recollect.diff :refer $ diff-twig diff-twig-budgeted
            recollect.patch :refer $ patch-twig
            recollect.app.updater :refer $ updater
            recollect.schema :as schema
            recollect.app.config :as config
            recollect.twig :refer $ clear-twig-caches!
            |./calcit.build-errors.mjs :default build-errors
            |bottom-tip :default hud!
            js-ffi.browser :as browser
            js-ffi.shared :as shared
            recollect.memo :as memo
            respo.memo :as render-memo
    'recollect.app.twig.container $ %{} 'FileEntry
      :defs $ {}
        'normalize-field $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn normalize-field (field)
            match field
              (:none) None
              (:some value)
                if (identical? value nil) None $ Some value
          :examples $ []
          :schema $ quote $ Fn (Option T)
            -> $ Option T
            :generics T
          :tests $ [] $ %{} 'TestEntry (:name |retains-concrete-payload-types)
            :code $ quote $ let
                number $ fn ()
                  hint-fn $ Fn $ -> (Option Number)
                  normalize-field $ Some 0
                text $ fn ()
                  hint-fn $ Fn $ -> (Option String)
                  normalize-field $ Some |
              assert= (Some 0) (number)
              assert= (Some |) (text)
            :tags $ #{} :unit
        'twig-card $ %{} 'CodeEntry
          :doc "|演示 wire Map 的构造边界。内部使用 Option；写入 Map 时只放有值的 :user/:date，none 和 some nil 都不写这个键。"
          :code $ quote $ defn twig-card (user date)
            let
                with-field $ fn (m k field)
                  hint-fn $ Fn (Map Tag Dynamic) Tag (Option T)
                    -> $ Map Tag Dynamic
                    :generics T
                  match field
                    (:some value)
                      if (identical? value nil) m $ .assoc m k value
                    (:none) m
              -> ({}) (with-field :user user) (with-field :date date)
          :examples $ []
          :schema $ quote $ Fn (Option User) (Option Date)
            -> $ Map Tag Dynamic
            :generics User Date
            :open :reflect
          :tests $ [] $ %{} 'TestEntry (:name |writes-only-present-fields)
            :code $ quote $ let
                absent $ twig-card None None
                explicit-nil $ twig-card (Some nil) (Some nil)
                values $ twig-card (Some false) (Some 0)
                empty-value $ twig-card (Some |) None
              assert= false $ .contains-key? absent :user
              assert= false $ .contains-key? absent :date
              assert |none-leaves-the-key-out $ &= ({}) absent
              assert |explicit-nil-keeps-original-wire-value $ &= absent explicit-nil
              assert |false-and-zero-are-not-absent $ &=
                {} (:user false) (:date 0)
                , values
              assert |empty-string-is-not-absent $ &=
                {} $ :user |
                , empty-value
            :tags $ #{} :unit
        'twig-container $ %{} 'CodeEntry
          :doc "|使用类型化二参数 memo 保留 Map 返回合同。缺失与显式 nil 在 memo 前规范为同一 none，以保留旧缓存命中和 identity；false/0/空串保留为 some。其他 store 字段原样保留。"
          :code $ quote $ defn twig-container (store)
            merge store $ {} $ :card
              memo-twig-by2 :card twig-card
                normalize-field $ get store :user
                normalize-field $ get store :date
          :examples $ []
          :schema $ quote $ Fn (Map Tag Dynamic)
            -> $ Map Tag Dynamic
            :features :state
            :open :reflect
          :tests $ []
            %{} 'TestEntry (:name |missing-and-nil-keep-card-cache-identity)
              :code $ quote $ do (recollect.memo/reset-twig-memo!)
                let
                    absent $ twig-container $ {} (:extra 7)
                    explicit-nil $ twig-container $ {} (:extra 8) (:user nil) (:date nil)
                    absent-card $ .unwrap $ get absent :card
                    nil-card $ .unwrap $ get explicit-nil :card
                  assert |same-card-cache-entry $ identical? absent-card nil-card
                  assert |absent-wire-fields $ &= ({}) absent-card
                  assert= 7 $ decode-map-as
                    .unwrap $ get absent :extra
                    , 'Number
                  assert= 8 $ decode-map-as
                    .unwrap $ get explicit-nil :extra
                    , 'Number
                  assert= false $ .contains-key? absent :user
                  assert= true $ .contains-key? explicit-nil :user
                recollect.memo/reset-twig-memo!
              :tags $ #{} :unit
            %{} 'TestEntry (:name |false-zero-and-empty-keep-values-and-cache)
              :code $ quote $ let
                  verify $ fn (value)
                    hint-fn $ Fn T (-> Unit) (:generics T)
                    recollect.memo/reset-twig-memo!
                    let
                        store $ {} (:user value) (:date value) (:extra 9)
                        first-twig $ twig-container store
                        again $ twig-container store
                        empty-twig $ twig-container $ {}
                        first-card $ .unwrap $ get first-twig :card
                      assert |payload-preserved $ &=
                        {} (:user value) (:date value)
                        , first-card
                      assert |same-payload-keeps-card-identity $ identical? first-card $ .unwrap (get again :card)
                      assert |nil-is-distinct-from-present-value $ not $ identical? first-card
                        .unwrap $ get empty-twig :card
                      assert= 9 $ decode-map-as
                        .unwrap $ get first-twig :extra
                        , 'Number
                    recollect.memo/reset-twig-memo!
                verify false
                verify 0
                verify |
              :tags $ #{} :unit
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns recollect.app.twig.container
          :require $ recollect.memo :refer $ memo-twig-by2
    'recollect.app.updater $ %{} 'FileEntry
      :defs $ {}
        'DemoCursorKey $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion DemoCursorKey Tag String Number Bool Symbol (List DemoCursorKey)
          :examples $ []
          :schema $ quote UnionDef
        'Op $ %{} 'CodeEntry
          :doc "|Dispatch Op of the demo app, bound to the :dispatch-op type slot."
          :code $ quote $ defenum Op
            :states (List respo.schema/StateValue) respo.schema/StateValue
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
          :examples $ []
          :schema $ quote EnumDef
        'make-states-op $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn make-states-op (cursor next-state) (Op :states cursor next-state)
          :examples $ []
          :schema $ quote $ Fn (List respo.schema/StateValue) (Map Tag respo.schema/StateValue) (-> Op)
        'updater $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn updater (store op)
            match op
              (:states cursor s)
                .assoc store :states $ respo.cursor/update-state-tree
                  .unwrap-or (get store :states) ({})
                  , cursor s
              (:lit-0 d) (.assoc store :lit-0 d)
              (:lit-1 d)
                .assoc store :in-map $ .assoc
                  decode-map-as
                    .unwrap $ get store :in-map
                    Map Tag Dynamic
                  , :lit-1 d
              (:map-0 d)
                .assoc store :map-0 $ .assoc
                  decode-map-as
                    .unwrap $ get store :map-0
                    Map Tag Dynamic
                  , :y d
              (:map-0-rm)
                .assoc store :map-0 $ .dissoc
                  decode-map-as
                    match (get store :map-0)
                      (:some v)
                        if
                          or (identical? nil v) (identical? false v)
                          {}
                          , v
                      (:none) ({})
                    Map Tag Dynamic
                  , :y
              (:vec-0 d)
                .assoc store :vec-0 $ .append
                  .append
                    decode-map-as
                      .unwrap $ get store :vec-0
                      List Dynamic
                    , d
                  , :cursor
              (:vec-0-rm)
                .assoc store :vec-0 $ .butlast $ decode-map-as
                  .unwrap $ get store :vec-0
                  List Dynamic
              (:set-0 d)
                .assoc store :set-0 $ &union
                  decode-map-as
                    .unwrap $ get store :set-0
                    Set Dynamic
                  #{} d
              (:set-0-rm)
                match (get store :set-0)
                  (:none) (raise |Expected-set-for-set-0)
                  (:some raw)
                    match
                      try-decode-map-as raw $ Set Dynamic
                      (:ok items)
                        .assoc store :set-0 $ match (.destruct items)
                          (:some _item rest) rest
                          (:none) items
                      (:err _) (raise |Expected-set-for-set-0)
              (:date)
                let
                    date $ decode-map-as
                      match (get store :date)
                        (:some v)
                          if
                            or (identical? nil v) (identical? false v)
                            {}
                            , v
                        (:none) ({})
                      Map Tag Dynamic
                  .assoc store :date $ .assoc date :month $ inc
                    decode-map-as
                      match (get date :month)
                        (:some v)
                          if
                            or (identical? nil v) (identical? false v)
                            , 0 v
                        (:none) 0
                      , 'Number
              (:types d)
                .assoc store :types $ .assoc
                  decode-map-as
                    .unwrap $ get store :types
                    Map Dynamic Dynamic
                  , d true
              _ $ do (eprintln "|Unhandled op:" op) store
          :examples $ []
          :schema $ quote $ Fn (Map Tag Dynamic) Op
            -> $ Map Tag Dynamic
            :features :io
            :open :reflect
          :tests $ []
            %{} 'TestEntry (:name |required-fields-reject-missing-and-nil)
              :code $ quote $ let
                  verify $ fn (key op expected)
                    hint-fn $ Fn Tag Op String $ -> Unit
                    assert |missing-field-is-rejected $ try
                      do
                        updater ({}) op
                        , false
                      fn (error) true
                    assert= expected $ try
                      do
                        updater
                          {} $ key nil
                          , op
                        raise |unexpected-success
                      fn (error) error
                verify :in-map (:: :lit-1 1) "|decode-map-as failed at $: expected map, got nil"
                verify :map-0 (:: :map-0 1) "|decode-map-as failed at $: expected map, got nil"
                verify :vec-0 (:: :vec-0 1) "|decode-map-as failed at $: expected list, got nil"
                verify :vec-0 (:: :vec-0-rm) "|decode-map-as failed at $: expected list, got nil"
                verify :set-0 (:: :set-0 1) "|decode-map-as failed at $: expected set, got nil"
                verify :types (:: :types 1) "|decode-map-as failed at $: expected map, got nil"
              :tags $ #{} :unit
            %{} 'TestEntry
              :name |existing-truthy-defaults-and-errors-are-preserved
              :code $ quote $ let
                  verify $ fn (value)
                    hint-fn $ Fn Dynamic $ -> Unit
                    assert |map-removal-fallback $ &=
                      {} $ :map-0 $ {}
                      updater
                        {} $ :map-0 value
                        :: :map-0-rm
                    assert |date-fallback $ &=
                      {} $ :date $ {} (:month 1)
                      updater
                        {} $ :date value
                        :: :date
                    assert |month-fallback $ &=
                      {} $ :date $ {} (:month 1)
                      updater
                        {} $ :date $ {} (:month value)
                        :: :date
                verify nil
                verify false
                assert |missing-map-removal $ &=
                  {} $ :map-0 $ {}
                  updater ({}) (:: :map-0-rm)
                assert |missing-date $ &=
                  {} $ :date $ {} (:month 1)
                  updater ({}) (:: :date)
                assert |missing-month-and-other-fields $ &=
                  {} (:extra 4)
                    :date $ {} (:year 2026) (:month 1)
                  updater
                    {} (:extra 4)
                      :date $ {} $ :year 2026
                    :: :date
                assert |zero-month-is-a-number $ &=
                  {} $ :date $ {} (:month 1)
                  updater
                    {} $ :date $ {} (:month 0)
                    :: :date
                assert |normal-month-increments $ &=
                  {} $ :date $ {} (:month 3)
                  updater
                    {} $ :date $ {} (:month 2)
                    :: :date
                assert= "|decode-map-as failed at $: expected map, got number" $ try
                  do
                    updater
                      {} $ :date 0
                      :: :date
                    raise |unexpected-success
                  fn (error) error
                assert= "|decode-map-as failed at $: expected map, got string" $ try
                  do
                    updater
                      {} $ :map-0 |
                      :: :map-0-rm
                    raise |unexpected-success
                  fn (error) error
                assert= "|decode-map-as failed at $: expected number, got string" $ try
                  do
                    updater
                      {} $ :date $ {} (:month |)
                      :: :date
                    raise |unexpected-success
                  fn (error) error
              :tags $ #{} :unit
            %{} 'TestEntry (:name |set-removal-distinguishes-empty-and-invalid)
              :code $ quote $ let
                  verify $ fn (value)
                    hint-fn $ Fn Dynamic $ -> Unit
                    assert= |Expected-set-for-set-0 $ try
                      do
                        updater
                          {} $ :set-0 value
                          :: :set-0-rm
                        raise |unexpected-success
                      fn (error) error
                verify nil
                verify false
                verify 0
                verify |
                assert= |Expected-set-for-set-0 $ try
                  do
                    updater ({}) (:: :set-0-rm)
                    raise |unexpected-success
                  fn (error) error
                assert |empty-set-stays-empty $ &=
                  {} $ :set-0 $ #{}
                  updater
                    {} $ :set-0 $ #{}
                    :: :set-0-rm
                assert |nil-element-is-present $ &=
                  {} $ :set-0 $ #{}
                  updater
                    {} $ :set-0 $ #{} nil
                    :: :set-0-rm
                assert |false-element-is-present $ &=
                  {} $ :set-0 $ #{}
                  updater
                    {} $ :set-0 $ #{} false
                    :: :set-0-rm
              :tags $ #{} :unit
            %{} 'TestEntry (:name |preserves-heterogeneous-value-cursor)
              :code $ quote $ let
                  key $ [] 1 2
                  next $ updater
                    {} $ :states $ {}
                    recollect.app.updater/Op :states ([] :value false key) :expanded
                assert= (Result :ok :expanded)
                  get-in next $ [] :states :value false key :data
              :tags $ #{} :unit
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns recollect.app.updater
          :require $ respo.cursor :refer $ update-states
    'recollect.bench $ %{} 'FileEntry
      :defs $ {}
        'bench! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn bench! () (run-bench!)
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi)
        'bench-fn $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn bench-fn (label n f)
            let
                t0 $ monotonic-time-ms
                _ $ reduce (range n) &unit $ fn (acc i) (f) &unit
                t1 $ monotonic-time-ms
                elapsed $ - t1 t0
                per-iter $ / elapsed n
              println $ str label "|: " n "|x => " elapsed "|ms total, " per-iter |ms/iter
            , &unit
          :examples $ []
          :schema $ quote $ Fn String Number
            Fn $ -> R
            -> Unit
            :generics R
            :features :io :js-ffi
        'json-value->raw $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn json-value->raw (value)
            match value
              (:null) nil
              (:bool b) b
              (:number n) n
              (:string s) s
              (:array xs) (map xs json-value->raw)
              (:object m)
                .fold (map-entries m)
                  assert-type ({}) (Map Tag Dynamic)
                  fn (acc entry)
                    hint-fn $ Fn (Map Tag Dynamic) (MapEntry String JsonValue)
                      -> $ Map Tag Dynamic
                    .assoc acc
                      to-tag $ :key entry
                      json-value->raw $ :value entry
          :examples $ []
          :schema $ quote $ Fn JsonValue (-> Dynamic) (:open :decode)
        'print-sep $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn print-sep () (println "|─────────────────────────────────────────")
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi)
        'run-bench! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn run-bench! ()
            let
                fixture-dir |/Users/chenyong/repo/cumulo/recollect.mbt/bench/fixtures
                _ $ println $ str "|Loading fixtures from " fixture-dir |...
                base $ json-value->raw $ .unwrap
                  json:parse $ read-file $ str fixture-dir |/state_base.json
                single-msg $ json-value->raw $ .unwrap
                  json:parse $ read-file $ str fixture-dir |/state_single_msg.json
                bulk-status $ json-value->raw $ .unwrap
                  json:parse $ read-file $ str fixture-dir |/state_bulk_status.json
                new-thread $ json-value->raw $ .unwrap
                  json:parse $ read-file $ str fixture-dir |/state_new_thread.json
                reorder $ json-value->raw $ .unwrap
                  json:parse $ read-file $ str fixture-dir |/state_reorder.json
                _ $ println "|All fixtures loaded"
                _ $ print-sep
                opts $ {} $ :key :id
                diff-s $ diff-twig base single-msg opts
                diff-b $ diff-twig base bulk-status opts
                diff-t $ diff-twig base new-thread opts
                diff-r $ diff-twig base reorder opts
                _ $ println "|Pre-computed patch sizes:"
                _ $ println $ str "|  single_msg  patch ops: " (.len diff-s)
                _ $ println $ str "|  bulk_status patch ops: " (.len diff-b)
                _ $ println $ str "|  new_thread  patch ops: " (.len diff-t)
                _ $ println $ str "|  reorder     patch ops: " (.len diff-r)
                _ $ print-sep
                iters-diff 10
                _ $ println $ str "|=== diff-twig (" iters-diff "|x each) ==="
                _ $ bench-fn "|single_msg  diff" iters-diff $ fn () (diff-twig base single-msg opts)
                _ $ bench-fn "|bulk_status diff" iters-diff $ fn () (diff-twig base bulk-status opts)
                _ $ bench-fn "|new_thread  diff" iters-diff $ fn () (diff-twig base new-thread opts)
                _ $ bench-fn "|reorder     diff" iters-diff $ fn () (diff-twig base reorder opts)
                _ $ print-sep
                iters-patch 30
                _ $ println $ str "|=== patch-twig (" iters-patch "|x each) ==="
                _ $ bench-fn "|single_msg  patch" iters-patch $ fn () (patch-twig base diff-s)
                _ $ bench-fn "|bulk_status patch" iters-patch $ fn () (patch-twig base diff-b)
                _ $ bench-fn "|new_thread  patch" iters-patch $ fn () (patch-twig base diff-t)
                _ $ bench-fn "|reorder     patch" iters-patch $ fn () (patch-twig base diff-r)
                _ $ print-sep
                iters-rt 5
                _ $ println $ str "|=== diff+patch round-trip (" iters-rt "|x each) ==="
                _ $ bench-fn "|single_msg  rt" iters-rt $ fn ()
                  patch-twig base $ diff-twig base single-msg opts
                _ $ bench-fn "|bulk_status rt" iters-rt $ fn ()
                  patch-twig base $ diff-twig base bulk-status opts
                _ $ bench-fn "|new_thread  rt" iters-rt $ fn ()
                  patch-twig base $ diff-twig base new-thread opts
                _ $ bench-fn "|reorder     rt" iters-rt $ fn ()
                  patch-twig base $ diff-twig base reorder opts
                _ $ print-sep
              println |Done.
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns recollect.bench
          :require
            recollect.diff :refer $ diff-twig
            recollect.patch :refer $ patch-twig
    'recollect.diff $ %{} 'FileEntry
      :defs $ {}
        'DiffBudget $ %{} 'CodeEntry
          :doc "|Deterministic traversal limits. none means unlimited for that dimension."
          :code $ quote $ defstruct DiffBudget
            :max-visited $ Option Number
            :max-emitted $ Option Number
          :examples $ []
          :schema $ quote StructDef
        'DiffBudgetReason $ %{} 'CodeEntry
          :doc "|The first deterministic work dimension that exceeded its configured maximum."
          :code $ quote $ defenum DiffBudgetReason (:visited-nodes) (:emitted-ops)
          :examples $ []
          :schema $ quote EnumDef
        'DiffOutcome $ %{} 'CodeEntry
          :doc "|Atomic result of a bounded diff. BudgetExceeded never carries a partial patch batch."
          :code $ quote $ defenum DiffOutcome (:generics K V)
            :complete
              List $ recollect.schema/ChangeOp K V
              , recollect.diff/DiffStats
            :budget-exceeded recollect.diff/DiffBudgetReason recollect.diff/DiffStats
          :examples $ []
          :schema $ quote EnumDef
        'DiffStats $ %{} 'CodeEntry
          :doc "|Work consumed by one isolated diff call. Emitted counts operation-construction units, including intermediate nodes later normalized into parent operations."
          :code $ quote $ defstruct DiffStats (:visited-nodes Number) (:emitted-ops Number)
          :examples $ []
          :schema $ quote StructDef
        'DiffWorkState $ %{} 'CodeEntry
          :doc "|Per-call internal mutable counter state; never escapes the bounded entry."
          :code $ quote $ defstruct DiffWorkState (:budget recollect.diff/DiffBudget) (:stats recollect.diff/DiffStats)
            :exceeded $ Option recollect.diff/DiffBudgetReason
          :examples $ []
          :schema $ quote StructDef
        'by-key $ %{} 'CodeEntry
          :doc "|Compare two key-value pairs by their keys. Used for sorting map entries."
          :code $ quote $ defn by-key (x y)
            if
              and (enum? x) (enum? y)
              &compare (&enum:nth x 0) (&enum:nth y 0)
              raise "|by-key expects two Enum entries"
          :examples $ [] $ quote
            by-key (:: :a 1) (:: :b 2)
          :schema $ quote $ Fn Left Right (-> Number) (:generics Left Right) (:open :reflect)
          :tests $ [] $ %{} 'TestEntry (:name |compares-enum-keys)
            :code $ quote $ do
              assert= -1 $ by-key (:: :a 1) (:: :b 2)
              assert= 0 $ by-key (:: :a 1) (:: :a 2)
              assert= (&compare :visited-nodes :index)
                by-key (DiffBudgetReason :visited-nodes) (recollect.patch/PatchPathSegment :index 0)
              assert= "|by-key expects two Enum entries" $ try
                by-key (:: :a 1) ({})
                fn (error) error
              assert= "|by-key expects two Enum entries" $ try
                by-key ({}) (:: :a 1)
                fn (error) error
        'consume-emitted! $ %{} 'CodeEntry
          :doc "|Consume one emitted-operation unit or record the first exceeded reason."
          :code $ quote $ defn consume-emitted! (state)
            let
                current $ deref state
              match (:exceeded current)
                (:some _) false
                (:none)
                  let
                      stats $ :stats current
                      next-count $ inc $ :emitted-ops stats
                      allowed? $ match
                        :max-emitted $ :budget current
                        (:none) true
                        (:some limit) (&<= next-count limit)
                    if allowed?
                      do
                        reset! state $ struct-with current $ :stats
                          struct-with stats $ :emitted-ops next-count
                        , true
                      do
                        reset! state $ struct-with current $ :exceeded
                          Some $ DiffBudgetReason :emitted-ops
                        , false
          :examples $ []
          :schema $ quote $ Fn (Ref DiffWorkState) (-> Bool) (:features :state)
        'consume-visited! $ %{} 'CodeEntry
          :doc "|Consume one visited-node unit or record the first exceeded reason."
          :code $ quote $ defn consume-visited! (state)
            let
                current $ deref state
              match (:exceeded current)
                (:some _) false
                (:none)
                  let
                      stats $ :stats current
                      next-count $ inc $ :visited-nodes stats
                      allowed? $ match
                        :max-visited $ :budget current
                        (:none) true
                        (:some limit) (&<= next-count limit)
                    if allowed?
                      do
                        reset! state $ struct-with current $ :stats
                          struct-with stats $ :visited-nodes next-count
                        , true
                      do
                        reset! state $ struct-with current $ :exceeded
                          Some $ DiffBudgetReason :visited-nodes
                        , false
          :examples $ []
          :schema $ quote $ Fn (Ref DiffWorkState) (-> Bool) (:features :state)
        'diff-map $ %{} 'CodeEntry
          :doc "|Internal function to compute diff between two maps. Collects :map-splice operations for removed and added entries."
          :code $ quote $ defn diff-map (a b options)
            let
                id-k $ get options :key
                ka $ match id-k
                  (:some k) (get a k)
                  (:none) (get a nil)
                kb $ match id-k
                  (:some k) (get b k)
                  (:none) (get b nil)
              if
                match ka
                  (:some va)
                    and
                      not $ identical? va nil
                      not $ &= ka kb
                  (:none) false
                [] $ schema/change-op :replace b
                let
                    triple $ &map:diff-triple a b
                    drop-keys $ &list:nth triple 0
                    new-diff $ &list:nth triple 1
                    common-triples $ &list:nth triple 2
                    splice-changes $ map-splice-changes drop-keys new-diff
                    init-acc splice-changes
                  diff-map-step init-acc common-triples options
          :examples $ []
          :schema $ quote $ Fn (Map Dynamic A) (Map Dynamic B) (Map Tag Tag)
            -> $ List $ schema/ChangeOp Dynamic Dynamic
            :generics A B
            :open :reflect
        'diff-map-budgeted $ %{} 'CodeEntry (:doc "|Budget-aware map diff.")
          :code $ quote $ defn diff-map-budgeted (state a b options)
            let
                id-k $ get options :key
                ka $ match id-k
                  (:some k) (get a k)
                  (:none) (get a nil)
                kb $ match id-k
                  (:some k) (get b k)
                  (:none) (get b nil)
              if
                match ka
                  (:some va)
                    and
                      not $ identical? va nil
                      not $ &= ka kb
                  (:none) false
                emit-change state $ schema/change-op :replace b
                let
                    triple $ &map:diff-triple a b
                    drop-keys $ &list:nth triple 0
                    new-diff $ &list:nth triple 1
                    common-triples $ &list:nth triple 2
                    splice-changes $ &let
                      changes $ map-splice-changes drop-keys new-diff
                      if (empty? changes) changes $ emit-change state $ .unwrap (.get changes 0)
                    init-acc splice-changes
                  if (diff-state-exceeded? state) init-acc $ diff-map-step-budgeted state init-acc common-triples options
          :examples $ []
          :schema $ quote $ Fn (Ref DiffWorkState) (Map Dynamic A) (Map Dynamic B) (Map Tag Tag)
            -> $ List $ schema/ChangeOp Dynamic Dynamic
            :generics A B
            :features :state
            :open :reflect
        'diff-map-step $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn diff-map-step (acc triples options)
            match (destruct-list triples)
              (:none) acc
              (:some triple rest-triples)
                let[] (k va vb) triple $ if
                  not $ &= va vb
                  let
                      child-changes $ diff-twig-iterate va vb options
                      wrapped $ wrap-pick k child-changes
                    diff-map-step (.concat acc wrapped) rest-triples options
                  diff-map-step acc rest-triples options
          :examples $ []
          :schema $ quote $ Fn
            List $ schema/ChangeOp Dynamic Dynamic
            List $ Tuple K V W
            Map Tag Tag
            -> $ List $ schema/ChangeOp Dynamic Dynamic
            :generics K V W
            :open :reflect
        'diff-map-step-budgeted $ %{} 'CodeEntry (:doc "|Budget-aware iteration over common map values.")
          :code $ quote $ defn diff-map-step-budgeted (state acc triples options)
            if (diff-state-exceeded? state) acc $ match (destruct-list triples)
              (:none) acc
              (:some triple rest-triples)
                let[] (k va vb) triple $ if
                  not $ &= va vb
                  let
                      child-changes $ diff-twig-iterate-budgeted state va vb options
                    if (diff-state-exceeded? state) acc $ let
                        wrapped $ wrap-pick-budgeted state k child-changes
                      diff-map-step-budgeted state (.concat acc wrapped) rest-triples options
                  diff-map-step-budgeted state acc rest-triples options
          :examples $ []
          :schema $ quote $ Fn (Ref DiffWorkState)
            List $ schema/ChangeOp Dynamic Dynamic
            List $ Tuple K V W
            Map Tag Tag
            -> $ List $ schema/ChangeOp Dynamic Dynamic
            :generics K V W
            :features :state
            :open :reflect
        'diff-record $ %{} 'CodeEntry
          :doc "|Internal function to compute a diff between two structs. Only diffs structs with the same definition."
          :code $ quote $ defn diff-record (a b options)
            if (identical? a b) ([])
              if (&struct:matches? a b)
                diff-record-step (empty-changes) 0
                  map
                    range $ &struct:count a
                    fn (index) (&struct:field-tag a index)
                  &struct:to-map a
                  &struct:to-map b
                  , options
                [] $ schema/change-op :replace b
          :examples $ []
          :schema $ quote $ Fn AnyStruct AnyStruct (Map Tag Tag)
            -> $ List $ schema/ChangeOp Dynamic Dynamic
            :open :reflect
          :tests $ [] $ %{} 'TestEntry (:name |preserves-field-order-and-replacement)
            :code $ quote $ let
                before $ DiffStats :visited-nodes 1 :emitted-ops 2
                after $ DiffStats :visited-nodes 3 :emitted-ops 4
                other $ DiffBudget :max-visited None :max-emitted None
                expected $ [] (schema/change-op :assoc :emitted-ops 4) (schema/change-op :assoc :visited-nodes 3)
                budget $ unlimited-diff-budget &unit
                limited $ DiffBudget :max-visited (Some 2) :max-emitted None
                replacement $ [] $ schema/change-op :replace other
              assert= expected $ diff-record before after $ {}
              assert= expected $ diff-record-budgeted (new-diff-state budget) before after $ {}
              assert= replacement $ diff-record before other $ {}
              assert= replacement $ diff-record-budgeted (new-diff-state budget) before other $ {}
              assert=
                DiffOutcome :budget-exceeded (DiffBudgetReason :visited-nodes) (DiffStats :visited-nodes 2 :emitted-ops 2)
                diff-twig-budgeted before after ({}) limited
            :tags $ #{} :unit
        'diff-record-budgeted $ %{} 'CodeEntry (:doc "|Budget-aware struct diff.")
          :code $ quote $ defn diff-record-budgeted (state a b options)
            if (identical? a b) ([])
              if (&struct:matches? a b)
                diff-record-step-budgeted state (empty-changes) 0
                  map
                    range $ &struct:count a
                    fn (index) (&struct:field-tag a index)
                  &struct:to-map a
                  &struct:to-map b
                  , options
                emit-change state $ schema/change-op :replace b
          :examples $ []
          :schema $ quote $ Fn (Ref DiffWorkState) AnyStruct AnyStruct (Map Tag Tag)
            -> $ List $ schema/ChangeOp Dynamic Dynamic
            :features :state
            :open :reflect
        'diff-record-step $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn diff-record-step (acc idx field-tags a b options)
            if
              &>= idx $ .len field-tags
              , acc $ let
                  k $ &list:nth field-tags idx
                  va $ .unwrap $ get a k
                  vb $ .unwrap $ get b k
                if (identical? va vb)
                  diff-record-step acc (&+ idx 1) field-tags a b options
                  let
                      child-changes $ diff-twig-iterate va vb options
                      wrapped $ wrap-pick k child-changes
                    diff-record-step (.concat acc wrapped) (&+ idx 1) field-tags a b options
          :examples $ []
          :schema $ quote $ Fn
            List $ schema/ChangeOp Dynamic Dynamic
            , Number (List Tag) (Map Tag A) (Map Tag B) (Map Tag Tag)
              -> $ List $ schema/ChangeOp Dynamic Dynamic
              :generics A B
              :open :reflect
        'diff-record-step-budgeted $ %{} 'CodeEntry (:doc "|Budget-aware iteration over struct fields.")
          :code $ quote $ defn diff-record-step-budgeted (state acc idx field-tags a b options)
            if
              or (diff-state-exceeded? state)
                &>= idx $ .len field-tags
              , acc $ let
                  k $ &list:nth field-tags idx
                  va $ .unwrap $ get a k
                  vb $ .unwrap $ get b k
                if (identical? va vb)
                  diff-record-step-budgeted state acc (&+ idx 1) field-tags a b options
                  let
                      child-changes $ diff-twig-iterate-budgeted state va vb options
                    if (diff-state-exceeded? state) acc $ let
                        wrapped $ wrap-pick-budgeted state k child-changes
                      diff-record-step-budgeted state (.concat acc wrapped) (&+ idx 1) field-tags a b options
          :examples $ []
          :schema $ quote $ Fn (Ref DiffWorkState)
            List $ schema/ChangeOp Dynamic Dynamic
            , Number (List Tag) (Map Tag A) (Map Tag B) (Map Tag Tag)
              -> $ List $ schema/ChangeOp Dynamic Dynamic
              :generics A B
              :features :state
              :open :reflect
        'diff-set $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn diff-set (a b)
            let
                added $ set-difference-dynamic b a
                removed $ set-difference-dynamic a b
              [] $ schema/change-op :set-splice removed added
          :examples $ []
          :schema $ quote $ Fn (Set Dynamic) (Set Dynamic)
            -> $ List $ schema/ChangeOp Dynamic Dynamic
            :open :reflect
        'diff-set-budgeted $ %{} 'CodeEntry (:doc "|Budget-aware set diff.")
          :code $ quote $ defn diff-set-budgeted (state a b)
            let
                added $ set-difference-dynamic b a
                removed $ set-difference-dynamic a b
              emit-change state $ schema/change-op :set-splice removed added
          :examples $ []
          :schema $ quote $ Fn (Ref DiffWorkState) (Set Dynamic) (Set Dynamic)
            -> $ List $ schema/ChangeOp Dynamic Dynamic
            :features :state
            :open :reflect
        'diff-state-exceeded? $ %{} 'CodeEntry
          :doc "|Return whether this invocation has exhausted either budget."
          :code $ quote $ defn diff-state-exceeded? (state)
            match
              :exceeded $ deref state
              (:some _) true
              (:none) false
          :examples $ []
          :schema $ quote $ Fn (Ref DiffWorkState) (-> Bool) (:features :state)
        'diff-tuple $ %{} 'CodeEntry
          :doc "|Diff two enums. Replace the value when the definition, variant tag, or arity differs. Otherwise diff the payload elements."
          :code $ quote $ defn diff-tuple (a b options)
            if
              or
                not $ = (enum-definition a) (enum-definition b)
                not $ &= (&enum:nth a 0) (&enum:nth b 0)
                not $ &= (&enum:count a) (&enum:count b)
              [] $ schema/change-op :replace b
              let
                  max-idx $ dec $ &enum:count a
                diff-tuple-step (empty-changes) 1 max-idx (&enum:params a) (&enum:params b) options
          :examples $ []
          :schema $ quote $ Fn AnyEnum AnyEnum (Map Tag Tag)
            -> $ List $ schema/ChangeOp Dynamic Dynamic
            :open :reflect
          :tests $ [] $ %{} 'TestEntry (:name |preserves-nominal-enum-identity)
            :code $ quote $ let
                named $ recollect.patch/PatchPathSegment :index 1
                anonymous $ :: :index 1
                enum-identity $ fn (value)
                  hint-fn $ Fn Dynamic
                    -> $ Option EnumDef
                    :open :reflect
                  if (enum? value) (enum-definition value) (raise |Expected-enum-after-patch)
                opts $ {}
                budget $ unlimited-diff-budget &unit
                expected $ [] $ schema/change-op :replace named
                forward $ diff-twig anonymous named opts
                backward $ diff-twig named anonymous opts
              assert= expected forward
              assert=
                [] $ schema/change-op :replace anonymous
                , backward
              assert= (enum-definition named)
                enum-identity $ recollect.patch/patch-twig anonymous forward
              assert= (enum-definition anonymous)
                enum-identity $ recollect.patch/patch-twig named backward
              match (diff-twig-budgeted anonymous named opts budget)
                (:complete changes _) (assert= expected changes)
                _ $ raise |Expected-a-complete-diff
            :tags $ #{} :unit
        'diff-tuple-budgeted $ %{} 'CodeEntry
          :doc "|Budget-aware enum diff with the same definition, variant tag, and arity checks as diff-tuple."
          :code $ quote $ defn diff-tuple-budgeted (state a b options)
            if
              or
                not $ = (enum-definition a) (enum-definition b)
                not $ &= (&enum:nth a 0) (&enum:nth b 0)
                not $ &= (&enum:count a) (&enum:count b)
              emit-change state $ schema/change-op :replace b
              let
                  max-idx $ dec $ &enum:count a
                diff-tuple-step-budgeted state (empty-changes) 1 max-idx (&enum:params a) (&enum:params b) options
          :examples $ []
          :schema $ quote $ Fn (Ref DiffWorkState) AnyEnum AnyEnum (Map Tag Tag)
            -> $ List $ schema/ChangeOp Dynamic Dynamic
            :features :state
            :open :reflect
        'diff-tuple-step $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn diff-tuple-step (acc idx max-idx a b options)
            if (&> idx max-idx) acc $ let
                child-changes $ diff-twig-iterate
                  &list:nth a $ dec idx
                  &list:nth b $ dec idx
                  , options
                wrapped $ wrap-pick idx child-changes
              diff-tuple-step (.concat acc wrapped) (&+ idx 1) max-idx a b options
          :examples $ []
          :schema $ quote $ Fn
            List $ schema/ChangeOp Dynamic Dynamic
            , Number Number (List A) (List B) (Map Tag Tag)
              -> $ List $ schema/ChangeOp Dynamic Dynamic
              :generics A B
              :open :reflect
        'diff-tuple-step-budgeted $ %{} 'CodeEntry (:doc "|Budget-aware iteration over enum payloads.")
          :code $ quote $ defn diff-tuple-step-budgeted (state acc idx max-idx a b options)
            if
              or (diff-state-exceeded? state) (&> idx max-idx)
              , acc $ let
                  child-changes $ diff-twig-iterate-budgeted state
                    &list:nth a $ dec idx
                    &list:nth b $ dec idx
                    , options
                if (diff-state-exceeded? state) acc $ let
                    wrapped $ wrap-pick-budgeted state idx child-changes
                  diff-tuple-step-budgeted state (.concat acc wrapped) (&+ idx 1) max-idx a b options
          :examples $ []
          :schema $ quote $ Fn (Ref DiffWorkState)
            List $ schema/ChangeOp Dynamic Dynamic
            , Number Number (List A) (List B) (Map Tag Tag)
              -> $ List $ schema/ChangeOp Dynamic Dynamic
              :generics A B
              :features :state
              :open :reflect
        'diff-twig $ %{} 'CodeEntry
          :doc "|计算旧、新数据树的 change-op 列表，第三个参数是必需的 options Map。需要受检应用或更新 Struct 字段时使用 try-patch-twig；旧 patch-twig 返回数据而非 PatchResult，且不支持 Struct 字段更新。网络数据先经 decode-changes 校验操作，再在 wire tree 应用补丁并完整解码应用类型。"
          :code $ quote $ defn diff-twig (a b options)
            if (identical? a b) ([]) (diff-twig-iterate a b options)
          :examples $ []
            quote $ diff-twig
              {} $ :a 1
              {} $ :a 2
              {}
            quote $ diff-twig
              {} $ :items $ [] 1 2 3
              {} $ :items $ [] 1 2 4
              {} $ :key :id
          :schema $ quote $ Fn A B (Map Tag Tag)
            -> $ List $ schema/ChangeOp Dynamic Dynamic
            :generics A B
            :open :reflect
          :tests $ []
            %{} 'TestEntry (:name |reports-map-and-set-operations)
              :code $ quote $ do
                let
                    old $ {} (:id 1) (:data 1)
                    updated $ {} (:id 2) (:data 1)
                  assert |changed-key-replaces-map $ =
                    [] $ schema/change-op :replace updated
                    diff-twig old updated $ {} $ :key :id
                let
                    old $ {} (:id 1) (:data 1)
                    updated $ {} (:id 1) (:data 2)
                  assert |same-key-updates-field $ =
                    [] $ schema/change-op :assoc :data 2
                    diff-twig old updated $ {} $ :key :id
                let
                    old $ {} $ :a
                      {} $ :b 1
                    updated $ {} $ :a
                      {} $ :c 2
                  assert |nested-map-splice-has-removed-and-added-values $ =
                    [] $ schema/change-op :update :a $ schema/change-op :map-splice (#{} :b)
                      {} $ :c 2
                    diff-twig old updated $ {} $ :key :id
                let
                    old $ {} $ :a (#{} 1 2 3)
                    updated $ {} $ :a (#{} 2 3 4)
                  assert |set-splice-reports-removed-and-added-members $ =
                    [] $ schema/change-op :update :a $ schema/change-op :set-splice (#{} 1) (#{} 4)
                    diff-twig old updated $ {} $ :key :id
                assert |equal-sets-have-no-diff $ &= ([])
                  diff-twig
                    {} $ :a $ #{} 1 2 3
                    {} $ :a $ #{} 1 2 3
                    {} $ :key :id
              :tags $ #{} :unit
            %{} 'TestEntry (:name |reports-list-and-tuple-operations)
              :code $ quote $ do
                let
                    old $ {} $ :a ([] 1 2 3 4)
                    updated $ {} $ :a ([] 1 6 7 8)
                  assert |list-items-are-picked-and-updated $ =
                    [] $ schema/change-op :pick :a $ [] (schema/change-op :assoc 1 6) (schema/change-op :assoc 2 7) (schema/change-op :assoc 3 8)
                    diff-twig old updated $ {} $ :key :id
                assert |different-tuple-tag-replaces-value $ =
                  [] $ schema/change-op :replace $ :: :b 2 3 4
                  diff-twig (:: :a 1 2) (:: :b 2 3 4) ({})
                assert |tuple-position-update-is-associative $ =
                  [] $ schema/change-op :assoc 2 3
                  diff-twig (:: :a 1 2) (:: :a 1 3) ({})
                assert |nested-tuple-value-keeps-update-path $ =
                  [] $ schema/change-op :update 2 $ schema/change-op :assoc :a 2
                  diff-twig
                    :: :a 1 $ {} $ :a 1
                    :: :a 1 $ {} $ :a 2
                    {}
                assert |identical-tuple-has-no-diff $ &= ([])
                  diff-twig (:: :a 1 2) (:: :a 1 2) ({})
              :tags $ #{} :unit
            %{} 'TestEntry (:name |preserves-identical-literals-and-functions)
              :code $ quote $ do
                assert |same-tag-has-no-diff $ &= ([])
                  diff-twig :x :x $ {}
                let
                    A $ defn twig-a0 (f) (f)
                    B $ defn twig-b0 (f) (f)
                    fx $ fn () |x
                  assert |different-function-definitions-with-same-result-have-no-diff $ &= ([])
                    diff-twig (A fx) (B fx)
                      {} $ :key :id
                let
                    old $ schema/change-op :assoc :name |Lily
                    updated $ schema/change-op :assoc :name |Lucy
                  assert |enum-records-are-compared-structurally $ not $ empty?
                    diff-twig old updated $ {}
              :tags $ #{} :unit
            %{} 'TestEntry (:name |reports-record-field-updates)
              :code $ quote $ let
                  old $ recollect.test.fixture/Person :name |Lily :age 10
                  updated $ recollect.test.fixture/Person :name |Lucy :age 11
                assert |record-fields-are-updated-in-stable-order $ =
                  [] (schema/change-op :assoc :age 11) (schema/change-op :assoc :name |Lucy)
                  diff-twig old updated $ {}
              :tags $ #{} :unit
            %{} 'TestEntry (:name |absent-key-preserves-nil-key-identity)
              :code $ quote $ let
                  verify $ fn (identity-value)
                    hint-fn $ Fn Dynamic $ -> Unit
                    let
                        old $ {} (nil identity-value) (:x 1)
                        updated $ {} (nil 2) (:x 1)
                      assert=
                        [] $ schema/change-op :replace updated
                        diff-twig old updated $ {}
                    , &unit
                verify 1
                verify false
                verify 0
                verify |
              :tags $ #{} :unit
            %{} 'TestEntry (:name |configured-and-empty-identities-do-not-replace)
              :code $ quote $ let
                  old $ {} (nil 1) (:x 1)
                  updated $ {} (nil 2) (:x 1)
                assert=
                  [] $ schema/change-op :assoc nil 2
                  diff-twig old updated $ {} $ :key :id
                assert=
                  [] $ schema/change-op :assoc nil 2
                  diff-twig
                    {} (nil nil) (:x 1)
                    , updated $ {}
                assert= ([])
                  diff-twig
                    {} $ :x 1
                    {} $ :x 1
                    {}
                assert= ([])
                  diff-twig old old $ {}
              :tags $ #{} :unit
        'diff-twig-budgeted $ %{} 'CodeEntry
          :doc "|Compute an atomic bounded diff outcome with deterministic work statistics."
          :code $ quote $ defn diff-twig-budgeted (a b options budget)
            let
                state $ new-diff-state budget
                changes $ diff-twig-iterate-budgeted state a b options
                final-state $ deref state
                stats $ :stats final-state
              match (:exceeded final-state)
                (:some reason) (DiffOutcome :budget-exceeded reason stats)
                (:none) (DiffOutcome :complete changes stats)
          :examples $ []
          :schema $ quote $ Fn A B (Map Tag Tag) DiffBudget
            -> $ DiffOutcome Dynamic Dynamic
            :generics A B
            :features :state
            :open :reflect
          :tests $ []
            %{} 'TestEntry (:name |zero-and-one-visited-limits)
              :code $ quote $ do
                let
                    zero-budget $ DiffBudget :max-visited (Some 0) :max-emitted None
                    outcome $ diff-twig-budgeted 1 1 ({}) zero-budget
                  match outcome
                    (:budget-exceeded reason stats)
                      do
                        assert |zero-budget-reports-visited-limit $ &= reason $ DiffBudgetReason :visited-nodes
                        assert |zero-budget-consumes-no-visited-node $ &= 0 $ :visited-nodes stats
                        assert |zero-budget-emits-no-operation $ &= 0 $ :emitted-ops stats
                    _ $ assert |zero-budget-must-exceed false
                let
                    one-budget $ DiffBudget :max-visited (Some 1) :max-emitted $ Some 0
                    outcome $ diff-twig-budgeted 1 1 ({}) one-budget
                  match outcome
                    (:complete changes stats)
                      do
                        assert |identical-value-has-empty-diff $ empty? changes
                        assert |one-budget-visits-root $ &= 1 $ :visited-nodes stats
                        assert |identical-value-emits-no-operation $ &= 0 $ :emitted-ops stats
                    _ $ assert |one-budget-must-complete false
              :tags $ #{} :unit
            %{} 'TestEntry (:name |exact-emitted-limit-and-atomic-overflow)
              :code $ quote $ do
                let
                    exact-budget $ DiffBudget :max-visited (Some 1) :max-emitted $ Some 1
                    outcome $ diff-twig-budgeted 1 2 ({}) exact-budget
                  match outcome
                    (:complete changes stats)
                      do
                        assert |exact-emitted-limit-keeps-change $ =
                          [] $ schema/change-op :replace 2
                          , changes
                        assert |exact-emitted-limit-counts-one $ &= 1 $ :emitted-ops stats
                    _ $ assert |exact-emitted-limit-must-complete false
                let
                    zero-emitted $ DiffBudget :max-visited (Some 1) :max-emitted $ Some 0
                    outcome $ diff-twig-budgeted 1 2 ({}) zero-emitted
                  match outcome
                    (:budget-exceeded reason stats)
                      do
                        assert |emitted-overflow-reports-reason $ &= reason $ DiffBudgetReason :emitted-ops
                        assert |overflow-retains-consumed-visit $ &= 1 $ :visited-nodes stats
                        assert |overflow-publishes-no-emitted-op $ &= 0 $ :emitted-ops stats
                    _ $ assert |zero-emitted-budget-must-exceed false
              :tags $ #{} :unit
            %{} 'TestEntry (:name |low-op-high-visited-and-exact-bound)
              :code $ quote $ do
                let
                    limited $ DiffBudget :max-visited (Some 3) :max-emitted None
                    outcome $ diff-twig-budgeted ([] 1 2 3) ([] 1 2 4) ({}) limited
                  match outcome
                    (:budget-exceeded reason stats)
                      do
                        assert |visited-limit-wins-before-late-change $ &= reason $ DiffBudgetReason :visited-nodes
                        assert |visited-limit-stops-at-bound $ &= 3 $ :visited-nodes stats
                        assert |late-change-was-not-emitted $ &= 0 $ :emitted-ops stats
                    _ $ assert |low-op-high-visited-must-exceed false
                let
                    exact $ DiffBudget :max-visited (Some 4) :max-emitted $ Some 2
                    outcome $ diff-twig-budgeted ([] 1 2 3) ([] 1 2 4) ({}) exact
                  match outcome
                    (:complete changes stats)
                      do
                        assert |exact-list-bound-visits-four $ &= 4 $ :visited-nodes stats
                        assert |nested-operation-tree-counts-two $ &= 2 $ :emitted-ops stats
                        assert |bounded-list-roundtrip $ =
                          [] $ schema/change-op :assoc 2 4
                          , changes
                    _ $ assert |exact-list-bound-must-complete false
              :tags $ #{} :unit
            %{} 'TestEntry (:name |unlimited-equivalence-and-call-isolation)
              :code $ quote $ do
                let
                    old $ {}
                      :account $ {} (:name |Ada)
                        :roles $ #{} :reader
                      :items $ [] 1 2 3
                    updated $ {}
                      :account $ {} (:name |Grace)
                        :roles $ #{} :reader :writer
                      :items $ [] 1 4 3 5
                    options $ {}
                    expected $ diff-twig old updated options
                    outcome $ diff-twig-budgeted old updated options $ unlimited-diff-budget &unit
                  match outcome
                    (:complete changes stats)
                      do
                        assert |unlimited-budget-matches-legacy $ &= expected changes
                        assert |unlimited-budget-records-work $ &> (:visited-nodes stats) 0
                    _ $ assert |unlimited-budget-must-complete false
                let
                    old $ :: :sample |before 2
                    updated $ :: :sample |after 3
                    outcome $ diff-twig-budgeted old updated ({}) (unlimited-diff-budget &unit)
                  match outcome
                    (:complete changes _)
                      assert= changes $ [] (schema/change-op :assoc 1 |after) (schema/change-op :assoc 2 3)
                    _ $ assert |enum-payload-budget-must-complete false
                let
                    blocked $ DiffBudget :max-visited (Some 0) :max-emitted None
                    first-outcome $ diff-twig-budgeted 1 2 ({}) blocked
                    second-outcome $ diff-twig-budgeted 1 2 ({}) (unlimited-diff-budget &unit)
                  match first-outcome
                    (:budget-exceeded _ _) &unit
                    _ $ assert |first-call-must-exceed false
                  match second-outcome
                    (:complete changes _)
                      assert |later-call-has-isolated-state $ =
                        [] $ schema/change-op :replace 2
                        , changes
                    _ $ assert |second-call-must-complete false
              :tags $ #{} :unit
            %{} 'TestEntry (:name |deep-path-and-full-replacement)
              :code $ quote $ do
                let
                    budget $ DiffBudget :max-visited (Some 1) :max-emitted $ Some 1
                    outcome $ diff-twig-budgeted ([] 1 2)
                      {} $ :replaced true
                      {}
                      , budget
                  match outcome
                    (:complete changes stats)
                      do
                        assert |full-type-replacement-is-one-op $ =
                          [] $ schema/change-op :replace $ {} (:replaced true)
                          , changes
                        assert |full-type-replacement-visits-root-only $ &= 1 $ :visited-nodes stats
                    _ $ assert |full-replacement-must-complete false
                let
                    old $ {} $ :a
                      {} $ :b $ {} (:c 1)
                    updated $ {} $ :a
                      {} $ :b $ {} (:c 2)
                    outcome $ diff-twig-budgeted old updated ({}) (unlimited-diff-budget &unit)
                  match outcome
                    (:complete changes stats)
                      do
                        assert |deep-path-matches-legacy $ =
                          diff-twig old updated $ {}
                          , changes
                        assert |deep-path-visits-every-level $ &= 4 $ :visited-nodes stats
                    _ $ assert |deep-path-must-complete false
              :tags $ #{} :unit
            %{} 'TestEntry (:name |nil-key-identity-replaces-at-root-budget)
              :code $ quote $ let
                  verify $ fn (identity-value)
                    hint-fn $ Fn Dynamic $ -> Unit
                    let
                        old $ {} (nil identity-value) (:x 1)
                        updated $ {} (nil 2) (:x 1)
                        budget $ DiffBudget :max-visited (Some 1) :max-emitted $ Some 1
                      match
                        diff-twig-budgeted old updated ({}) budget
                        (:complete changes stats)
                          do
                            assert=
                              [] $ schema/change-op :replace updated
                              , changes
                            assert= 1 $ :visited-nodes stats
                            assert= 1 $ :emitted-ops stats
                        _ $ assert |nil-key-identity-must-complete-at-root false
                      match
                        diff-twig-budgeted old updated ({}) (unlimited-diff-budget &unit)
                        (:complete changes _)
                          assert=
                            diff-twig old updated $ {}
                            , changes
                        _ $ assert |unlimited-nil-key-identity-must-complete false
                    , &unit
                verify 1
                verify false
                verify 0
                verify |
              :tags $ #{} :unit
        'diff-twig-iterate $ %{} 'CodeEntry
          :doc "|Internal recursive iterator for diff computation. Dispatches to appropriate diff function based on data type."
          :code $ quote $ defn diff-twig-iterate (a b options)
            if (identical? a b) ([])
              if
                not $ &= (value-kind a) (value-kind b)
                [] $ schema/change-op :replace b
                cond
                    literal? b
                    [] $ schema/change-op :replace b
                  (set? b)
                    if (set? a) (diff-set a b)
                      [] $ schema/change-op :replace b
                  (enum? b)
                    if (enum? a) (diff-tuple a b options)
                      [] $ schema/change-op :replace b
                  (map? b)
                    if (map? a) (diff-map a b options)
                      [] $ schema/change-op :replace b
                  (list? b)
                    if (list? a)
                      find-vector-changes (empty-changes) 0 a b options
                      [] $ schema/change-op :replace b
                  (struct? b)
                    if (struct? a) (diff-record a b options)
                      [] $ schema/change-op :replace b
                  true $ [] $ schema/change-op :replace b
          :examples $ []
          :schema $ quote $ Fn A B (Map Tag Tag)
            -> $ List $ schema/ChangeOp Dynamic Dynamic
            :generics A B
            :open :reflect
        'diff-twig-iterate-budgeted $ %{} 'CodeEntry (:doc "|Budget-aware recursive value dispatcher.")
          :code $ quote $ defn diff-twig-iterate-budgeted (state a b options)
            if (consume-visited! state)
              if (identical? a b) ([])
                if
                  not $ &= (value-kind a) (value-kind b)
                  emit-change state $ schema/change-op :replace b
                  cond
                      literal? b
                      emit-change state $ schema/change-op :replace b
                    (set? b)
                      if (set? a) (diff-set-budgeted state a b)
                        emit-change state $ schema/change-op :replace b
                    (enum? b)
                      if (enum? a) (diff-tuple-budgeted state a b options)
                        emit-change state $ schema/change-op :replace b
                    (map? b)
                      if (map? a) (diff-map-budgeted state a b options)
                        emit-change state $ schema/change-op :replace b
                    (list? b)
                      if (list? a)
                        find-vector-changes-budgeted state (empty-changes) 0 a b options
                        emit-change state $ schema/change-op :replace b
                    (struct? b)
                      if (struct? a) (diff-record-budgeted state a b options)
                        emit-change state $ schema/change-op :replace b
                    true $ emit-change state $ schema/change-op :replace b
              []
          :examples $ []
          :schema $ quote $ Fn (Ref DiffWorkState) A B (Map Tag Tag)
            -> $ List $ schema/ChangeOp Dynamic Dynamic
            :generics A B
            :features :state
            :open :reflect
        'emit-change $ %{} 'CodeEntry
          :doc "|Return a singleton change list only when one emitted-operation unit is available."
          :code $ quote $ defn emit-change (state change)
            if (consume-emitted! state) ([] change) ([])
          :examples $ []
          :schema $ quote $ Fn (Ref DiffWorkState) (schema/ChangeOp K V)
            -> $ List $ schema/ChangeOp K V
            :generics K V
            :features :state
        'empty-changes $ %{} 'CodeEntry (:doc "|类型化的空变更列表，作为差异累加器初值。")
          :code $ quote $ defn empty-changes () ([])
          :examples $ []
          :schema $ quote $ Fn
            -> $ List $ schema/ChangeOp K V
            :generics K V
        'find-vector-changes $ %{} 'CodeEntry
          :doc "|Internal function to find changes between two vectors. Recursively compares elements from the tail."
          :code $ quote $ defn find-vector-changes (acc idx a-items b-items options)
            cond
                and (empty? a-items) (empty? b-items)
                , acc
              (empty? b-items)
                .concat acc $ [] $ schema/change-op :vec-drop idx
              (empty? a-items)
                .concat acc $ [] $ schema/change-op :vec-append b-items
              true $ let
                  child-changes $ diff-twig-iterate
                    .unwrap $ first a-items
                    .unwrap $ first b-items
                    , options
                  wrapped $ wrap-pick idx child-changes
                find-vector-changes (.concat acc wrapped) (&+ idx 1) (.rest a-items) (.rest b-items) options
          :examples $ []
          :schema $ quote $ Fn
            List $ schema/ChangeOp Dynamic Dynamic
            , Number (List A) (List B) (Map Tag Tag)
              -> $ List $ schema/ChangeOp Dynamic Dynamic
              :generics A B
              :open :reflect
        'find-vector-changes-budgeted $ %{} 'CodeEntry (:doc "|Budget-aware list diff.")
          :code $ quote $ defn find-vector-changes-budgeted (state acc idx a-items b-items options)
            if (diff-state-exceeded? state) acc $ cond
                and (empty? a-items) (empty? b-items)
                , acc
              (empty? b-items)
                .concat acc $ emit-change state $ schema/change-op :vec-drop idx
              (empty? a-items)
                .concat acc $ emit-change state $ schema/change-op :vec-append b-items
              true $ let
                  child-changes $ diff-twig-iterate-budgeted state
                    .unwrap $ first a-items
                    .unwrap $ first b-items
                    , options
                if (diff-state-exceeded? state) acc $ let
                    wrapped $ wrap-pick-budgeted state idx child-changes
                  find-vector-changes-budgeted state (.concat acc wrapped) (&+ idx 1) (.rest a-items) (.rest b-items) options
          :examples $ []
          :schema $ quote $ Fn (Ref DiffWorkState)
            List $ schema/ChangeOp Dynamic Dynamic
            , Number (List A) (List B) (Map Tag Tag)
              -> $ List $ schema/ChangeOp Dynamic Dynamic
              :generics A B
              :features :state
              :open :reflect
        'fold-update $ %{} 'CodeEntry
          :doc "|Internal helper to fold :update operations into :update-in for nested paths."
          :code $ quote $ defn fold-update (k c0)
            match c0
              (:update k1 c1)
                schema/change-op :update-in ([] k k1) c1
              (:update-in ks c2)
                schema/change-op :update-in (prepend ks k) c2
              (:pick k1 cs)
                schema/change-op :pick-in ([] k k1) cs
              (:pick-in ks cs)
                schema/change-op :pick-in (prepend ks k) cs
              _ $ schema/change-op :update k c0
          :examples $ []
          :schema $ quote $ Fn K (schema/ChangeOp Dynamic Dynamic)
            -> $ schema/ChangeOp Dynamic Dynamic
            :generics K
            :open :reflect
        'map-splice-changes $ %{} 'CodeEntry
          :doc "|Internal: consume the typed Set/Map results of core &map:diff-triple and omit an empty splice."
          :code $ quote $ defn map-splice-changes (drop-keys new-diff)
            if
              and (.empty? drop-keys) (.empty? new-diff)
              []
              [] $ schema/change-op :map-splice drop-keys new-diff
          :examples $ []
          :schema $ quote $ Fn (Set Dynamic) (Map Dynamic Dynamic)
            -> $ List $ schema/ChangeOp Dynamic Dynamic
            :open :reflect
        'new-diff-state $ %{} 'CodeEntry
          :doc "|Create isolated work counters for one diff invocation."
          :code $ quote $ defn new-diff-state (budget)
            ref $ DiffWorkState :budget budget :stats (DiffStats :visited-nodes 0 :emitted-ops 0) :exceeded None
          :examples $ []
          :schema $ quote $ Fn DiffBudget
            -> $ Ref DiffWorkState
        'set-difference-dynamic $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn set-difference-dynamic (a b) (&difference a b)
          :examples $ []
          :schema $ quote $ Fn (Set A) (Set B)
            -> $ Set A
            :generics A B
          :tests $ [] $ %{} 'TestEntry (:name |different-element-types)
            :code $ quote $ let
                numbers $ assert-type (#{} 1 2) (Set Number)
                strings $ assert-type (#{} |a |b) (Set String)
                numeric-difference $ assert-type (set-difference-dynamic numbers strings) (Set Number)
                string-difference $ assert-type (set-difference-dynamic strings numbers) (Set String)
                forward $ [] $ schema/change-op :set-splice numbers strings
                backward $ [] $ schema/change-op :set-splice strings numbers
                budget $ unlimited-diff-budget &unit
              assert= numbers numeric-difference
              assert= strings string-difference
              assert= forward $ diff-set numbers strings
              assert= backward $ diff-set strings numbers
              assert= forward $ diff-set-budgeted (new-diff-state budget) numbers strings
              assert= backward $ diff-set-budgeted (new-diff-state budget) strings numbers
        'set-difference-iter $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn set-difference-iter (xs a acc)
            if (empty? xs) acc $ let
                x $ .unwrap $ first xs
              set-difference-iter (.rest xs) a $ if (.includes? a x) acc $ .append acc x
          :examples $ []
          :schema $ quote $ Fn (List T) (Set T) (List T)
            -> $ List T
            :generics T
        'unlimited-diff-budget $ %{} 'CodeEntry
          :doc "|Construct an unlimited budget for compatibility entry points."
          :code $ quote $ defn unlimited-diff-budget (unit) (DiffBudget :max-visited None :max-emitted None)
          :examples $ []
          :schema $ quote $ Fn Unit (-> DiffBudget)
        'wrap-pick $ %{} 'CodeEntry
          :doc "|Internal helper to wrap multiple changes into a :pick operation for a specific key."
          :code $ quote $ defn wrap-pick (k chunk)
            let
                size $ .len chunk
              if (&> size 0)
                if (&= size 1)
                  let
                      c0 $ .unwrap $ .get chunk 0
                    match c0
                      (:replace v)
                        [] $ schema/change-op :assoc k v
                      (:assoc k1 v)
                        [] $ schema/change-op :update k c0
                      _ $ [] $ fold-update k c0
                  [] $ schema/change-op :pick k chunk
                []
          :examples $ []
          :schema $ quote $ Fn K
            List $ schema/ChangeOp Dynamic Dynamic
            -> $ List $ schema/ChangeOp Dynamic Dynamic
            :generics K
            :open :reflect
        'wrap-pick-budgeted $ %{} 'CodeEntry
          :doc "|Wrap nested changes while accounting for the emitted wrapper operation."
          :code $ quote $ defn wrap-pick-budgeted (state k chunk)
            let
                size $ .len chunk
              if (&> size 0)
                if (&= size 1)
                  let
                      c0 $ .unwrap $ .get chunk 0
                    match c0
                      (:replace v)
                        emit-change state $ schema/change-op :assoc k v
                      (:assoc k1 v)
                        emit-change state $ schema/change-op :update k c0
                      _ $ emit-change state $ fold-update k c0
                  emit-change state $ schema/change-op :pick k chunk
                []
          :examples $ []
          :schema $ quote $ Fn (Ref DiffWorkState) K
            List $ schema/ChangeOp Dynamic Dynamic
            -> $ List $ schema/ChangeOp Dynamic Dynamic
            :generics K
            :features :state
            :open :reflect
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns recollect.diff
          :require
            recollect.util :refer $ literal? value-kind =seq compare-more
            recollect.schema :as schema
    'recollect.edn-diff $ %{} 'FileEntry
      :defs $ {}
        'TwigChange $ %{} 'CodeEntry
          :doc "|Closed incremental diff operation targeting recollect wire patches"
          :code $ quote $ defenum TwigChange (:replace recollect.edn-diff/TwigVal) (:assoc recollect.edn-diff/TwigKey recollect.edn-diff/TwigVal)
            :map-splice (List recollect.edn-diff/TwigKey) (List recollect.edn-diff/TwigEntry)
            :update recollect.edn-diff/TwigKey recollect.edn-diff/TwigChange
            :vec-append $ List recollect.edn-diff/TwigVal
            :vec-drop Number
          :examples $ []
          :schema $ quote EnumDef
        'TwigEntry $ %{} 'CodeEntry (:doc "|Key-value pair inside a closed TwigVal map")
          :code $ quote $ defstruct TwigEntry (:key recollect.edn-diff/TwigKey) (:val recollect.edn-diff/TwigVal)
          :examples $ []
          :schema $ quote StructDef
        'TwigKey $ %{} 'CodeEntry
          :doc "|Closed map key representation for recollect.edn-diff"
          :code $ quote $ defenum TwigKey (:tag String) (:string String) (:number Number)
          :examples $ []
          :schema $ quote EnumDef
        'TwigVal $ %{} 'CodeEntry
          :doc "|Closed structural tree value for WASM-compatible diffing and patch formatting"
          :code $ quote $ defenum TwigVal (:nil) (:bool Bool) (:number Number) (:string String) (:tag String)
            :list $ List recollect.edn-diff/TwigVal
            :map $ List recollect.edn-diff/TwigEntry
          :examples $ []
          :schema $ quote EnumDef
        'collect-added-entries $ %{} 'CodeEntry
          :doc "|Collect entries present in new-entries whose key is absent in old-entries"
          :code $ quote $ defn collect-added-entries (old-entries new-entries idx total acc)
            if (&>= idx total) acc $ let
                e $ &list:nth new-entries idx
                next-acc $ if
                  twig-map-has? old-entries $ :key e
                  , acc $ append acc e
              recur old-entries new-entries (&+ idx 1) total next-acc
          :examples $ []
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
          :examples $ []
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
          :examples $ []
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
          :examples $ []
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
          :examples $ []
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
          :examples $ []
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
          :examples $ []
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
          :examples $ []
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
        'fmt-change-list $ %{} 'CodeEntry
          :doc "|Format List TwigChange into Cirru EDN expression strings"
          :code $ quote $ defn fmt-change-list (xs idx total acc)
            if (&>= idx total) acc $ recur xs (&+ idx 1) total $ append acc
              fmt-twig-change $ &list:nth xs idx
          :examples $ []
          :schema $ quote $ Fn (List TwigChange) Number Number (List String)
            -> $ List String
        'fmt-edn-num $ %{} 'CodeEntry (:doc "|Format Number into Cirru EDN scalar token")
          :code $ quote $ defn fmt-edn-num (n)
            strip-edn-wrapper $ format-cirru-edn n true
          :examples $ []
          :schema $ quote $ Fn Number (-> String)
        'fmt-edn-str $ %{} 'CodeEntry (:doc "|Format String into Cirru EDN string token")
          :code $ quote $ defn fmt-edn-str (s)
            strip-edn-wrapper $ format-cirru-edn s true
          :examples $ []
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
          :examples $ []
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
          :examples $ []
          :schema $ quote $ Fn (List TwigEntry) Number Number (List String)
            -> $ List String
        'fmt-key-list $ %{} 'CodeEntry (:doc "|Format List TwigKey into Cirru EDN tokens")
          :code $ quote $ defn fmt-key-list (xs idx total acc)
            if (&>= idx total) acc $ recur xs (&+ idx 1) total $ append acc
              fmt-twig-key $ &list:nth xs idx
          :examples $ []
          :schema $ quote $ Fn (List TwigKey) Number Number (List String)
            -> $ List String
        'fmt-twig-change $ %{} 'CodeEntry
          :doc "|Format a single TwigChange into wire Cirru EDN syntax"
          :code $ quote $ defn fmt-twig-change (ch)
            match ch
              (:replace v)
                &str:concat "|(:: :replace " $ &str:concat (fmt-twig-val v) "|)"
              (:assoc k v)
                &str:concat "|(:: :assoc " $ &str:concat (fmt-twig-key k)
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
                  &str:concat "|(:: :map-splice " $ &str:concat rem-str $ &str:concat "| " (&str:concat add-str "|)")
              (:update k sub-ch)
                &str:concat "|(:: :update " $ &str:concat (fmt-twig-key k)
                  &str:concat "| " $ &str:concat (fmt-twig-change sub-ch) "|)"
              (:vec-append items)
                let
                    items-str $ if
                      &= 0 $ &list:count items
                      , "|([])" $ &str:concat "|([] "
                        &str:concat
                          join-spaces $ fmt-val-list items 0 (&list:count items) ([])
                          , "|)"
                  &str:concat "|(:: :vec-append " $ &str:concat items-str "|)"
              (:vec-drop n)
                &str:concat "|(:: :vec-drop " $ &str:concat (fmt-edn-num n) "|)"
          :examples $ []
          :schema $ quote $ Fn TwigChange (-> String)
        'fmt-twig-key $ %{} 'CodeEntry (:doc "|Format TwigKey into Cirru EDN token")
          :code $ quote $ defn fmt-twig-key (k)
            match k
              (:tag t) (fmt-edn-tag t)
              (:string s) (fmt-edn-str s)
              (:number n) (fmt-edn-num n)
          :examples $ []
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
          :examples $ []
          :schema $ quote $ Fn TwigVal (-> String)
        'fmt-val-list $ %{} 'CodeEntry (:doc "|Format List TwigVal into Cirru EDN expressions")
          :code $ quote $ defn fmt-val-list (xs idx total acc)
            if (&>= idx total) acc $ recur xs (&+ idx 1) total $ append acc
              fmt-twig-val $ &list:nth xs idx
          :examples $ []
          :schema $ quote $ Fn (List TwigVal) Number Number (List String)
            -> $ List String
        'format-patch-frame $ %{} 'CodeEntry
          :doc "|Format List TwigChange into :: :patch $ [] ... Cirru EDN wire frame"
          :code $ quote $ defn format-patch-frame (changes)
            if
              &= 0 $ &list:count changes
              , "|:: :patch $ []" $ &str:concat "|:: :patch $ [] " $ join-spaces
                fmt-change-list changes 0 (&list:count changes) ([])
          :examples $ []
          :schema $ quote $ Fn (List TwigChange) (-> String)
          :tests $ []
            %{} 'TestEntry (:name |roundtrips-with-recollect-decode-and-patch-twig)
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
                  init-parsed $ parse-cirru-edn init-frame
                  init-ops $ recollect.schema/decode-changes $ &enum:nth init-parsed 1
                  applied-init $ recollect.patch/patch-twig nil init-ops
                  delta-changes $ diff-twig-val old-tree new-tree
                  delta-frame $ format-patch-frame delta-changes
                  delta-parsed $ parse-cirru-edn delta-frame
                  delta-ops $ recollect.schema/decode-changes $ &enum:nth delta-parsed 1
                  applied-delta $ recollect.patch/patch-twig applied-init delta-ops
                assert= :patch $ &enum:nth delta-parsed 0
                assert= (get applied-delta :reel-length) (Some 2)
                assert= (get applied-delta :count) (Some 5)
                assert= (get applied-delta :tags)
                  Some $ [] |a |b
                assert=
                  get-in applied-delta $ [] :emotions |e1 :text
                  Result :ok "|Very Calm"
                assert=
                  get-in applied-delta $ [] :emotions |e3 :text
                  Result :ok |Joy
                assert= false $ .ok? $ get-in applied-delta ([] :emotions |e2)
              :tags $ #{} :unit
            %{} 'TestEntry (:name |vec-drop-and-escaped-tag-roundtrips)
              :code $ quote $ let
                  v4 $ TwigVal :list $ [] (TwigVal :number 1) (TwigVal :number 2) (TwigVal :number 3) (TwigVal :number 4)
                  v1 $ TwigVal :list $ [] (TwigVal :number 1)
                  v0 $ TwigVal :list $ []
                  drop-to-1 $ diff-twig-val v4 v1
                  drop-to-0 $ diff-twig-val v4 v0
                  patched-1 $ recollect.patch/patch-twig ([] 1 2 3 4)
                    recollect.schema/decode-changes $ &enum:nth
                      parse-cirru-edn $ format-patch-frame drop-to-1
                      , 1
                  patched-0 $ recollect.patch/patch-twig ([] 1 2 3 4)
                    recollect.schema/decode-changes $ &enum:nth
                      parse-cirru-edn $ format-patch-frame drop-to-0
                      , 1
                  tag-old $ TwigVal :map $ []
                  tag-new $ TwigVal :map $ []
                    TwigEntry :key (TwigKey :tag "|a b") :val $ TwigVal :tag "|x(y)"
                  tag-changes $ diff-twig-val tag-old tag-new
                  tag-parsed $ parse-cirru-edn $ format-patch-frame tag-changes
                  tag-ops $ recollect.schema/decode-changes $ &enum:nth tag-parsed 1
                  tag-patched $ recollect.patch/patch-twig ({}) tag-ops
                assert= ([] 1) patched-1
                assert= ([]) patched-0
                assert=
                  Some $ turn-tag "|x(y)"
                  get tag-patched $ turn-tag "|a b"
              :tags $ #{} :unit
        'join-spaces $ %{} 'CodeEntry (:doc "|Join strings with single space separators")
          :code $ quote $ defn join-spaces (xs)
            foldl xs | $ fn (acc s)
              if (&= acc |) s $ &str:concat acc $ &str:concat "| " s
          :examples $ []
          :schema $ quote $ Fn (List String) (-> String)
        'list-prefix-eq? $ %{} 'CodeEntry
          :doc "|Check whether xs[0..len) matches ys[0..len) by twig-val="
          :code $ quote $ defn list-prefix-eq? (xs ys idx len)
            if (&>= idx len) true $ if
              twig-val= (&list:nth xs idx) (&list:nth ys idx)
              recur xs ys (&+ idx 1) len
              , false
          :examples $ []
          :schema $ quote $ Fn (List TwigVal) (List TwigVal) Number Number (-> Bool)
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
          :examples $ []
          :schema $ quote $ Fn String (-> String)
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
          :examples $ []
          :schema $ quote $ Fn (List TwigEntry) (List TwigEntry) Number Number (-> Bool)
        'twig-entries= $ %{} 'CodeEntry
          :doc "|Order-independent equality between two TwigEntry maps"
          :code $ quote $ defn twig-entries= (xs ys)
            if
              not $ &= (&list:count xs) (&list:count ys)
              , false $ twig-entries-subset? xs ys 0 $ &list:count xs
          :examples $ []
          :schema $ quote $ Fn (List TwigEntry) (List TwigEntry) (-> Bool)
        'twig-entry-num $ %{} 'CodeEntry (:doc "|Construct a TwigEntry with a :number TwigKey")
          :code $ quote $ defn twig-entry-num (k v)
            TwigEntry :key (TwigKey :number k) :val v
          :examples $ []
          :schema $ quote $ Fn Number TwigVal (-> TwigEntry)
        'twig-entry-str $ %{} 'CodeEntry (:doc "|Construct a TwigEntry with a :string TwigKey")
          :code $ quote $ defn twig-entry-str (k v)
            TwigEntry :key (TwigKey :string k) :val v
          :examples $ []
          :schema $ quote $ Fn String TwigVal (-> TwigEntry)
        'twig-entry-tag $ %{} 'CodeEntry (:doc "|Construct a TwigEntry with a :tag TwigKey")
          :code $ quote $ defn twig-entry-tag (k v)
            TwigEntry :key (TwigKey :tag k) :val v
          :examples $ []
          :schema $ quote $ Fn String TwigVal (-> TwigEntry)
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
          :examples $ []
          :schema $ quote $ Fn TwigKey TwigKey (-> Bool)
        'twig-list= $ %{} 'CodeEntry (:doc "|Element-wise equality on two TwigVal lists")
          :code $ quote $ defn twig-list= (xs ys idx total)
            if (&>= idx total) true $ if
              twig-val= (&list:nth xs idx) (&list:nth ys idx)
              recur xs ys (&+ idx 1) total
              , false
          :examples $ []
          :schema $ quote $ Fn (List TwigVal) (List TwigVal) Number Number (-> Bool)
        'twig-map-find $ %{} 'CodeEntry (:doc "|Find TwigVal by TwigKey inside a TwigEntry list")
          :code $ quote $ defn twig-map-find (entries k)
            twig-map-find-loop entries k 0 $ &list:count entries
          :examples $ []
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
          :examples $ []
          :schema $ quote $ Fn (List TwigEntry) TwigKey Number Number
            -> $ Option TwigVal
        'twig-map-has? $ %{} 'CodeEntry (:doc "|Check if TwigKey is present in TwigEntry list")
          :code $ quote $ defn twig-map-has? (entries k)
            match (twig-map-find entries k)
              (:some _) true
              (:none) false
          :examples $ []
          :schema $ quote $ Fn (List TwigEntry) TwigKey (-> Bool)
        'twig-opt-str $ %{} 'CodeEntry
          :doc "|Encode Option String into closed TwigVal :nil or :string"
          :code $ quote $ defn twig-opt-str (o)
            match o
              (:none) (TwigVal :nil)
              (:some s) (TwigVal :string s)
          :examples $ []
          :schema $ quote $ Fn (Option String) (-> TwigVal)
          :tests $ [] $ %{} 'TestEntry (:name |cases)
            :code $ quote $ do
              assert= (twig-opt-str None) (TwigVal :nil)
              assert=
                twig-opt-str $ Some |hi
                TwigVal :string |hi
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
          :examples $ []
          :schema $ quote $ Fn TwigVal TwigVal (-> Bool)
        'wrap-key-updates $ %{} 'CodeEntry
          :doc "|Append TwigChange items wrapped with :update k into acc"
          :code $ quote $ defn wrap-key-updates (k cs idx acc)
            if
              &>= idx $ &list:count cs
              , acc $ recur k cs (&+ idx 1)
                append acc $ TwigChange :update k $ &list:nth cs idx
          :examples $ []
          :schema $ quote $ Fn TwigKey (List TwigChange) Number (List TwigChange)
            -> $ List TwigChange
      :ns $ %{} 'NsEntry
        :doc "|Closed-type structural diff and Cirru EDN patch formatter for Native, JS, and WASM"
        :code $ quote $ ns recollect.edn-diff
    'recollect.memo $ %{} 'FileEntry
      :defs $ {}
        '*twig-call-cache $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *twig-call-cache
            assert-type ({})
              Map AnyFn $ Map Dynamic $ MemoEntry Dynamic Dynamic
          :examples $ []
          :schema $ quote $ Ref
            Map AnyFn $ Map Dynamic $ MemoEntry Dynamic Dynamic
            :open :cache
        '*twig-frame-active? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *twig-frame-active? false
          :examples $ []
          :schema $ quote $ Ref Bool
        '*twig-frame-cache $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *twig-frame-cache
            assert-type ({})
              Map AnyFn $ Map Dynamic $ MemoEntry Dynamic Dynamic
          :examples $ []
          :schema $ quote $ Ref
            Map AnyFn $ Map Dynamic $ MemoEntry Dynamic Dynamic
            :open :cache
        'MemoEntry $ %{} 'CodeEntry
          :doc "|内部 memo 条目：参数列表与结果分字段保存；异构值只保留在原 variadic 合同中，不再用动态二元 List 表达固定结构。"
          :code $ quote $ defstruct MemoEntry (:generics A V)
            :args $ List A
            :value V
          :examples $ []
          :schema $ quote StructDef
        'assoc-cache-entry $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn assoc-cache-entry (m outer-key inner-key v)
            .assoc m outer-key $ .assoc
              .unwrap-or (get m outer-key) ({})
              , inner-key v
          :examples $ []
          :schema $ quote $ Fn
            Map K $ Map L V
            , K L V
              -> $ Map K $ Map L V
              :generics K L V
        'assoc-in-map $ %{} 'CodeEntry (:doc "||兼容旧 List 路径的两层 Map 更新；直接调用可沿用前两项作为外层键和内层键。")
          :code $ quote $ defn assoc-in-map (m path v)
            assoc-cache-entry m
              .unwrap $ .get path 0
              .unwrap $ .get path 1
              , v
          :examples $ []
          :schema $ quote $ Fn
            Map Dynamic $ Map Dynamic V
            List Dynamic
            , V
              -> $ Map Dynamic $ Map Dynamic V
              :generics V
              :open :cache
          :tests $ [] $ %{} 'TestEntry (:name |preserves-nested-value-type-and-other-keys)
            :code $ quote $ let
                initial $ {} $ :f
                  {} (:a 1) (:b 2)
                next $ assoc-in-map initial ([] :f :a) 3
                added $ assoc-in-map next ([] :g :a) 4
              assert= 1 $ .unwrap $ get
                .unwrap $ get initial :f
                , :a
              assert= 3 $ .unwrap $ get
                .unwrap $ get next :f
                , :a
              assert= 2 $ .unwrap $ get
                .unwrap $ get next :f
                , :b
              assert= 4 $ .unwrap $ get
                .unwrap $ get added :g
                , :a
              assert= 2 $ .len added
            :tags $ #{} :unit
        'begin-twig-frame! $ %{} 'CodeEntry
          :doc "|Start collecting the twig memo entries used by the current render or sync frame."
          :code $ quote $ defn begin-twig-frame! ()
            reset! *twig-frame-cache $ {}
            reset! *twig-frame-active? true
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :state)
        'finish-twig-frame! $ %{} 'CodeEntry
          :doc "|Finish the current twig memo frame, retaining only entries touched during that frame."
          :code $ quote $ defn finish-twig-frame! ()
            if @*twig-frame-active? $ reset! *twig-call-cache @*twig-frame-cache
            reset! *twig-frame-active? false
            reset! *twig-frame-cache $ {}
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :state)
        'memo-twig-by $ %{} 'CodeEntry
          :doc "|Memoize a twig builder with arbitrary arguments. This variadic escape hatch is intentionally dynamic; prefer memo-twig-by0, memo-twig-by1, or memo-twig-by2 for static argument and return checking."
          :code $ quote $ defn memo-twig-by (key f & args)
            if (identical? key nil) (apply f args)
              let
                  cached $ .or-else
                    .and-then (get @*twig-frame-cache f)
                      fn (bucket) (get bucket key)
                    fn () $ .and-then (get @*twig-call-cache f)
                      fn (bucket) (get bucket key)
                  matching $ .and-then cached $ fn (entry)
                    if
                      &= args $ :args entry
                      Some entry
                      , None
                match matching
                  (:some entry)
                    do
                      if @*twig-frame-active? $ swap! *twig-frame-cache assoc-cache-entry f key entry
                      :value entry
                  (:none)
                    let
                        result $ apply f args
                        entry $ MemoEntry :args args :value result
                      if @*twig-frame-active? (swap! *twig-frame-cache assoc-cache-entry f key entry) (swap! *twig-call-cache assoc-cache-entry f key entry)
                      , result
          :examples $ []
          :schema $ quote $ Fn K AnyFn (& Dynamic) (-> Dynamic) (:generics K) (:features :state) (:open :reflect)
          :tests $ []
            %{} 'TestEntry (:name |caches-nil-false-zero-empty-string)
              :code $ quote $ let
                  calls $ ref 0
                  build $ fn (value)
                    hint-fn $ Fn Dynamic $ -> Dynamic
                    swap! calls inc
                    , value
                reset-twig-memo!
                assert= nil $ memo-twig-by :nil build nil
                assert= nil $ memo-twig-by :nil build nil
                assert= false $ decode-map-as (memo-twig-by :false build false) 'Bool
                assert= false $ decode-map-as (memo-twig-by :false build false) 'Bool
                assert= 0 $ decode-map-as (memo-twig-by :zero build 0) 'Number
                assert= 0 $ decode-map-as (memo-twig-by :zero build 0) 'Number
                assert= | $ decode-map-as (memo-twig-by :empty build |) 'String
                assert= | $ decode-map-as (memo-twig-by :empty build |) 'String
                assert= 4 @calls
                assert= 4 $ twig-memo-size
                reset-twig-memo!
              :tags $ #{} :unit
            %{} 'TestEntry (:name |frame-entry-precedes-old-call-and-prunes)
              :code $ quote $ let
                  calls $ ref 0
                  build $ fn (value)
                    hint-fn $ Fn Number $ -> Number
                    swap! calls inc
                    , value
                reset-twig-memo!
                memo-twig-by :same build 1
                begin-twig-frame!
                memo-twig-by :same build 2
                memo-twig-by :same build 1
                memo-twig-by :same build 1
                assert= 3 @calls
                finish-twig-frame!
                assert= 1 $ twig-memo-size
                memo-twig-by :same build 1
                assert= 3 @calls
                begin-twig-frame!
                finish-twig-frame!
                assert= 0 $ twig-memo-size
                memo-twig-by :same build 1
                assert= 4 @calls
                reset-twig-memo!
              :tags $ #{} :unit
            %{} 'TestEntry (:name |separates-functions-and-key-kinds)
              :code $ quote $ let
                  calls $ ref 0
                  build-a $ fn ()
                    hint-fn $ Fn $ -> Number
                    swap! calls inc
                    , 10
                  build-b $ fn ()
                    hint-fn $ Fn $ -> Number
                    swap! calls inc
                    , 20
                reset-twig-memo!
                assert= 10 $ memo-twig-by0 :same build-a
                assert= 20 $ memo-twig-by0 :same build-b
                assert= 10 $ memo-twig-by0 |same build-a
                assert= 10 $ memo-twig-by0 0 build-a
                assert= 10 $ memo-twig-by0 false build-a
                assert= 10 $ memo-twig-by0 | build-a
                assert= 6 @calls
                memo-twig-by0 :same build-a
                memo-twig-by0 :same build-b
                memo-twig-by0 |same build-a
                memo-twig-by0 0 build-a
                memo-twig-by0 false build-a
                memo-twig-by0 | build-a
                assert= 6 @calls
                assert= 6 $ twig-memo-size
                reset-twig-memo!
              :tags $ #{} :unit
            %{} 'TestEntry (:name |variadic-builder-errors-never-populate-cache)
              :code $ quote $ let
                  calls $ ref 0
                  build $ fn (a b c d)
                    hint-fn $ Fn Number Number Number Number $ -> Number
                    swap! calls inc
                    + a b c d
                  fail $ fn ()
                    hint-fn $ Fn $ -> Number
                    swap! calls inc
                    raise |builder-failed
                reset-twig-memo!
                assert= 10 $ decode-map-as (memo-twig-by :four build 1 2 3 4) 'Number
                assert= 10 $ decode-map-as (memo-twig-by :four build 1 2 3 4) 'Number
                assert= 1 @calls
                assert= |builder-failed $ try (memo-twig-by :failed fail)
                  fn (error) error
                assert= |builder-failed $ try (memo-twig-by :failed fail)
                  fn (error) error
                assert= 3 @calls
                assert= 1 $ twig-memo-size
                reset-twig-memo!
              :tags $ #{} :unit
        'memo-twig-by0 $ %{} 'CodeEntry
          :doc "|Typed zero-argument twig memoization keyed by function and stable application key."
          :code $ quote $ defn memo-twig-by0 (key f)
            unsafe-coerce (memo-twig-by key f) 'R
          :examples $ []
          :schema $ quote $ Fn K
            Fn $ -> R
            -> R
            :generics K R
            :features :erased-cache :state
            :open :cache
        'memo-twig-by1 $ %{} 'CodeEntry
          :doc "|Typed unary twig memoization keyed by function, stable application key, and argument value."
          :code $ quote $ defn memo-twig-by1 (key f a)
            unsafe-coerce (memo-twig-by key f a) 'R
          :examples $ []
          :schema $ quote $ Fn K
            Fn A $ -> R
            , A (-> R) (:generics K A R) (:features :erased-cache :state) (:open :cache)
          :tests $ [] $ %{} 'TestEntry (:name |caches-values-and-prunes-frames)
            :code $ quote $ let
                calls $ ref 0
                build $ assert-type
                  fn (value) (swap! calls inc)
                    {} $ :value value
                  Fn Number $ -> $ Map Tag Number
              reset-twig-memo!
              begin-twig-frame!
              let
                  first-twig $ memo-twig-by1 :same build 1
                  second-twig $ memo-twig-by1 :same build 1
                  changed-twig $ memo-twig-by1 :same build 2
                assert |same-key-and-argument-reuse-identity $ identical? first-twig second-twig
                assert |changed-argument-recomputes-value $ not $ identical? second-twig changed-twig
                assert |only-cache-misses-invoke-builder $ &= 2 @calls
              finish-twig-frame!
              assert |one-key-is-retained-after-frame $ &= 1 $ twig-memo-size
              reset-twig-memo!
              reset! calls 0
              memo-twig-by1 nil build 1
              memo-twig-by1 nil build 1
              assert |nil-key-bypasses-cache $ &= 2 @calls
              assert |nil-key-is-not-retained $ &= 0 $ twig-memo-size
              reset-twig-memo!
              begin-twig-frame!
              memo-twig-by1 :a build 1
              memo-twig-by1 :b build 2
              finish-twig-frame!
              assert |first-frame-retains-two-keys $ &= 2 $ twig-memo-size
              begin-twig-frame!
              memo-twig-by1 :b build 2
              finish-twig-frame!
              assert |inactive-key-is-pruned $ &= 1 $ twig-memo-size
              begin-twig-frame!
              memo-twig-by1 :a build 1
              finish-twig-frame!
              assert |pruned-key-is-recomputed $ &= 5 @calls
              reset-twig-memo!
            :tags $ #{} :unit
        'memo-twig-by2 $ %{} 'CodeEntry
          :doc "|Typed binary twig memoization keyed by function, stable application key, and both argument values."
          :code $ quote $ defn memo-twig-by2 (key f a b)
            unsafe-coerce (memo-twig-by key f a b) 'R
          :examples $ []
          :schema $ quote $ Fn K
            Fn A B $ -> R
            , A B (-> R) (:generics K A B R) (:features :erased-cache :state) (:open :cache)
          :tests $ [] $ %{} 'TestEntry (:name |typed-and-variadic-share-cache)
            :code $ quote $ let
                calls $ ref 0
                build $ assert-type
                  fn (label amount) (swap! calls inc)
                    [] label $ str amount
                  Fn String Number $ -> $ List String
              reset-twig-memo!
              let
                  first-value $ assert-type (memo-twig-by2 :shared build |a 1) (List String)
                  legacy-value $ memo-twig-by :shared build |a 1
                assert |typed-and-variadic-share-builder-cache $ identical? first-value legacy-value
                assert= 1 @calls
                assert= ([] |a |2) (memo-twig-by2 :shared build |a 2)
                assert= 2 @calls
              reset-twig-memo!
            :tags $ #{} :unit
        'reset-twig-memo! $ %{} 'CodeEntry
          :doc "|Clear all twig memo entries and leave frame collection inactive."
          :code $ quote $ defn reset-twig-memo! ()
            reset! *twig-call-cache $ {}
            reset! *twig-frame-cache $ {}
            reset! *twig-frame-active? false
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :state)
          :tests $ [] $ %{} 'TestEntry (:name |lifecycle-returns-unit)
            :code $ quote $ do
              assert= &unit $ reset-twig-memo!
              assert= &unit $ begin-twig-frame!
              assert= &unit $ finish-twig-frame!
              assert= &unit $ finish-twig-frame!
              assert= &unit $ reset-twig-memo!
            :tags $ #{} :unit
        'twig-memo-size $ %{} 'CodeEntry
          :doc "|Return the number of retained keyed twig memo entries."
          :code $ quote $ defn twig-memo-size ()
            .fold (map-entries @*twig-call-cache) 0 $ fn (total entry)
              hint-fn $ Fn Number
                MapEntry AnyFn $ Map Dynamic $ MemoEntry Dynamic Dynamic
                -> Number
              + total $ .len $ :value entry
          :examples $ []
          :schema $ quote $ Fn (-> Number) (:features :state) (:open :cache)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns recollect.memo
    'recollect.patch $ %{} 'FileEntry
      :defs $ {}
        'PatchBatch $ %{} 'CodeEntry
          :doc "|Nominal validated patch batch. Construct with patch-batch and apply with batch .apply-to base."
          :code $ quote $ defstruct PatchBatch (:generics K V)
            :changes $ List $ recollect.schema/ChangeOp K V
            :impls PatchBatchOps
          :examples $ []
          :schema $ quote StructDef
        'PatchBatchOps $ %{} 'CodeEntry
          :doc "|Method contract for applying a validated patch batch to a base tree."
          :code $ quote $ deftrait PatchBatchOps
            .apply-to $ Fn Self T
              -> $ recollect.patch/PatchResult V
              :generics T V
          :examples $ []
          :schema $ quote Trait
        'PatchBatchOpsImpl $ %{} 'CodeEntry (:doc "|PatchBatch method implementation.")
          :code $ quote $ defimpl PatchBatch PatchBatchOps
            .apply-to $ fn (self base)
              hint-fn $ Fn (PatchBatch K V) Dynamic
                -> $ PatchResult Dynamic
                :generics K V
                :open :reflect
              patch-batch:apply-to self base
          :examples $ []
          :schema $ quote Impl
        'PatchError $ %{} 'CodeEntry
          :doc "|Structured failure returned by validated patch application. Paths point to the rejected node in the base tree."
          :code $ quote $ defenum PatchError (:unsupported-operation String)
            :unsupported-container (List recollect.patch/PatchPathSegment) Tag
            :missing-node $ List recollect.patch/PatchPathSegment
            :type-mismatch (List recollect.patch/PatchPathSegment) Tag Tag
            :invalid-index (List recollect.patch/PatchPathSegment) Number Number
          :examples $ []
          :schema $ quote EnumDef
        'PatchPathSegment $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum PatchPathSegment (:field Tag) (:name String) (:index Number) (:key String)
          :examples $ []
          :schema $ quote EnumDef
        'PatchResult $ %{} 'CodeEntry
          :doc "|Nominal patch result carrying an open twig payload on success or a diagnostic PatchError."
          :code $ quote $ defenum PatchResult (:generics V) (:ok V) (:err recollect.patch/PatchError)
          :examples $ []
          :schema $ quote EnumDef
        'as-list $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn as-list (v)
            if (list? v) (Some v) None
          :examples $ []
          :schema $ quote $ Fn Base
            -> $ Option $ List Dynamic
            :generics Base
            :open :reflect
          :tags $ #{} :scaffold
        'as-map $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn as-map (v)
            if (map? v) (Some v) None
          :examples $ []
          :schema $ quote $ Fn Base
            -> $ Option $ Map Dynamic Dynamic
            :generics Base
            :open :reflect
          :tags $ #{} :scaffold
        'as-number $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn as-number (v)
            if (number? v) (Some v) None
          :examples $ []
          :schema $ quote $ Fn Base
            -> $ Option Number
            :generics Base
            :open :decode
          :tags $ #{} :scaffold
        'as-set $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn as-set (v)
            if (set? v) (Some v) None
          :examples $ []
          :schema $ quote $ Fn Base
            -> $ Option $ Set Dynamic
            :generics Base
            :open :reflect
          :tags $ #{} :scaffold
        'empty-patch-path $ %{} 'CodeEntry (:doc "|类型化的根补丁路径。")
          :code $ quote $ defn empty-patch-path () ([])
          :examples $ []
          :schema $ quote $ Fn
            -> $ List PatchPathSegment
        'patch-assoc $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn patch-assoc (base k data)
            cond
                enum? base
                match (as-number k)
                  (:some idx) (&enum:assoc base idx data)
                  (:none)
                    raise $ str "|patch-assoc expected a Number index for enum, got: " k
              (list? base)
                match (as-number k)
                  (:some idx) (.assoc base idx data)
                  (:none)
                    raise $ str "|patch-assoc expected a Number index for list, got: " k
              (map? base) (.assoc base k data)
              true $ raise-unsupported-container base
          :examples $ []
          :schema $ quote $ Fn Base Key Value (-> Dynamic) (:generics Base Key Value) (:features :js-ffi) (:open :decode)
        'patch-batch $ %{} 'CodeEntry
          :doc "|Wrap a list of public change-op values as a method-oriented PatchBatch."
          :code $ quote $ defn patch-batch (changes)
            %{} PatchBatch $ :changes changes
          :examples $ []
          :schema $ quote $ Fn
            List $ schema/ChangeOp K V
            -> $ PatchBatch K V
            :generics K V
          :tags $ #{} :scaffold
        'patch-batch:apply-to $ %{} 'CodeEntry
          :doc "|应用 PatchBatch，委托 try-patch-twig 返回同一名义 PatchResult。成功 payload 仍开放，不能仅凭方法返回声明把它当作原应用类型；网络值须在成功后完整解码。"
          :code $ quote $ defn patch-batch:apply-to (self base)
            try-patch-twig base $ :changes self
          :examples $ []
          :schema $ quote $ Fn (PatchBatch K V) Dynamic
            -> $ PatchResult Dynamic
            :generics K V
            :open :reflect
          :tags $ #{} :scaffold
        'patch-child $ %{} 'CodeEntry
          :doc "|Apply a change to a child read with patch-get; a missing child is patched as nil, so :replace can create it."
          :code $ quote $ defn patch-child (old-option change)
            match old-option
              (:some old) (patch-one old change)
              (:none) (patch-one nil change)
          :examples $ []
          :schema $ quote $ Fn (Option Base) (schema/ChangeOp Dynamic Dynamic) (-> Dynamic) (:generics Base) (:open :reflect)
        'patch-error-message $ %{} 'CodeEntry
          :doc "|Render a structured PatchError for compatibility APIs and logs."
          :code $ quote $ defn patch-error-message (error)
            match error
              (:unsupported-operation operation) (str "|Unsupported patch operation: " operation)
              (:unsupported-container path actual)
                if (empty? path) (str "|Unsupported-patch-container-type: " actual)
                  str "|Unsupported patch container at " (str path) "|: " actual
              (:missing-node path)
                str "|Missing patch node at " $ str path
              (:type-mismatch path expected actual)
                str "|Patch type mismatch at " (str path) "|, expected " expected "| but found " actual
              (:invalid-index path index size)
                str "|Invalid patch index at " (str path) "|: " index "| for size " size
          :examples $ []
          :schema $ quote $ Fn PatchError (-> String)
          :tags $ #{} :scaffold
        'patch-get $ %{} 'CodeEntry
          :doc "|Read the child node at k as an Option: none for a missing map key or struct field; list and enum indexes must exist."
          :code $ quote $ defn patch-get (base k)
            if (map? base) (get base k)
              if (list? base)
                match (as-number k)
                  (:some idx)
                    Some $ .unwrap $ .get base idx
                  (:none)
                    raise $ str "|patch-get expected a Number index for list, got: " k
                if (enum? base)
                  match (as-number k)
                    (:some idx)
                      Some $ &enum:nth base idx
                    (:none)
                      raise $ str "|patch-get expected a Number index for enum, got: " k
                  if (struct? base)
                    if (tag? k)
                      get (&struct:to-map base) k
                      , None
                    raise-unsupported-container base
          :examples $ []
          :schema $ quote $ Fn Base Key
            -> $ Option Dynamic
            :generics Base Key
            :open :decode
          :tests $ []
            %{} 'TestEntry (:name |rejects-unsupported-containers)
              :code $ quote $ let
                  message $ try
                    do (patch-get 1 :x) |unexpected-success
                    fn (error) error
                assert |unsupported-container-includes-type $ &= "|Unsupported-patch-container-type: :number" message
              :tags $ #{} :unit
            %{} 'TestEntry (:name |reads-typed-struct-field)
              :code $ quote $ let
                  Person $ defstruct Person $ :name String
                  person $ %{} Person $ :name |Ada
                assert= (Some |Ada) (patch-get person :name)
            %{} 'TestEntry (:name |legacy-map-read-keeps-nil-and-falsey-values)
              :code $ quote $ let
                  source $ {} (:nil nil) (:false false) (:zero 0) (:empty |) (nil |nil-key)
                assert= None $ patch-get source :missing
                assert= (Some nil) (patch-get source :nil)
                assert= (Some false) (patch-get source :false)
                assert= (Some 0) (patch-get source :zero)
                assert= (Some |) (patch-get source :empty)
                assert= (Some |nil-key) (patch-get source nil)
              :tags $ #{} :unit
            %{} 'TestEntry (:name |legacy-struct-read-is-tag-only-and-keeps-nil)
              :code $ quote $ let
                  Sample $ defstruct Sample $ :field Dynamic
                  sample $ Sample :field false
                  nil-sample $ Sample :field nil
                assert= (Some false) (patch-get sample :field)
                assert= (Some nil) (patch-get nil-sample :field)
                assert= None $ patch-get sample :unknown
                assert= None $ patch-get sample |field
                assert= None $ patch-get sample 'field
              :tags $ #{} :unit
        'patch-map $ %{} 'CodeEntry
          :doc "|Apply map-splice patch by removing specified keys and merging in new entries."
          :code $ quote $ defn patch-map (base removed added) (patch-map-typed base removed added)
          :examples $ [] $ quote
            patch-map
              {} (:a 1) (:b 2)
              #{} :a
              {} $ :c 3
          :schema $ quote $ Fn (Map Dynamic Dynamic) (Set Dynamic) (Map Dynamic Dynamic)
            -> $ Map Dynamic Dynamic
            :open :reflect
          :tests $ [] $ %{} 'TestEntry (:name |keeps-heterogeneous-patch-contract)
            :code $ quote $ assert=
              {} (:keep 2) (42 |answer) (|flag true)
              patch-map
                {} (:drop 1) (:keep 2)
                #{} :drop
                {} (42 |answer) (|flag true)
            :tags $ #{} :unit
        'patch-map-set $ %{} 'CodeEntry
          :doc "|Set a key-value pair in a map. Equivalent to assoc."
          :code $ quote $ defn patch-map-set (base k data) (patch-assoc base k data)
          :examples $ [] $ quote
            patch-map-set
              {} $ :a 1
              , :b 2
          :schema $ quote $ Fn Base Key Value (-> Dynamic) (:generics Base Key Value) (:open :reflect)
        'patch-map-typed $ %{} 'CodeEntry
          :doc "|Apply a map splice whose keys and values follow a known Map contract."
          :code $ quote $ defn patch-map-typed (base removed added)
            foldl (.to-list added)
              foldl (.to-list removed) base $ fn (acc k) (.dissoc acc k)
              fn (acc pair)
                let[] (k v) pair $ .assoc acc k v
          :examples $ []
          :schema $ quote $ Fn (Map K V) (Set K) (Map K V)
            -> $ Map K V
            :generics K V
          :tests $ [] $ %{} 'TestEntry (:name |keeps-known-key-and-value-types)
            :code $ quote $ let
                patched $ patch-map-typed
                  {} (:a 1) (:b 2)
                  #{} :a
                  {} $ :c 3
              assert= 5 $ +
                .unwrap $ get patched :b
                .unwrap $ get patched :c
              assert= None $ get patched :a
            :tags $ #{} :unit
        'patch-one $ %{} 'CodeEntry
          :doc "|Apply a single change operation to base data. Dispatches to appropriate patch function based on operation tag."
          :code $ quote $ defn patch-one (base change)
            match change
              (:replace data) data
              (:vec-append data)
                match (as-list base)
                  (:some xs) (patch-vector-append xs data)
                  (:none) (raise-patch-one-mismatch base)
              (:vec-drop data)
                match (as-list base)
                  (:some xs) (patch-vector-drop xs data)
                  (:none) (raise-patch-one-mismatch base)
              (:assoc k data) (patch-map-set base k data)
              (:set-splice removed added)
                match (as-set base)
                  (:some s) (patch-set s removed added)
                  (:none) (raise-patch-one-mismatch base)
              (:map-splice removed added)
                match (as-map base)
                  (:some m) (patch-map m removed added)
                  (:none) (raise-patch-one-mismatch base)
              (:update k c0)
                let
                    old-val $ patch-get base k
                  patch-assoc base k $ patch-child old-val c0
              (:update-in ks c0)
                match (destruct-list ks)
                  (:none) (patch-one base c0)
                  (:some k0 rest-ks)
                    let
                        old-val $ patch-get base k0
                      patch-assoc base k0 $ patch-child old-val $ schema/change-op :update-in rest-ks c0
              (:pick k changes)
                let
                    old-val $ patch-get base k
                  patch-assoc base k $ match old-val
                    (:some old) (patch-twig old changes)
                    (:none) (patch-twig nil changes)
              (:pick-in ks changes)
                match (destruct-list ks)
                  (:none) (patch-twig base changes)
                  (:some k0 rest-ks)
                    let
                        old-val $ patch-get base k0
                      patch-assoc base k0 $ patch-child old-val $ schema/change-op :pick-in rest-ks changes
              _ $ raise $ str |Unknown-patch-operation: change
          :examples $ []
          :schema $ quote $ Fn Dynamic (schema/ChangeOp Dynamic Dynamic) (-> Dynamic) (:open :reflect)
          :tests $ [] $ %{} 'TestEntry (:name |rejects-unknown-operations)
            :code $ quote $ let
                result $ try
                    patch-one ({})
                      assert-type (parse-cirru-edn "|:: :bogus") 'recollect.schema/change-op
                  fn (_error) :caught
              assert |unknown-operation-is-rejected $ &= :caught result
            :tags $ #{} :unit
        'patch-path-segment $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn patch-path-segment (value)
            cond
                tag? value
                PatchPathSegment :field value
              (string? value) (PatchPathSegment :name value)
              (number? value) (PatchPathSegment :index value)
              true $ PatchPathSegment :key $ str value
          :examples $ []
          :schema $ quote $ Fn K (-> PatchPathSegment) (:generics K) (:open :decode)
        'patch-set $ %{} 'CodeEntry
          :doc "|Apply set-splice patch by removing and adding elements to a set."
          :code $ quote $ defn patch-set (base removed added)
            &union (recollect.diff/set-difference-dynamic base removed) added
          :examples $ [] $ quote
            patch-set (#{} 1 2 3) (#{} 1) (#{} 4)
          :schema $ quote $ Fn (Set T) (Set T) (Set T)
            -> $ Set T
            :generics T
        'patch-twig $ %{} 'CodeEntry
          :doc "|沿旧热路径应用 changes，返回更新后的开放数据，不返回 PatchResult；非法操作会抛错。旧字段更新路径支持 Map/List/Enum，不支持 Struct 字段更新。Struct 或网络输入使用 try-patch-twig，并显式处理 PatchResult 的 :ok / :err；不扩大此兼容入口的运行时能力。"
          :code $ quote $ defn patch-twig (base changes)
            match (destruct-list changes)
              (:none) base
              (:some c0 cs)
                recur (patch-one base c0) cs
          :examples $ []
            quote $ let
                old $ {} $ :a 1
                new $ {} $ :a 2
                changes $ assert-type
                  recollect.diff/diff-twig old new $ {}
                  List recollect.schema/change-op
              patch-twig old changes
            quote $ patch-twig
              {} $ :a 1
              [] $ schema/change-op :assoc :a 2
          :schema $ quote $ Fn Dynamic
            List $ schema/ChangeOp Dynamic Dynamic
            -> Dynamic
            :open :reflect
          :tests $ []
            %{} 'TestEntry (:name |roundtrips-diff-results)
              :code $ quote $ do
                let
                    old $ {} (:id 1) (:data 1)
                    updated $ {} (:id 2) (:data 1)
                    changes $ recollect.diff/diff-twig old updated $ {} (:key :id)
                  assert |map-key-replacement-roundtrips $ &= updated $ patch-twig old changes
                let
                    old $ {} $ :a
                      {} $ :b 1
                    updated $ {} $ :a
                      {} $ :c 2
                    changes $ recollect.diff/diff-twig old updated $ {} (:key :id)
                  assert |nested-map-splice-roundtrips $ &= updated $ patch-twig old changes
                let
                    old $ {} $ :a (#{} 1 2 3)
                    updated $ {} $ :a (#{} 2 3 4)
                    changes $ recollect.diff/diff-twig old updated $ {} (:key :id)
                  assert |set-splice-roundtrips $ &= updated $ patch-twig old changes
                let
                    old $ {} $ :a ([] 1 2 3 4)
                    updated $ {} $ :a ([] 1 6 7 8)
                    changes $ recollect.diff/diff-twig old updated $ {} (:key :id)
                  assert |list-pick-roundtrips $ &= updated $ patch-twig old changes
                let
                    old $ :: :a 1 $ {} (:a 1)
                    updated $ :: :a 1 $ {} (:a 2)
                    changes $ recollect.diff/diff-twig old updated $ {}
                  assert |nested-tuple-roundtrips $ &= updated $ patch-twig old changes
                let
                    old $ schema/change-op :assoc :name |Lily
                    updated $ schema/change-op :assoc :name |Lucy
                    changes $ recollect.diff/diff-twig old updated $ {}
                  assert |enum-record-roundtrips $ &= updated $ patch-twig old changes
              :tags $ #{} :unit
            %{} 'TestEntry (:name |budgeted-complete-roundtrip)
              :code $ quote $ let
                  old $ {}
                    :account $ {} $ :name |Ada
                    :items $ [] 1 2 3
                  updated $ {}
                    :account $ {} $ :name |Grace
                    :items $ [] 1 4 3 5
                  outcome $ diff-twig-budgeted old updated ({}) (unlimited-diff-budget &unit)
                match outcome
                  (:complete changes _)
                    assert |budgeted-complete-roundtrips $ &= updated $ patch-twig old changes
                  _ $ assert |budgeted-roundtrip-must-complete false
              :tags $ #{} :unit
            %{} 'TestEntry (:name |nil-key-identity-roundtrip)
              :code $ quote $ let
                  old $ {} (nil false) (:x 1)
                  updated $ {} (nil 2) (:x 1)
                assert |nil-key-replace-roundtrip $ &= updated $ patch-twig old
                  recollect.diff/diff-twig old updated $ {}
                match
                  diff-twig-budgeted old updated ({}) (unlimited-diff-budget &unit)
                  (:complete changes _)
                    assert |nil-key-budgeted-replace-roundtrip $ &= updated $ patch-twig old changes
                  _ $ assert |nil-key-budgeted-roundtrip-must-complete false
              :tags $ #{} :unit
        'patch-type-mismatch $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn patch-type-mismatch (path expected actual-val)
            PatchResult :err $ PatchError :type-mismatch path expected $ value-kind actual-val
          :examples $ []
          :schema $ quote $ Fn (List PatchPathSegment) Tag V
            -> $ PatchResult Dynamic
            :generics V
            :open :reflect
          :tags $ #{} :scaffold
        'patch-unsupported-container $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn patch-unsupported-container (path base)
            PatchResult :err $ PatchError :unsupported-container path $ value-kind base
          :examples $ []
          :schema $ quote $ Fn (List PatchPathSegment) Base
            -> $ PatchResult Dynamic
            :generics Base
            :open :reflect
          :tags $ #{} :scaffold
        'patch-vector-append $ %{} 'CodeEntry
          :doc "|Append elements to a vector. Used for :vec-append operations."
          :code $ quote $ defn patch-vector-append (base data) (.concat base data)
          :examples $ [] $ quote
            patch-vector-append ([] 1 2) ([] 3 4)
          :schema $ quote $ Fn (List T) (List T)
            -> $ List T
            :generics T
        'patch-vector-drop $ %{} 'CodeEntry
          :doc "|Drop trailing elements from a vector. Takes first n elements."
          :code $ quote $ defn patch-vector-drop (base data)
            .slice base 0 $ Some data
          :examples $ [] $ quote
            patch-vector-drop ([] 1 2 3 4) 2
          :schema $ quote $ Fn (List T) Number
            -> $ List T
            :generics T
        'raise-patch-one-mismatch $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn raise-patch-one-mismatch (base)
            raise $ str "|patch-one cannot apply this change to: " $ value-kind base
          :examples $ []
          :schema $ quote $ Fn Base (-> Never) (:generics Base) (:open :reflect)
          :tags $ #{} :scaffold
        'raise-unsupported-container $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn raise-unsupported-container (base)
            raise $ str "|Unsupported-patch-container-type: " $ value-kind base
          :examples $ []
          :schema $ quote $ Fn Base (-> Never) (:generics Base) (:open :reflect)
          :tags $ #{} :scaffold
        'resolve-struct-field-key $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn resolve-struct-field-key (k)
            cond
                tag? k
                Some k
              (string? k)
                Some $ to-tag k
              true None
          :examples $ []
          :schema $ quote $ Fn K
            -> $ Option Tag
            :generics K
            :open :decode
          :tags $ #{} :scaffold
        'try-patch-assoc $ %{} 'CodeEntry
          :doc "|Associate a validated patch result without raising."
          :code $ quote $ defn try-patch-assoc (base k data path)
            let
                next-path $ append path $ patch-path-segment k
              cond
                  map? base
                  PatchResult :ok $ .assoc base k data
                (list? base)
                  match (as-number k)
                    (:some idx)
                      if
                        and
                          = idx $ floor idx
                          &>= idx 0
                          &< idx $ .len base
                        PatchResult :ok $ .assoc base idx data
                        PatchResult :err $ PatchError :invalid-index next-path idx $ .len base
                    (:none) (patch-type-mismatch path :number k)
                (enum? base)
                  match (as-number k)
                    (:some idx)
                      if
                        and
                          = idx $ floor idx
                          &>= idx 1
                          &< idx $ &enum:count base
                        PatchResult :ok $ &enum:assoc base idx data
                        PatchResult :err $ PatchError :invalid-index next-path idx $ &enum:count base
                    (:none) (patch-type-mismatch path :number k)
                (struct? base)
                  match (resolve-struct-field-key k)
                    (:some field)
                      if (contains-field? base field)
                        match (try-struct-assoc base k data)
                          (:ok updated) (PatchResult :ok updated)
                          (:err _error) (patch-type-mismatch next-path :field-value data)
                        PatchResult :err $ PatchError :missing-node next-path
                    (:none) (patch-type-mismatch path :field-key k)
                true $ patch-unsupported-container path base
          :examples $ []
          :schema $ quote $ Fn Base Key Value (List PatchPathSegment)
            -> $ PatchResult Dynamic
            :generics Base Key Value
            :open :decode
          :tags $ #{} :scaffold
          :tests $ []
            %{} 'TestEntry (:name |checks-dynamic-struct-field-writes)
              :code $ quote $ let
                  CheckedPerson $ defstruct CheckedPerson (:name String) (:age Number)
                  base $ %{} CheckedPerson (:name |Ada) (:age 20)
                  path $ [] $ PatchPathSegment :field :person
                assert=
                  PatchResult :ok $ %{} CheckedPerson (:name |Ada) (:age 21)
                  try-patch-assoc base :age 21 path
                assert=
                  PatchResult :ok $ %{} CheckedPerson (:name |Grace) (:age 20)
                  try-patch-assoc base |name |Grace path
                assert=
                  PatchResult :err $ PatchError :type-mismatch
                    append path $ PatchPathSegment :field :age
                    , :field-value :string
                  try-patch-assoc base :age |wrong path
                assert=
                  PatchResult :err $ PatchError :type-mismatch
                    append path $ PatchPathSegment :name |name
                    , :field-value :number
                  try-patch-assoc base |name 42 path
                assert= (PatchResult :ok 20) (try-patch-get base :age path)
                assert= (PatchResult :ok |Ada) (try-patch-get base |name path)
                assert=
                  %{} CheckedPerson (:name |Ada) (:age 20)
                  , base
              :tags $ #{} :unit
            %{} 'TestEntry (:name |preserves-enum-tag-index)
              :code $ quote $ do
                assert=
                  PatchResult :err $ PatchError :invalid-index
                    [] $ PatchPathSegment :index 0
                    , 0 3
                  try-patch-assoc (:: :sample 1 2) 0 7 $ empty-patch-path
                assert= (PatchResult :ok :sample)
                  try-patch-get (:: :sample 1 2) 0 $ empty-patch-path
                assert=
                  PatchResult :ok $ [] 7 2
                  try-patch-assoc ([] 1 2) 0 7 $ empty-patch-path
              :tags $ #{} :unit
        'try-patch-get $ %{} 'CodeEntry (:doc "|Read a patch path segment without raising.")
          :code $ quote $ defn try-patch-get (base k path)
            let
                next-path $ append path $ patch-path-segment k
              cond
                  map? base
                  if (contains? base k)
                    PatchResult :ok $ .unwrap $ get base k
                    PatchResult :err $ PatchError :missing-node next-path
                (list? base)
                  match (as-number k)
                    (:some idx)
                      if
                        and
                          = idx $ floor idx
                          &>= idx 0
                          &< idx $ .len base
                        PatchResult :ok $ .unwrap $ .get base idx
                        PatchResult :err $ PatchError :invalid-index next-path idx $ .len base
                    (:none) (patch-type-mismatch path :number k)
                (enum? base)
                  match (as-number k)
                    (:some idx)
                      if
                        and
                          = idx $ floor idx
                          &>= idx 0
                          &< idx $ &enum:count base
                        PatchResult :ok $ &enum:nth base idx
                        PatchResult :err $ PatchError :invalid-index next-path idx $ &enum:count base
                    (:none) (patch-type-mismatch path :number k)
                (struct? base)
                  match (resolve-struct-field-key k)
                    (:some field)
                      if (contains-field? base field)
                        PatchResult :ok $ .unwrap $ get (&struct:to-map base) field
                        PatchResult :err $ PatchError :missing-node next-path
                    (:none) (patch-type-mismatch path :field-key k)
                true $ patch-unsupported-container path base
          :examples $ []
          :schema $ quote $ Fn Base Key (List PatchPathSegment)
            -> $ PatchResult Dynamic
            :generics Base Key
            :open :decode
          :tags $ #{} :scaffold
        'try-patch-one $ %{} 'CodeEntry
          :doc "|Apply one change operation atomically and return Result."
          :code $ quote $ defn try-patch-one (base change)
            let
                path $ empty-patch-path
              try-patch-one-at base change path
          :examples $ []
          :schema $ quote $ Fn Dynamic (schema/ChangeOp Dynamic Dynamic)
            -> $ PatchResult Dynamic
            :open :reflect
          :tags $ #{} :scaffold
        'try-patch-one-at $ %{} 'CodeEntry
          :doc "|Apply one change operation at a diagnostic path."
          :code $ quote $ defn try-patch-one-at (base change path)
            match change
              (:replace data) (PatchResult :ok data)
              (:vec-append data)
                match (as-list base)
                  (:some xs)
                    PatchResult :ok $ patch-vector-append xs data
                  (:none) (patch-type-mismatch path :list base)
              (:vec-drop data)
                match (as-list base)
                  (:some xs)
                    if
                      and
                        = data $ floor data
                        &>= data 0
                        &<= data $ .len xs
                      PatchResult :ok $ patch-vector-drop xs data
                      PatchResult :err $ PatchError :invalid-index path data $ .len xs
                  (:none) (patch-type-mismatch path :list base)
              (:assoc k data) (try-patch-assoc base k data path)
              (:set-splice removed added)
                match (as-set base)
                  (:some s)
                    PatchResult :ok $ patch-set s removed added
                  (:none) (patch-type-mismatch path :set base)
              (:map-splice removed added)
                match (as-map base)
                  (:some m)
                    PatchResult :ok $ patch-map m removed added
                  (:none) (patch-type-mismatch path :map base)
              (:update k c0)
                match (try-patch-get base k path)
                  (:err error) (PatchResult :err error)
                  (:ok old-val)
                    let
                        next-path $ append path $ patch-path-segment k
                      match (try-patch-one-at old-val c0 next-path)
                        (:err error) (PatchResult :err error)
                        (:ok next-val) (try-patch-assoc base k next-val path)
              (:update-in ks c0)
                match (destruct-list ks)
                  (:none) (try-patch-one-at base c0 path)
                  (:some k0 rest-ks)
                    match (try-patch-get base k0 path)
                      (:err error) (PatchResult :err error)
                      (:ok old-val)
                        let
                            next-path $ append path $ patch-path-segment k0
                          match
                            try-patch-one-at old-val (schema/change-op :update-in rest-ks c0) next-path
                            (:err error) (PatchResult :err error)
                            (:ok next-val) (try-patch-assoc base k0 next-val path)
              (:pick k changes)
                match (try-patch-get base k path)
                  (:err error) (PatchResult :err error)
                  (:ok old-val)
                    let
                        next-path $ append path $ patch-path-segment k
                      match (try-patch-twig-at old-val changes next-path)
                        (:err error) (PatchResult :err error)
                        (:ok next-val) (try-patch-assoc base k next-val path)
              (:pick-in ks changes)
                match (destruct-list ks)
                  (:none) (try-patch-twig-at base changes path)
                  (:some k0 rest-ks)
                    match (try-patch-get base k0 path)
                      (:err error) (PatchResult :err error)
                      (:ok old-val)
                        let
                            next-path $ append path $ patch-path-segment k0
                          match
                            try-patch-one-at old-val (schema/change-op :pick-in rest-ks changes) next-path
                            (:err error) (PatchResult :err error)
                            (:ok next-val) (try-patch-assoc base k0 next-val path)
              _ $ PatchResult :err $ PatchError :unsupported-operation (str change)
          :examples $ []
          :schema $ quote $ Fn Base (schema/ChangeOp Dynamic Dynamic) (List PatchPathSegment)
            -> $ PatchResult Dynamic
            :generics Base
            :open :reflect
          :tags $ #{} :scaffold
        'try-patch-twig $ %{} 'CodeEntry
          :doc "|原子应用补丁批次，返回名义 PatchResult：:ok 携带开放数据，:err 携带 PatchError；不是自动保留输入类型的 Result<T,PatchError>。支持对已有 Struct 进行受检字段更新，失败不暴露部分结果。网络边界先 decode-changes，在独立 wire tree 应用，再完整 decode 为应用类型；匿名 EDN Enum 不能凭相同 tag 冒充名义 Option 字段。"
          :code $ quote $ defn try-patch-twig (base changes)
            let
                path $ empty-patch-path
              try-patch-twig-at base changes path
          :examples $ []
          :schema $ quote $ Fn Dynamic
            List $ schema/ChangeOp Dynamic Dynamic
            -> $ PatchResult Dynamic
            :open :reflect
          :tags $ #{} :scaffold
          :tests $ []
            %{} 'TestEntry (:name |applies-valid-batches)
              :code $ quote $ do
                let
                    base $ {} $ :a
                      {} $ :b 1
                    changes $ [] $ schema/change-op :update-in ([] :a :b) (schema/change-op :replace 2)
                    expected $ {} $ :a
                      {} $ :b 2
                  match (try-patch-twig base changes)
                    (:ok result)
                      assert |applies-valid-batches $ &= expected result
                    (:err _) (assert |applies-valid-batches false)
                let
                    base $ {} $ :n 1
                    changes $ [] $ schema/change-op :assoc :n 2
                    batch $ patch-batch changes
                    expected $ {} $ :n 2
                  match (batch .apply-to base)
                    (:ok result)
                      assert |applies-batches $ &= expected result
                    (:err _) (assert |applies-batches false)
              :tags $ #{} :unit
            %{} 'TestEntry (:name |reports-structured-path-errors)
              :code $ quote $ do
                let
                    base $ {} $ :a ([] 1)
                    changes $ [] $ schema/change-op :update-in ([] :a 3) (schema/change-op :replace 2)
                    expected $ PatchError :invalid-index
                      [] (PatchPathSegment :field :a) (PatchPathSegment :index 3)
                      , 3 1
                  match (try-patch-twig base changes)
                    (:ok _) (assert |structured-path-errors false)
                    (:err e)
                      assert |structured-path-errors $ &= expected e
                let
                    base $ {} $ :a 1
                    changes $ [] $ schema/change-op :update :missing (schema/change-op :replace 2)
                    expected $ PatchError :missing-node $ [] (PatchPathSegment :field :missing)
                  match (try-patch-twig base changes)
                    (:ok _) (assert |structured-path-errors false)
                    (:err e)
                      assert |structured-path-errors $ &= expected e
              :tags $ #{} :unit
            %{} 'TestEntry (:name |rejects-batches-atomically)
              :code $ quote $ let
                  base $ {} $ :stable 1
                  changes $ [] (schema/change-op :assoc :temporary 2)
                    schema/change-op :update :missing $ schema/change-op :replace 3
                  result $ try-patch-twig base changes
                match result
                  (:ok _) (assert |rejects-atomically false)
                  (:err e)
                    assert |rejects-atomically $ &=
                      PatchError :missing-node $ [] $ PatchPathSegment :field :missing
                      , e
                assert |base-unchanged $ &=
                  {} $ :stable 1
                  , base
              :tags $ #{} :unit
            %{} 'TestEntry (:name |rejects-container-and-payload-types)
              :code $ quote $ do
                match
                  try-patch-one 1 $ schema/change-op :vec-append $ [] 2
                  (:ok _) (assert |container-types false)
                  (:err e)
                    assert |container-types $ &=
                      PatchError :type-mismatch ([]) :list :number
                      , e
                match
                  try-patch-one ([])
                    schema/change-op :map-splice (#{} :a) ({})
                  (:ok _) (assert |container-types false)
                  (:err e)
                    assert |container-types $ &=
                      PatchError :type-mismatch ([]) :map :list
                      , e
              :tags $ #{} :unit
            %{} 'TestEntry (:name |struct-diff-checked-boundary)
              :code $ quote $ let
                  old $ recollect.test.fixture/Person :name |Ada :age 1
                  next $ recollect.test.fixture/Person :name |Ada :age 2
                  changes $ schema/decode-changes $ parse-cirru-edn
                    format-cirru-edn $ recollect.diff/diff-twig old next $ {}
                  batch $ patch-batch changes
                assert= "|Unsupported-patch-container-type: :struct" $ try (patch-twig old changes)
                  fn (message) message
                assert= (PatchResult :ok next) (try-patch-twig old changes)
                assert= (PatchResult :ok next) (batch.apply-to old)
                assert= (recollect.test.fixture/Person :name |Ada :age 1) old
              :tags $ #{} :struct-patch-boundary :unit
            %{} 'TestEntry (:name |struct-batch-errors-are-atomic)
              :code $ quote $ let
                  base $ recollect.test.fixture/Person :name |Ada :age 1
                  valid-change $ schema/change-op :assoc :age 2
                assert=
                  PatchResult :err $ PatchError :type-mismatch
                    [] $ PatchPathSegment :field :name
                    , :field-value :number
                  try-patch-twig base $ [] valid-change $ schema/change-op :assoc :name 42
                assert=
                  PatchResult :err $ PatchError :missing-node $ [] (PatchPathSegment :field :missing)
                  try-patch-twig base $ [] valid-change $ schema/change-op :assoc :missing 42
                assert= (recollect.test.fixture/Person :name |Ada :age 1) base
              :tags $ #{} :struct-patch-boundary :unit
            %{} 'TestEntry (:name |wire-option-decoded-after-patch)
              :code $ quote $ let
                  typed-old $ recollect.test.fixture/OptionalProfile :name |Ada :score None
                  typed-next $ recollect.test.fixture/OptionalProfile :name |Ada :score $ Some 2
                  wire-old $ parse-cirru-edn $ format-cirru-edn
                    {} (:name |Ada)
                      :score $ :: :none
                  wire-next $ parse-cirru-edn $ format-cirru-edn
                    {} (:name |Ada)
                      :score $ :: :some 2
                  changes $ schema/decode-changes $ parse-cirru-edn
                    format-cirru-edn $ recollect.diff/diff-twig wire-old wire-next $ {}
                match (try-patch-twig typed-old changes)
                  (:err error)
                    assert=
                      PatchError :type-mismatch
                        [] $ PatchPathSegment :field :score
                        , :field-value :enum
                      , error
                  (:ok _) (raise |expected-nominal-option-rejection)
                match (try-patch-twig wire-old changes)
                  (:ok raw)
                    do (assert= wire-next raw)
                      assert=
                        Result :err "|decode-map-as failed at $.score: expected number, got enum"
                        try-decode-map-as raw 'recollect.test.fixture/OptionalProfile
                      let
                          raw-map $ decode-map-as raw $ Map Tag Dynamic
                          decoded-name $ decode-map-as
                            .unwrap $ get raw-map :name
                            , String
                          encoded $ .unwrap $ get raw-map :score
                          decoded-score $ match encoded
                            (:some value)
                              Some $ decode-map-as value Number
                            (:none) None
                            _ $ raise |invalid-profile-option
                        assert= typed-next $ recollect.test.fixture/OptionalProfile :name decoded-name :score decoded-score
                  (:err error)
                    raise $ patch-error-message error
                assert= (recollect.test.fixture/OptionalProfile :name |Ada :score None) typed-old
                assert=
                  parse-cirru-edn $ format-cirru-edn $ {} (:name |Ada)
                    :score $ :: :none
                  , wire-old
              :tags $ #{} :struct-patch-boundary :unit
            %{} 'TestEntry (:name |validates-edn-after-patching)
              :code $ quote $ let
                  old $ {} (true |old) (1 |old) (:removed 0)
                  next $ {} (true |bool) (1 |number)
                    :items $ [] nil $ {} (:enabled false)
                  changes $ recollect.diff/diff-twig old next $ {}
                  expected $ edn:parse $ format-cirru-edn next
                match (try-patch-twig old changes)
                  (:ok raw)
                    do (assert= next raw)
                      match
                        edn:parse $ format-cirru-edn raw
                        (:ok value)
                          do
                            assert= expected $ Result :ok value
                            assert= expected $ edn:parse $ edn:format value
                        (:err message) (raise message)
                  (:err error)
                    raise $ patch-error-message error
                let
                    profile $ recollect.test.fixture/OptionalProfile :name |Ada :score None
                    replacement $ [] $ schema/change-op :replace profile
                  match (try-patch-twig old replacement)
                    (:ok raw) (assert= profile raw)
                    (:err error)
                      raise $ patch-error-message error
              :tags $ #{} :unit
        'try-patch-twig-at $ %{} 'CodeEntry
          :doc "|Fold a patch batch at a diagnostic path, stopping at the first error."
          :code $ quote $ defn try-patch-twig-at (base changes path)
            match (destruct-list changes)
              (:none) (PatchResult :ok base)
              (:some c0 cs)
                match (try-patch-one-at base c0 path)
                  (:ok next-base) (recur next-base cs path)
                  (:err error) (PatchResult :err error)
          :examples $ []
          :schema $ quote $ Fn Dynamic
            List $ schema/ChangeOp Dynamic Dynamic
            List PatchPathSegment
            -> $ PatchResult Dynamic
            :open :reflect
          :tags $ #{} :scaffold
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns recollect.patch
          :require (recollect.schema :as schema)
            recollect.util :refer $ vec-add seq-add value-kind
            recollect.diff :refer $ diff-twig-budgeted unlimited-diff-budget
    'recollect.schema $ %{} 'FileEntry
      :defs $ {}
        'ChangeOp $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum ChangeOp (:generics K V) (:replace V)
            :vec-append $ List V
            :vec-drop Number
            :assoc K V
            :set-splice (Set V) (Set V)
            :map-splice (Set K) (Map K V)
            :update K $ recollect.schema/ChangeOp K V
            :update-in (List K) (recollect.schema/ChangeOp K V)
            :pick K $ List $ recollect.schema/ChangeOp K V
            :pick-in (List K)
              List $ recollect.schema/ChangeOp K V
          :examples $ []
          :schema $ quote EnumDef
        'change-op $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def change-op ChangeOp
          :examples $ []
          :schema $ quote EnumDef
        'decode-change-op $ %{} 'CodeEntry (:doc "|按变体标签与载荷类型校验单个 change-op，嵌套操作递归解码。")
          :code $ quote $ defn decode-change-op (x)
            if (enum? x)
              &let
                kind $ &enum:nth x 0
                &let
                  size $ &enum:count x
                  cond
                      and (&= kind :replace) (&= size 2)
                      change-op :replace $ &enum:nth x 1
                    (and (&= kind :vec-append) (&= size 2))
                      match
                        try-decode-map-as (&enum:nth x 1) (List Dynamic)
                        (:ok data) (change-op :vec-append data)
                        (:err _)
                          raise $ str "|recollect cannot decode change operation: " x
                    (and (&= kind :vec-drop) (&= size 2))
                      match
                        try-decode-map-as (&enum:nth x 1) Number
                        (:ok data) (change-op :vec-drop data)
                        (:err _)
                          raise $ str "|recollect cannot decode change operation: " x
                    (and (&= kind :assoc) (&= size 3))
                      change-op :assoc (&enum:nth x 1) (&enum:nth x 2)
                    (and (&= kind :set-splice) (&= size 3))
                      match
                        try-decode-map-as (&enum:nth x 1) (Set Dynamic)
                        (:ok removed)
                          match
                            try-decode-map-as (&enum:nth x 2) (Set Dynamic)
                            (:ok added) (change-op :set-splice removed added)
                            (:err _)
                              raise $ str "|recollect cannot decode change operation: " x
                        (:err _)
                          raise $ str "|recollect cannot decode change operation: " x
                    (and (&= kind :map-splice) (&= size 3))
                      match
                        try-decode-map-as (&enum:nth x 1) (Set Dynamic)
                        (:ok removed)
                          match
                            try-decode-map-as (&enum:nth x 2) (Map Dynamic Dynamic)
                            (:ok added) (change-op :map-splice removed added)
                            (:err _)
                              raise $ str "|recollect cannot decode change operation: " x
                        (:err _)
                          raise $ str "|recollect cannot decode change operation: " x
                    (and (&= kind :update) (&= size 3))
                      change-op :update (&enum:nth x 1)
                        decode-change-op $ &enum:nth x 2
                    (and (&= kind :update-in) (&= size 3))
                      match
                        try-decode-map-as (&enum:nth x 1) (List Dynamic)
                        (:ok ks)
                          change-op :update-in ks $ decode-change-op $ &enum:nth x 2
                        (:err _)
                          raise $ str "|recollect cannot decode change operation: " x
                    (and (&= kind :pick) (&= size 3))
                      change-op :pick (&enum:nth x 1)
                        decode-changes $ &enum:nth x 2
                    (and (&= kind :pick-in) (&= size 3))
                      match
                        try-decode-map-as (&enum:nth x 1) (List Dynamic)
                        (:ok ks)
                          change-op :pick-in ks $ decode-changes $ &enum:nth x 2
                        (:err _)
                          raise $ str "|recollect cannot decode change operation: " x
                    true $ raise $ str "|recollect cannot decode change operation: " x
              raise $ str "|recollect cannot decode change operation: " x
          :examples $ []
          :schema $ quote $ Fn Input
            -> $ ChangeOp Dynamic Dynamic
            :generics Input
            :open :decode
        'decode-changes $ %{} 'CodeEntry
          :doc "|在网络/EDN 边界逐项校验并重建 change-op 列表，替代对未知数据的 assert-type。"
          :code $ quote $ defn decode-changes (xs)
            match
              try-decode-map-as xs $ List Dynamic
              (:ok items) (map items decode-change-op)
              (:err msg)
                raise $ str "|recollect expected a list of changes: " msg
          :examples $ []
          :schema $ quote $ Fn Input
            -> $ List $ ChangeOp Dynamic Dynamic
            :generics Input
            :open :decode
        'store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def store
            {} $ :states $ {}
          :examples $ []
          :schema $ quote $ Map Tag (Map Tag Any)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns recollect.schema
    'recollect.test.fixture $ %{} 'FileEntry
      :defs $ {}
        'OptionalProfile $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct OptionalProfile (:name String)
            :score $ Option Number
          :examples $ []
          :schema $ quote StructDef
        'Person $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct Person (:name String) (:age Number)
          :examples $ []
          :schema $ quote StructDef
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns recollect.test.fixture
    'recollect.twig $ %{} 'FileEntry
      :defs $ {}
        'clear-twig-caches! $ %{} 'CodeEntry
          :doc "|Clear all dedicated twig memo entries. Call this on hot reload or when application state is replaced."
          :code $ quote $ defn clear-twig-caches! () (reset-twig-memo!)
          :examples $ [] $ quote (clear-twig-caches!)
          :schema $ quote $ Fn (-> Unit) (:features :state)
        'show-tag-summay $ %{} 'CodeEntry
          :doc "|Legacy misspelled alias returning the retained twig memo entry count."
          :code $ quote $ defn show-tag-summay () (twig-memo-size)
          :examples $ [] $ quote (show-tag-summay)
          :schema $ quote $ Fn (-> Number) (:features :state)
        'show-twig-summary $ %{} 'CodeEntry
          :doc "|Return the number of retained dedicated twig memo entries."
          :code $ quote $ defn show-twig-summary () (twig-memo-size)
          :examples $ []
          :schema $ quote $ Fn (-> Number) (:features :state)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns recollect.twig
          :require $ recollect.memo :refer $ reset-twig-memo! twig-memo-size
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
        'literal? $ %{} 'CodeEntry
          :doc "|Check if value is a literal type (string, number, boolean, nil, tag, or symbol)."
          :code $ quote $ defn literal? (x)
            or (string? x) (number? x) (bool? x) (nil? x) (tag? x) (symbol? x)
          :examples $ []
            quote $ literal? 123
            quote $ literal? $ [] 1 2
          :schema $ quote $ Fn Input (-> Bool) (:generics Input) (:open :reflect)
        'value-kind $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn value-kind (x)
            cond
                nil? x
                , :nil
              (bool? x) :bool
              (number? x) :number
              (string? x) :string
              (tag? x) :tag
              (symbol? x) :symbol
              (list? x) :list
              (map? x) :map
              (set? x) :set
              (struct? x) :struct
              (enum? x) :enum
              (fn? x) :fn
              (ref? x) :ref
              true :unknown
          :examples $ []
          :schema $ quote $ Fn Input (-> Tag) (:generics Input) (:open :reflect)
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
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns recollect.util
    'recollect.wasm-test $ %{} 'FileEntry
      :defs $ {}
        'ApiSampleField $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion ApiSampleField (Map Tag Number) (List Number) (Set Tag)
          :examples $ []
          :schema $ quote UnionDef
        'StoreSampleField $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion StoreSampleField Number (Map Tag Number)
          :examples $ []
          :schema $ quote UnionDef
        'expect-list $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn expect-list (v msg)
            if (list? v) v $ raise msg
          :examples $ []
          :schema $ quote $ Fn Base String
            -> $ List Dynamic
            :generics Base
            :open :reflect
        'expect-map $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn expect-map (v msg)
            if (map? v) v $ raise msg
          :examples $ []
          :schema $ quote $ Fn Base String
            -> $ Map Dynamic Dynamic
            :generics Base
            :open :reflect
        'expect-number $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn expect-number (v msg)
            if (number? v) v $ raise msg
          :examples $ []
          :schema $ quote $ Fn Base String (-> Number) (:generics Base) (:open :decode)
        'expect-set $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn expect-set (v msg)
            if (set? v) v $ raise msg
          :examples $ []
          :schema $ quote $ Fn Base String
            -> $ Set Dynamic
            :generics Base
            :open :reflect
        'main! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn main! () 0
          :examples $ []
          :schema $ quote $ Fn (-> Number) (:features :js-ffi)
        'probe-tag-match $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn probe-tag-match ()
            match (:: :map-splice 1 2)
              (:map-splice a b)
                &+ (expect-number a "|tag probe expected numeric payloads") (expect-number b "|tag probe expected numeric payloads")
              _ 0
          :examples $ []
          :schema $ quote $ Fn (-> Number) (:open :reflect)
        'sample-api-base $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn sample-api-base ()
            {}
              :user $ {} (:score 1) (:level 2)
              :items $ [] 1 2 3
              :flags $ #{} :a :b
              :nested $ {} $ :count 4
          :examples $ []
          :schema $ quote $ Fn
            -> $ Map Tag ApiSampleField
            :features :js-ffi
        'sample-api-target $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn sample-api-target ()
            {}
              :user $ {} (:score 5) (:level 2)
              :items $ [] 1 7 8 9
              :flags $ #{} :b :c
              :nested $ {} (:count 10) (:bonus 3)
          :examples $ []
          :schema $ quote $ Fn
            -> $ Map Tag ApiSampleField
            :features :js-ffi
        'sample-store-a $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn sample-store-a ()
            {}
              :user $ {} (:id 1) (:score 3)
              :date $ {} (:year 2016) (:month 10)
              :lit-0 1
          :examples $ []
          :schema $ quote $ Fn
            -> $ Map Tag StoreSampleField
            :features :js-ffi
        'sample-store-b $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn sample-store-b ()
            {}
              :user $ {} (:id 1) (:score 9)
              :date $ {} (:year 2017) (:month 11)
              :lit-0 2
          :examples $ []
          :schema $ quote $ Fn
            -> $ Map Tag StoreSampleField
            :features :js-ffi
        'test-api-roundtrip-summary $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-api-roundtrip-summary ()
            let
                base $ sample-api-base
                target $ sample-api-target
                changes $ diff-twig base target $ {}
                patched $ expect-map (patch-twig base changes) "|roundtrip probe expected a Map"
                user $ expect-map
                  .unwrap $ get patched :user
                  , "|API roundtrip probe expected original field containers"
                items $ expect-list
                  .unwrap $ get patched :items
                  , "|API roundtrip probe expected original field containers"
                flags $ expect-set
                  .unwrap $ get patched :flags
                  , "|API roundtrip probe expected original field containers"
                nested $ expect-map
                  .unwrap $ get patched :nested
                  , "|API roundtrip probe expected original field containers"
                n0 $ expect-number
                  .unwrap $ get user :score
                  , "|roundtrip probe expected numeric fields"
                n1 $ expect-number
                  .unwrap $ .get items 2
                  , "|roundtrip probe expected numeric fields"
                n2 $ expect-number
                  .unwrap $ get nested :count
                  , "|roundtrip probe expected numeric fields"
                n3 $ expect-number
                  .unwrap $ get nested :bonus
                  , "|roundtrip probe expected numeric fields"
              &+ (.len patched)
                &+ n0 $ &+ (.len items)
                  &+ n1 $ &+
                    if (.includes? flags :c) 10 0
                    &+ n2 n3
          :examples $ []
          :schema $ quote $ Fn (-> Number) (:open :reflect)
        'test-app-twig-roundtrip-summary $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-app-twig-roundtrip-summary ()
            let
                old-twig $ twig-container $ sample-store-a
                new-twig $ twig-container $ sample-store-b
                changes $ diff-twig old-twig new-twig $ {}
                patched $ expect-map (patch-twig old-twig changes) "|roundtrip probe expected a Map"
                card $ expect-map
                  .unwrap $ get patched :card
                  , "|app roundtrip probe expected a card Map"
                user $ expect-map
                  .unwrap $ get card :user
                  , "|app roundtrip probe expected user and date Maps"
                date $ expect-map
                  .unwrap $ get card :date
                  , "|app roundtrip probe expected user and date Maps"
                n0 $ expect-number
                  .unwrap $ get patched :lit-0
                  , "|roundtrip probe expected numeric fields"
                n1 $ expect-number
                  .unwrap $ get user :score
                  , "|roundtrip probe expected numeric fields"
                n2 $ expect-number
                  .unwrap $ get date :year
                  , "|roundtrip probe expected numeric fields"
                n3 $ expect-number
                  .unwrap $ get date :month
                  , "|roundtrip probe expected numeric fields"
              &+ (.len patched)
                &+ (.len card)
                  &+ n0 $ &+ n1 $ &+ n2 n3
          :examples $ []
          :schema $ quote $ Fn (-> Number) (:features :state) (:open :reflect)
        'test-arg-order $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-arg-order (a b)
            if (empty? b) 1 0
          :examples $ []
          :schema $ quote $ Fn Dynamic Dynamic (-> Number) (:features :js-ffi)
        'test-arg-order-call $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-arg-order-call ()
            test-arg-order 1 $ []
          :examples $ []
          :schema $ quote $ Fn (-> Number) (:features :js-ffi)
        'test-diff-identical $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-diff-identical ()
            diff-twig 1 1 $ {}
          :examples $ []
          :schema $ quote $ Fn
            -> $ List $ schema/ChangeOp Dynamic Dynamic
            :features :js-ffi
            :open :reflect
        'test-diff-identical-empty $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-diff-identical-empty ()
            if
              empty? $ diff-twig 1 1 $ {}
              , 1 0
          :examples $ []
          :schema $ quote $ Fn (-> Number) (:features :js-ffi)
        'test-empty-list $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-empty-list ()
            if
              empty? $ []
              , 1 0
          :examples $ []
          :schema $ quote $ Fn (-> Number) (:features :js-ffi)
        'test-empty-map $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-empty-map ()
            if
              empty? $ {}
              , 1 0
          :examples $ []
          :schema $ quote $ Fn (-> Number) (:features :js-ffi)
        'test-empty-recur-guard $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-empty-recur-guard (xs)
            if (empty? xs) 1 $ recur xs
          :examples $ []
          :schema $ quote $ Fn Dynamic (-> Number) (:features :js-ffi)
        'test-empty-recur-guard-call $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-empty-recur-guard-call ()
            test-empty-recur-guard $ []
          :examples $ []
          :schema $ quote $ Fn (-> Number) (:features :js-ffi)
        'test-empty-recur-list $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-empty-recur-list (xs)
            if (empty? xs) 1 $ recur $ .rest xs
          :examples $ []
          :schema $ quote $ Fn (List T) (-> Number) (:generics T)
        'test-empty-recur-list-call $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-empty-recur-list-call ()
            test-empty-recur-list $ []
          :examples $ []
          :schema $ quote $ Fn (-> Number) (:features :js-ffi)
        'test-identical $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-identical ()
            if (identical? 1 1) 1 0
          :examples $ []
          :schema $ quote $ Fn (-> Number) (:features :js-ffi)
        'test-list-arg-kind $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-list-arg-kind (a b)
            if (list? b) 1 0
          :examples $ []
          :schema $ quote $ Fn Dynamic Dynamic (-> Number) (:features :js-ffi) (:open :reflect)
        'test-list-arg-kind-call $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-list-arg-kind-call ()
            test-list-arg-kind 1 $ []
          :examples $ []
          :schema $ quote $ Fn (-> Number) (:features :js-ffi)
        'test-list-empty-proc $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-list-empty-proc (a b)
            if (.empty? b) 1 0
          :examples $ []
          :schema $ quote $ Fn A (List T) (-> Number) (:generics A T)
        'test-list-empty-proc-call $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-list-empty-proc-call ()
            test-list-empty-proc 1 $ []
          :examples $ []
          :schema $ quote $ Fn (-> Number) (:features :js-ffi)
        'test-list-match-empty $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-list-match-empty ()
            match
              destruct-list $ []
              (:none) 1
              (:some c0 cs) 2
          :examples $ []
          :schema $ quote $ Fn (-> Number) (:features :js-ffi)
        'test-list-match-pair $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-list-match-pair ()
            match
              destruct-list $ [] 3 4
              (:none) 0
              (:some c0 cs) c0
          :examples $ []
          :schema $ quote $ Fn (-> Number) (:features :js-ffi)
        'test-loop-empty $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-loop-empty (base changes)
            match (destruct-list changes)
              (:none) base
              (:some c0 cs) (recur base cs)
          :examples $ []
          :schema $ quote $ Fn Number (List Number) (-> Number) (:features :js-ffi)
        'test-loop-empty-call $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-loop-empty-call ()
            test-loop-empty 1 $ []
          :examples $ []
          :schema $ quote $ Fn (-> Number) (:features :js-ffi)
        'test-map-assoc-op $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-map-assoc-op ()
            let
                base $ {} $ :a 1
                patched $ expect-map (patch-map-set base :b 4) "|patch probe expected a Map"
                value0 $ expect-number
                  .unwrap $ get patched :b
                  , "|patch probe expected numeric map values"
              &+ (.len patched) value0
          :examples $ []
          :schema $ quote $ Fn (-> Number) (:open :reflect)
        'test-map-patch $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-map-patch ()
            let
                a $ {} (:a 1) (:b 2)
                b $ {} (:a 1) (:b 3) (:c 4)
                changes $ diff-twig a b $ {}
                patched $ expect-map (patch-twig a changes) "|patch probe expected a Map"
                value0 $ expect-number
                  .unwrap $ get patched :b
                  , "|patch probe expected numeric map values"
                value1 $ expect-number
                  .unwrap $ get patched :c
                  , "|patch probe expected numeric map values"
              &+ (.len patched) (&+ value0 value1)
          :examples $ []
          :schema $ quote $ Fn (-> Number) (:open :reflect)
        'test-map-patch2 $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-map-patch2 ()
            let
                a $ {} (:a 1) (:b 2)
                b $ {} (:a 1) (:b 3) (:c 4)
                changes $ diff-twig a b $ {}
                patched $ expect-map (patch-twig a changes) "|patch probe expected a Map"
              .len patched
          :examples $ []
          :schema $ quote $ Fn (-> Number) (:open :reflect)
        'test-num-order $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-num-order (a b) (if true b 0)
          :examples $ []
          :schema $ quote $ Fn Number Number (-> Number)
        'test-num-order-call $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-num-order-call () (test-num-order 1 2)
          :examples $ []
          :schema $ quote $ Fn (-> Number)
        'test-patch-empty $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-patch-empty ()
            patch-twig 1 $ assert-type ([])
              List $ schema/ChangeOp Dynamic Dynamic
          :examples $ []
          :schema $ quote $ Fn (-> Dynamic) (:features :js-ffi)
        'test-patch-one-assoc $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-patch-one-assoc ()
            let
                base $ {} $ :a 1
                patched $ expect-map
                  patch-one base $ schema/change-op :assoc :b 4
                  , "|patch probe expected a Map"
                value0 $ expect-number
                  .unwrap $ get patched :b
                  , "|patch probe expected numeric map values"
              &+ (.len patched) value0
          :examples $ []
          :schema $ quote $ Fn (-> Number) (:open :reflect)
        'test-scalar-change $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-scalar-change ()
            patch-twig 1 $ diff-twig 1 2 $ {}
          :examples $ []
          :schema $ quote $ Fn (-> Dynamic) (:features :js-ffi)
        'test-scalar-stable $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-scalar-stable ()
            patch-twig 1 $ diff-twig 1 1 $ {}
          :examples $ []
          :schema $ quote $ Fn (-> Dynamic) (:features :js-ffi)
        'test-set-patch $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-set-patch ()
            let
                a $ {} $ :a (#{} 1 2 3)
                b $ {} $ :a (#{} 2 3 4)
                changes $ diff-twig a b $ {}
                patched $ expect-map (patch-twig a changes) "|collection probe expected a Map"
                s $ expect-set
                  .unwrap $ get patched :a
                  , "|collection probe expected the original member container"
              &+ (.len s)
                if (.includes? s 4) 10 0
          :examples $ []
          :schema $ quote $ Fn (-> Number) (:open :reflect)
        'test-tuple-patch $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-tuple-patch ()
            let
                a $ :: :a 1 2
                b $ :: :a 1 3
                changes $ diff-twig a b $ {}
                patched $ patch-twig a changes
              if (enum? patched)
                expect-number (&enum:nth patched 2) "|tuple probe expected a numeric payload"
                raise "|tuple probe expected an Enum"
          :examples $ []
          :schema $ quote $ Fn (-> Number) (:open :decode)
        'test-vector-append-op $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-vector-append-op ()
            let
                base $ [] 1 2
                patched $ patch-vector-append base $ [] 3 4
              &+ (.len patched)
                &+
                  .unwrap $ .get patched 2
                  .unwrap $ .get patched 3
          :examples $ []
          :schema $ quote $ Fn (-> Number) (:features :js-ffi)
        'test-vector-drop-op $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-vector-drop-op ()
            let
                base $ [] 1 2 3 4
                patched $ patch-vector-drop base 2
              &+ (.len patched)
                .unwrap $ .get patched 1
          :examples $ []
          :schema $ quote $ Fn (-> Number) (:features :js-ffi)
        'test-vector-patch $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-vector-patch ()
            let
                a $ {} $ :a ([] 1 2 3 4)
                b $ {} $ :a ([] 1 6 7 8)
                changes $ diff-twig a b $ {}
                patched $ expect-map (patch-twig a changes) "|collection probe expected a Map"
                xs $ expect-list
                  .unwrap $ get patched :a
                  , "|collection probe expected the original member container"
                n0 $ expect-number
                  .unwrap $ .get xs 1
                  , "|vector probe expected numeric members"
                n1 $ expect-number
                  .unwrap $ .get xs 2
                  , "|vector probe expected numeric members"
                n2 $ expect-number
                  .unwrap $ .get xs 3
                  , "|vector probe expected numeric members"
              &+ (.len xs)
                &+ n0 $ &+ n1 n2
          :examples $ []
          :schema $ quote $ Fn (-> Number) (:open :reflect)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns recollect.wasm-test
          :require
            recollect.diff :refer $ diff-twig diff-map wrap-pick diff-map-step diff-twig-iterate
            recollect.patch :refer $ patch-twig patch-one patch-map patch-map-set patch-vector-append patch-vector-drop
            recollect.app.twig.container :refer $ twig-container
            recollect.util :refer $ literal?
            recollect.schema :as schema
