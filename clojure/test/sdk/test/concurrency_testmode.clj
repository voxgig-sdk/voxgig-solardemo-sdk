;; VoxgigSolardemo SDK concurrency test in test mode.
(ns sdk.test.concurrency-testmode
  (:require [sdk.api :as api]
            [sdk.entity.moon :as e-moon]
            [sdk.testutil :as t]
            [voxgig.struct :as vs]))

;; Eight threads load one seeded record from one test-mode client: the mock
;; reads and writes the records every request of the client shares. A lost
;; race shows only once the loads overlap warm, hence their number.
(defn test-mode-requests []
  (let [client (api/test-sdk (vs/jm "entity" (vs/jm "moon" (vs/jm "route101" (vs/jm "id" "route101" "planet_id" "route102"))))
                             nil)
        start (java.util.concurrent.CyclicBarrier. 8)
        loads (mapv (fn [_]
                      (future
                        (.await start)
                        (dotimes [_ 500]
                          (e-moon/load (api/moon client nil) (vs/jm "id" "route101" "planet_id" "route102") nil))))
                    (range 8))
        raised (keep (fn [f] (try @f nil (catch Throwable e e))) loads)]
    (t/is-true (empty? raised) (str "a load raised: " (pr-str (vec raised))))))
