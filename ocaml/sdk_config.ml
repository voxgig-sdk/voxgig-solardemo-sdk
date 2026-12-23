(* Generated API configuration (mirrors go core/config.go).
 *
 * make_config () — the embedded API model as a voxgig struct value.
 * shared_config () — the one every client of the process reads.
 * make_feature name — the N-feature-safe factory the client uses. *)

open Voxgig_struct
open Sdk_types
open Sdk_helpers
open Sdk_features

let make_config () : value =
  (jo [
    ("main", (jo [
      ("name", (Str "VoxgigSolardemo"));
      ("slug", (Str "voxgig-solardemo"));
      ("version", (Str "0.1.0"));
      ("target", (Str "ocaml")) ]));
    ("feature", (jo [
      ("debug", (jo [
        ("options", (jo [
          ("active", (Bool false));
          ("max", (Num (100.)));
          ("redact", (ja [
            (Str "authorization");
            (Str "cookie");
            (Str "set-cookie");
            (Str "api-key");
            (Str "apikey");
            (Str "x-api-key");
            (Str "idempotency-key") ]));
          ("trace", (Bool false)) ]));
        ("optspec", (jo [
          ("now", (Str "`$FUNCTION`"));
          ("onEntry", (Str "`$FUNCTION`")) ]));
        ("strict", (Bool true));
        ("transport", (Str "none")) ]));
      ("idempotency", (jo [
        ("options", (jo [
          ("active", (Bool false));
          ("header", (Str "Idempotency-Key"));
          ("methods", (ja [
            (Str "POST");
            (Str "PUT");
            (Str "PATCH");
            (Str "DELETE") ]));
          ("ops", (ja [
            (Str "create");
            (Str "update");
            (Str "remove") ])) ]));
        ("optspec", (jo [
          ("keygen", (Str "`$FUNCTION`")) ]));
        ("strict", (Bool true));
        ("transport", (Str "none")) ]));
      ("metrics", (jo [
        ("options", (jo [
          ("active", (Bool false)) ]));
        ("optspec", (jo [
          ("now", (Str "`$FUNCTION`"));
          ("sink", (Str "`$FUNCTION`")) ]));
        ("strict", (Bool true));
        ("transport", (Str "none")) ]));
      ("paging", (jo [
        ("options", (jo [
          ("active", (Bool false));
          ("next", (Str "auto"));
          ("ops", (ja [
            (Str "list") ]));
          ("variable", (jo [
            ("after", (Str "after"));
            ("first", (Str "first")) ]));
          ("param", (jo [
            ("cursor", (Str "cursor"));
            ("limit", (Str "limit"));
            ("page", (Str "page")) ]));
          ("start", (Num (1.))) ]));
        ("optspec", (jo [
          ("limit", (Str "`$NUMBER`"));
          ("ops", (Str "`$LIST`")) ]));
        ("strict", (Bool true));
        ("transport", (Str "none")) ]));
      ("ratelimit", (jo [
        ("options", (jo [
          ("active", (Bool false));
          ("rate", (Num (5.))) ]));
        ("optspec", (jo [
          ("burst", (Str "`$NUMBER`"));
          ("now", (Str "`$FUNCTION`"));
          ("sleep", (Str "`$FUNCTION`")) ]));
        ("strict", (Bool true));
        ("transport", (Str "wrap")) ]));
      ("retry", (jo [
        ("options", (jo [
          ("active", (Bool false));
          ("factor", (Num (2.)));
          ("statuses", (ja [
            (Num (408.));
            (Num (425.));
            (Num (429.));
            (Num (500.));
            (Num (502.));
            (Num (503.));
            (Num (504.)) ]));
          ("delay", (jo [
            ("max", (Num (2000.)));
            ("min", (Num (50.))) ]));
          ("count", (Num (2.))) ]));
        ("optspec", (jo [
          ("jitter", (Str "`$BOOLEAN`"));
          ("sleep", (Str "`$FUNCTION`")) ]));
        ("strict", (Bool true));
        ("transport", (Str "wrap")) ]));
      ("secrets", (jo [
        ("options", (jo [
          ("active", (Bool false));
          ("cache", (Bool true));
          ("exchange", (jo [
            ("active", (Bool false));
            ("grant", (Str "refresh_token"));
            ("method", (Str "POST"));
            ("path", (Str "auth/token"));
            ("redirect", (Str "refuse"));
            ("request", (Str "refresh_token"));
            ("response", (Str "access_token"));
            ("retries", (Num (1.)));
            ("statuses", (ja [
              (Num (401.)) ]));
            ("url", (Str "")) ]));
          ("name", (Str ""));
          ("providers", (empty_list ())) ]));
        ("optspec", (jo [
          ("exchange", (jo [
            ("url", (ja [
              (Str "`$NOF`");
              (jo [
                ("min", (Num (1.))) ]);
              (ja [
                (Str "`$EXACT`");
                (Str "") ]);
              (ja [
                (Str "`$LIKE`");
                (Str "^[Hh][Tt][Tt][Pp][Ss]?://[^/?#]") ]);
              (Str "`$NIL`") ])) ])) ]));
        ("strict", (Bool true));
        ("transport", (Str "wrap")) ]));
      ("test", (jo [
        ("options", (jo [
          ("active", (Bool false)) ]));
        ("optspec", (jo [
          ("binary", (Str "`$MAP`"));
          ("entity", (Str "`$MAP`"));
          ("net", (jo [
            ("body", (Str "`$MAP`"));
            ("errorTimes", (Str "`$NUMBER`"));
            ("failStatus", (Str "`$NUMBER`"));
            ("failTimes", (Str "`$NUMBER`"));
            ("latency", (jo [
              ("max", (Str "`$NUMBER`"));
              ("min", (Str "`$NUMBER`")) ]));
            ("offline", (Str "`$BOOLEAN`"));
            ("sleep", (Str "`$FUNCTION`")) ])) ]));
        ("strict", (Bool true));
        ("transport", (Str "base")) ]));
      ("timeout", (jo [
        ("options", (jo [
          ("active", (Bool false));
          ("ms", (Num (30000.))) ]));
        ("optspec", (jo [
          ("clearTimer", (Str "`$FUNCTION`"));
          ("now", (Str "`$FUNCTION`"));
          ("setTimer", (Str "`$FUNCTION`")) ]));
        ("strict", (Bool true));
        ("transport", (Str "wrap")) ])) ]));
    ("options", (jo [
      ("base", (Str "http://localhost:8901"));
      ("headers", (jo [
        ("content-type", (Str "application/json")) ])) ]));
    ("entity", (jo [
      ("moon", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "diameter"));
            ("title", (Str "Diameter"));
            ("type", (Str "`$NUMBER`"));
            ("req", (Bool true));
            ("format", (Str "float")) ]);
          (jo [
            ("name", (Str "id"));
            ("title", (Str "Id"));
            ("type", (Str "`$STRING`"));
            ("req", (Bool true)) ]);
          (jo [
            ("name", (Str "kind"));
            ("title", (Str "Kind"));
            ("type", (Str "`$STRING`"));
            ("req", (Bool true)) ]);
          (jo [
            ("name", (Str "name"));
            ("title", (Str "Name"));
            ("type", (Str "`$STRING`"));
            ("req", (Bool true)) ]);
          (jo [
            ("name", (Str "planet_id"));
            ("title", (Str "Planet Id"));
            ("type", (Str "`$STRING`"));
            ("req", (Bool true)) ]) ]));
        ("id", (jo [
          ("field", (Str "id"));
          ("name", (Str "id")) ]));
        ("name", (Str "moon"));
        ("op", (jo [
          ("create", (jo [
            ("input", (Str "data"));
            ("name", (Str "create"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "POST"));
                ("orig", (Str "/api/planet/{planet_id}/moon"));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "planet")) ]);
                  (jo [
                    ("var", (Str "planet_id")) ]);
                  (jo [
                    ("lit", (Str "moon")) ]) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "planet");
                  (Str "{planet_id}");
                  (Str "moon") ]));
                ("rename", (empty_map ()));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "planet_id"));
                      ("orig", (Str "planet_id"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true)) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "planet_id") ])) ]));
                ("credential", (Str "none"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ]));
          ("list", (jo [
            ("input", (Str "data"));
            ("name", (Str "list"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "GET"));
                ("orig", (Str "/api/planet/{planet_id}/moon"));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "planet")) ]);
                  (jo [
                    ("var", (Str "planet_id")) ]);
                  (jo [
                    ("lit", (Str "moon")) ]) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "planet");
                  (Str "{planet_id}");
                  (Str "moon") ]));
                ("rename", (empty_map ()));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "planet_id"));
                      ("orig", (Str "planet_id"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true)) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "planet_id") ])) ]));
                ("credential", (Str "none"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ]));
          ("load", (jo [
            ("input", (Str "data"));
            ("name", (Str "load"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "GET"));
                ("orig", (Str "/api/planet/{planet_id}/moon/{moon_id}"));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "planet")) ]);
                  (jo [
                    ("var", (Str "planet_id")) ]);
                  (jo [
                    ("lit", (Str "moon")) ]);
                  (jo [
                    ("var", (Str "id")) ]) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "planet");
                  (Str "{planet_id}");
                  (Str "moon");
                  (Str "{id}") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("moon_id", (Str "id")) ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "id"));
                      ("orig", (Str "moon_id"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true)) ]);
                    (jo [
                      ("name", (Str "planet_id"));
                      ("orig", (Str "planet_id"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true)) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "id");
                    (Str "planet_id") ])) ]));
                ("credential", (Str "none"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ]));
          ("remove", (jo [
            ("input", (Str "data"));
            ("name", (Str "remove"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "DELETE"));
                ("orig", (Str "/api/planet/{planet_id}/moon/{moon_id}"));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "planet")) ]);
                  (jo [
                    ("var", (Str "planet_id")) ]);
                  (jo [
                    ("lit", (Str "moon")) ]);
                  (jo [
                    ("var", (Str "id")) ]) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "planet");
                  (Str "{planet_id}");
                  (Str "moon");
                  (Str "{id}") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("moon_id", (Str "id")) ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "id"));
                      ("orig", (Str "moon_id"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true)) ]);
                    (jo [
                      ("name", (Str "planet_id"));
                      ("orig", (Str "planet_id"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true)) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "id");
                    (Str "planet_id") ])) ]));
                ("credential", (Str "none")) ]) ])) ]));
          ("update", (jo [
            ("input", (Str "data"));
            ("name", (Str "update"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "PUT"));
                ("orig", (Str "/api/planet/{planet_id}/moon/{moon_id}"));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "planet")) ]);
                  (jo [
                    ("var", (Str "planet_id")) ]);
                  (jo [
                    ("lit", (Str "moon")) ]);
                  (jo [
                    ("var", (Str "id")) ]) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "planet");
                  (Str "{planet_id}");
                  (Str "moon");
                  (Str "{id}") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("moon_id", (Str "id")) ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "id"));
                      ("orig", (Str "moon_id"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true)) ]);
                    (jo [
                      ("name", (Str "planet_id"));
                      ("orig", (Str "planet_id"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true)) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "id");
                    (Str "planet_id") ])) ]));
                ("credential", (Str "none"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (jo [
                ("entity", (Str "$.main.kit.entity.planet"));
                ("kind", (Str "param")) ]) ]) ])) ])) ]));
      ("planet", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "diameter"));
            ("title", (Str "Diameter"));
            ("type", (Str "`$NUMBER`"));
            ("req", (Bool true));
            ("format", (Str "float")) ]);
          (jo [
            ("name", (Str "forbidReason"));
            ("title", (Str "Forbid Reason"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "Why the planet is forbidden, carried from the forbid action's `why`."));
            ("readOnly", (Bool true)) ]);
          (jo [
            ("name", (Str "forbidState"));
            ("title", (Str "Forbid State"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "Set by the forbid action, and absent until it first runs."));
            ("readOnly", (Bool true)) ]);
          (jo [
            ("name", (Str "id"));
            ("title", (Str "Id"));
            ("type", (Str "`$STRING`"));
            ("req", (Bool true)) ]);
          (jo [
            ("name", (Str "kind"));
            ("title", (Str "Kind"));
            ("type", (Str "`$STRING`"));
            ("req", (Bool true)) ]);
          (jo [
            ("name", (Str "name"));
            ("title", (Str "Name"));
            ("type", (Str "`$STRING`"));
            ("req", (Bool true)) ]);
          (jo [
            ("name", (Str "terraformState"));
            ("title", (Str "Terraform State"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "Set by the terraform action, and absent until it first runs."));
            ("readOnly", (Bool true)) ]) ]));
        ("id", (jo [
          ("field", (Str "id"));
          ("name", (Str "id")) ]));
        ("name", (Str "planet"));
        ("op", (jo [
          ("create", (jo [
            ("input", (Str "data"));
            ("name", (Str "create"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "POST"));
                ("orig", (Str "/api/planet/{planet_id}/forbid"));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "planet")) ]);
                  (jo [
                    ("var", (Str "id")) ]);
                  (jo [
                    ("lit", (Str "forbid")) ]) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "planet");
                  (Str "{id}");
                  (Str "forbid") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("planet_id", (Str "id")) ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "id"));
                      ("orig", (Str "planet_id"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true)) ]) ]));
                  ("path", (ja [
                    (jo [
                      ("name", (Str "id")) ]) ])) ]));
                ("select", (jo [
                  ("$action", (Str "forbid"));
                  ("exist", (ja [
                    (Str "id") ])) ]));
                ("credential", (Str "none"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]);
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "POST"));
                ("orig", (Str "/api/planet/{planet_id}/terraform"));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "planet")) ]);
                  (jo [
                    ("var", (Str "id")) ]);
                  (jo [
                    ("lit", (Str "terraform")) ]) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "planet");
                  (Str "{id}");
                  (Str "terraform") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("planet_id", (Str "id")) ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "id"));
                      ("orig", (Str "planet_id"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true)) ]) ]));
                  ("path", (ja [
                    (jo [
                      ("name", (Str "id")) ]) ])) ]));
                ("select", (jo [
                  ("$action", (Str "terraform"));
                  ("exist", (ja [
                    (Str "id") ])) ]));
                ("credential", (Str "none"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]);
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "POST"));
                ("orig", (Str "/api/planet"));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "planet")) ]) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "planet") ]));
                ("rename", (empty_map ()));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (empty_map ()));
                ("select", (empty_map ()));
                ("credential", (Str "none"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ]));
          ("list", (jo [
            ("input", (Str "data"));
            ("name", (Str "list"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "GET"));
                ("orig", (Str "/api/planet"));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "planet")) ]) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "planet") ]));
                ("rename", (empty_map ()));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (empty_map ()));
                ("select", (empty_map ()));
                ("credential", (Str "none"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ]));
          ("load", (jo [
            ("input", (Str "data"));
            ("name", (Str "load"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "GET"));
                ("orig", (Str "/api/planet/{planet_id}"));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "planet")) ]);
                  (jo [
                    ("var", (Str "id")) ]) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "planet");
                  (Str "{id}") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("planet_id", (Str "id")) ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "id"));
                      ("orig", (Str "planet_id"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true)) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "id") ])) ]));
                ("credential", (Str "none"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ]));
          ("remove", (jo [
            ("input", (Str "data"));
            ("name", (Str "remove"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "DELETE"));
                ("orig", (Str "/api/planet/{planet_id}"));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "planet")) ]);
                  (jo [
                    ("var", (Str "id")) ]) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "planet");
                  (Str "{id}") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("planet_id", (Str "id")) ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "id"));
                      ("orig", (Str "planet_id"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true)) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "id") ])) ]));
                ("credential", (Str "none")) ]) ])) ]));
          ("update", (jo [
            ("input", (Str "data"));
            ("name", (Str "update"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "PUT"));
                ("orig", (Str "/api/planet/{planet_id}"));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "planet")) ]);
                  (jo [
                    ("var", (Str "id")) ]) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "planet");
                  (Str "{id}") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("planet_id", (Str "id")) ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "id"));
                      ("orig", (Str "planet_id"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true)) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "id") ])) ]));
                ("credential", (Str "none"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (empty_list ())) ])) ])) ]));
    ("servers", (ja [
      (jo [
        ("name", (Str "0"));
        ("url", (Str "http://localhost:8901")) ]) ])) ])

