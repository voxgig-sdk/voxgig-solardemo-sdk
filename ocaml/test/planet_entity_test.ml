(* Generated planet entity test. *)

open Voxgig_struct
open Sdk_types
open Sdk_helpers
open Testutil

let () =
  test "planet.entity_instance" (fun () ->
      let client = Sdk_client.test () in
      let ent = Sdk_client.planet client Noval in
      check_str "name" ent.e_name "planet")

let () =
  test "planet.seeded_ops" (fun () ->
      let record = jo [("id", Str "planet01")] in
      let seed = jo [("planet",
                      jo [("planet01", record)])] in
      let client = Sdk_client.test_with (jo [("entity", seed)]) Noval in
      let ent = Sdk_client.planet client Noval in
      ignore ent;
      (* The op resolves to one ENTITY per record; the record is reached
         with e_data_get. *)
      let listed = ent.e_list (empty_map ()) Noval in
      check_int "list size" (List.length listed) 1;
      List.iter (fun en -> check "list entry data is a map" (ismap (en.e_data_get ()))) listed;
      let loaded = ent.e_load (jo [("id", Str "planet01")]) Noval in
      let loaded_data = loaded.e_data_get () in
      check "load data is a map" (ismap loaded_data);
      check_vstr "load id" (getp loaded_data "id") "planet01";
      ())

let () =
  test "planet.stream" (fun () ->
      let mk_seed () =
        jo [("planet",
             jo [("S1", jo [("id", Str "S1"); ("name", Str "a")]);
                 ("S2", jo [("id", Str "S2"); ("name", Str "b")]);
                 ("S3", jo [("id", Str "S3"); ("name", Str "c")])])] in
      let has_streaming =
        not (is_nullish (getp (getp (Sdk_config.make_config ()) "feature") "streaming")) in

      (* Fallback (no streaming feature): materialised items. *)
      let client = Sdk_client.test_with (jo [("entity", mk_seed ())]) Noval in
      let ent = Sdk_client.planet client Noval in
      let items = List.of_seq (ent.e_stream "list" (empty_map ()) Noval) in
      check_int "stream fallback count" (List.length items) 3;
      check "stream yields record maps" (ismap (List.hd items));

      (* signal cancels iteration between yields. *)
      let client2 = Sdk_client.test_with (jo [("entity", mk_seed ())]) Noval in
      let ent2 = Sdk_client.planet client2 Noval in
      let n = ref 0 in
      let sig_ = vfunc0 (fun () -> incr n; Bool (!n >= 2)) in
      let items2 = List.of_seq (ent2.e_stream "list" (empty_map ()) (jo [("signal", sig_)])) in
      check_int "stream signal stops after first" (List.length items2) 1;

      if has_streaming then begin
        (* Streaming feature active: yields from the streaming iterator. *)
        let sfeat = jo [("feature", jo [("streaming", jo [("active", Bool true)])])] in
        let sclient = Sdk_client.test_with (jo [("entity", mk_seed ())]) (at_path sfeat) in
        let sent = Sdk_client.planet sclient Noval in
        check_int "stream (streaming active) count"
          (List.length (List.of_seq (sent.e_stream "list" (empty_map ()) Noval))) 3;

        (* chunk.size groups items into batches: 3 items / 2 -> 2 batches. *)
        let cfeat = jo [("feature", jo [("streaming",
                          jo [("active", Bool true); ("chunk", jo [("size", Num 2.)])])])] in
        let cclient = Sdk_client.test_with (jo [("entity", mk_seed ())]) (at_path cfeat) in
        let cent = Sdk_client.planet cclient Noval in
        check_int "stream chunk.size batch count"
          (List.length (List.of_seq (cent.e_stream "list" (empty_map ()) Noval))) 2
      end)

let () =
  test "planet.stream_error" (fun () ->
      let offline = jo [("net", jo [("offline", Bool true)])] in
      let ent = Sdk_client.planet (Sdk_client.test_with offline Noval) Noval in
      let err = (try ignore (List.of_seq (ent.e_stream "list" (empty_map ()) Noval)); None
                 with e -> Some e) in
      check "the transport failure raises from the stream"
        (match err with
         | Some (Sdk_error_exc er) -> Sdk_runtime.substr_contains er.err_msg "offline"
         | _ -> false);
      let quiet = jo [("ctrl", jo [("throw", Bool false)])] in
      let ent2 = Sdk_client.planet (Sdk_client.test_with offline Noval) Noval in
      check_int "throw false ends the stream quietly"
        (List.length (List.of_seq (ent2.e_stream "list" (empty_map ()) quiet))) 0;
      if Harness.has_feature "rbac" then begin
        let denied = Sdk_client.test_with Noval
            (at_path (jo [("feature", jo [("rbac", jo [("active", Bool true); ("deny", Bool true)])])])) in
        let dent = Sdk_client.planet denied Noval in
        let derr = (try ignore (List.of_seq (dent.e_stream "list" (empty_map ()) Noval)); None
                    with e -> Some e) in
        check_str "the rbac denial raises from the stream"
          (match derr with Some (Sdk_error_exc er) -> er.err_code | _ -> "<no SDK error>") "rbac_denied"
      end)

let () =
  test "planet.stream_ctrl" (fun () ->
      let explain = empty_map () in
      let ctrl = jo [("explain", explain)] in
      let ent = Sdk_client.planet (Sdk_client.test ()) Noval in
      ignore (List.of_seq (ent.e_stream "list" (empty_map ()) (jo [("ctrl", ctrl)])));
      check "the stream left the caller's ctrl its own" (keysof ctrl = ["explain"]);
      check "the caller's explain record is its own" (getp ctrl "explain" == explain);
      check "the caller's explain record is filled" (List.length (keysof explain) > 0))

let () =
  test "planet.unexpected" (fun () ->
      let seen = ref 0 in
      let hook : feature =
        { f_name = "failhook"; f_version = "0.0.1"; f_active = true; f_options = Noval;
          f_init = (fun _ _ -> ());
          f_hook = (fun name _ ->
              match name with
              | "PreSpec" -> failwith "planet hook failed"
              | "PreUnexpected" -> incr seen
              | _ -> ()) } in
      let client = Sdk_client.test () in
      client.cl_features <- client.cl_features @ [hook];
      let ent = Sdk_client.planet client Noval in
      let err = (try ignore (ent.e_list (empty_map ()) Noval); None with e -> Some e) in
      check "the hook's failure is raised"
        (match err with Some (Failure m) -> Sdk_runtime.substr_contains m "hook failed" | _ -> false);
      check "PreUnexpected fired" (!seen > 0);
      let fired = !seen in
      check_int "throw false resolves to nothing"
        (List.length (ent.e_list (empty_map ()) (jo [("throw", Bool false)]))) 0;
      check "PreUnexpected fired under throw false" (!seen > fired))

let () =
  test "planet.validate" (fun () ->
      if Harness.has_feature "validate" then begin
        let client = Sdk_client.test_with Noval
            (at_path (jo [("feature", jo [("validate", jo [("active", Bool true)])])])) in
        let ent = Sdk_client.planet client Noval in
        let err = (try ignore (ent.e_list (jo [("diameter", Str "x")]) Noval); None with e -> Some e) in
        check_str "validate refuses an invalid request"
          (match err with Some (Sdk_error_exc er) -> er.err_code | _ -> "<no SDK error>") "validate_failed"
      end)
