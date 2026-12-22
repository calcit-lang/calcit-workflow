
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |app
  :entries $ {}
    :default $ {} (:init-fn 'app.main/main!) (:mode :native) (:reload-fn 'app.main/reload!) (:target :native)
      :modules $ [] |calcit.std/
    :test $ {} (:init-fn 'app.test/main!) (:mode :native) (:reload-fn 'app.test/reload!) (:target :native)
      :modules $ []
  :files $ {}
    'app.main $ %{} 'FileEntry
      :defs $ {}
        'calling-func $ %{} 'CodeEntry
          :code $ quote $ defn calling-func () (println "|todo bcc") &unit
          :schema $ quote $ Fn (-> Unit) (:features :io)
        'main! $ %{} 'CodeEntry
          :code $ quote $ defn main! () (run-tests)
            set-interval! 2000 $ fn () $ calling-func
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io)
        'on-error $ %{} 'CodeEntry
          :code $ quote $ defn on-error (message) (; draw-error-message message) &unit
          :schema $ quote $ Fn String (-> Unit)
        'reload! $ %{} 'CodeEntry
          :code $ quote $ defn reload! () (echo |Reloaded.) &unit
          :schema $ quote $ Fn (-> Unit) (:features :io)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.main $ :require
          app.test :refer $ run-tests
          calcit.std.time :refer $ set-interval!
    'app.test $ %{} 'FileEntry
      :defs $ {}
        'main! $ %{} 'CodeEntry
          :code $ quote $ defn main! () (run-tests)
          :schema $ quote $ Fn (-> Unit)
        'reload! $ %{} 'CodeEntry
          :code $ quote $ defn reload! () (println "|TODO reload") &unit
          :schema $ quote $ Fn (-> Unit) (:features :io)
        'run-tests $ %{} 'CodeEntry
          :code $ quote $ defn run-tests () (test-add)
          :schema $ quote $ Fn (-> Unit)
        'test-add $ %{} 'CodeEntry
          :code $ quote $ defn test-add ()
            is= 2 $ + 1 1
          :schema $ quote $ Fn (-> Unit)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.test $ :require
          calcit.test :refer $ is=