let shared_config_slot : value option Atomic.t = Atomic.make None

(* The config every client of this process shares, built on first use. The
 * SDK only reads it, so treat it as read-only; make_config () gives a private
 * copy. Threads racing to build it all get the one stored first. *)
let shared_config () : value =
  match Atomic.get shared_config_slot with
  | Some config -> config
  | None ->
    let config = make_config () in
    if Atomic.compare_and_set shared_config_slot None (Some config) then config
    else match Atomic.get shared_config_slot with Some stored -> stored | None -> config

(* The plugin definitions the model selected for the secrets feature's
 * provider chain: none - the chain can name the four built-in kinds (env, memory, dotenv, file) and a custom provider, and nothing else.
 * Built, not held: every call is a fresh list, so two chains never share
 * a definition. *)
let feature_plugins (name : string) : Defs.definition list =
  match name with
  | "secrets" -> []
  | _ -> []

let make_feature (name : string) : feature =
  match name with
  | "debug" -> debug_feature ()
  | "idempotency" -> idempotency_feature ()
  | "metrics" -> metrics_feature ()
  | "paging" -> paging_feature ()
  | "ratelimit" -> ratelimit_feature ()
  | "retry" -> retry_feature ()
  | "test" -> test_feature ()
  | "timeout" -> timeout_feature ()
  | "secrets" -> Secrets_feature.make ~plugins:(feature_plugins "secrets") ()
  | _ -> base_feature ()
