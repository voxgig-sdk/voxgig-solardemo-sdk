// Generated basic-flow test for the moon entity (model-driven;
// mirrors the go TestEntity generator).

#![allow(unused_variables, unused_mut, unused_imports)]

use std::rc::Rc;

use crate::common::*;

use voxgig_solardemo_sdk::core::helpers::{getp, getpath, ja, jo, now_ms, setp, to_map};
use voxgig_solardemo_sdk::utility::voxgigstruct as vs;
use voxgig_solardemo_sdk::{test_sdk, Entity, OpWith, VoxgigSolardemoEntityBase, VoxgigSolardemoSDK, Value};

// main.kit.test.live.strict is true (the default is true): a live
// request that fails, or a live test missing an input it needs,
// fails the test.
// An account with no record for a test to read skips it either way.
#[allow(dead_code)]
const LIVE_STRICT: bool = true;

#[test]
fn moon_entity_instance() {
    let testsdk = test_sdk(Value::Noval, Value::Noval);
    let ent = testsdk.moon(Value::Noval);
    assert_eq!(ent.get_name(), "moon");
}

#[test]
fn moon_entity_freed() {
    let seed = jo(vec![(
        "entity",
        jo(vec![(
            "moon",
            jo(vec![
                ("f1", jo(vec![("id", Value::str("f1"))])),
                ("f2", jo(vec![("id", Value::str("f2"))])),
            ]),
        )]),
    )]);
    let sdkopts = if getp(&getp(&voxgig_solardemo_sdk::make_config(), "feature"), "streaming").is_noval() {
        Value::Noval
    } else {
        jo(vec![("feature", jo(vec![("streaming", jo(vec![("active", Value::Bool(true))]))]))])
    };
    let client = test_sdk(seed, at_path(&sdkopts));

    let made = {
        let ent = client.moon(Value::Noval);
        Rc::downgrade(&ent)
    };
    assert!(made.upgrade().is_none(), "an entity the caller let go outlived its scope");

    let (ran, items) = {
        let ent = client.moon(Value::Noval);
        let out = ent.list(jo(vec![("planet_id", Value::str("route101"))]), Value::Noval).unwrap_or_default();
        (Rc::downgrade(&ent), out.iter().map(Rc::downgrade).collect::<Vec<_>>())
    };
    assert!(ran.upgrade().is_none(), "an entity that ran list outlived its scope");
    assert!(items.iter().all(|e| e.upgrade().is_none()), "an entity list made outlived its scope");

    let ent = client.moon(Value::Noval);
    let kept = Rc::downgrade(&client);
    drop(client);
    assert!(kept.upgrade().is_some(), "an entity let its client go");
    if let Err(err) = ent.list(jo(vec![("planet_id", Value::str("route101"))]), Value::Noval) {
        assert!(!["client_freed", "fetch_no_client"].contains(&err.code.as_str()), "{}", err.msg);
    }
    drop(ent);
    assert!(kept.upgrade().is_none(), "a client outlived its last entity");
}

#[test]
fn moon_entity_validate() {
    if getp(&getp(&voxgig_solardemo_sdk::make_config(), "feature"), "validate").is_noval() {
        return;
    }
    let called = Rc::new(std::cell::Cell::new(0));
    let seen = called.clone();
    let sink = voxgig_solardemo_sdk::core::helpers::vfn(move |_: &Value| -> Value {
        seen.set(seen.get() + 1);
        panic!("sink failure")
    });
    let client = test_sdk(Value::Noval, at_path(&jo(vec![(
        "feature",
        jo(vec![("validate", jo(vec![("active", Value::Bool(true)), ("sink", sink)]))]),
    )])));
    let err = client
        .moon(Value::Noval)
        .list(jo(vec![("planet_id", Value::Num(1.0))]), Value::Noval)
        .err()
        .expect("an invalid request should fail");
    assert_eq!(err.code, "validate_failed");
    assert_eq!(called.get(), 1, "the sink was not called once");
}

#[test]
fn moon_entity_create_route() {
    let client = test_sdk(Value::Noval, Value::Noval);
    let dflt = test_sdk(Value::Noval, at_path(&jo(vec![("params", jo(vec![("planet_id", Value::str("route101"))]))])));
    for (ent, data) in [(client.moon(jo(vec![("planet_id", Value::str("route101"))])), jo(vec![])), (client.moon(Value::Noval), jo(vec![("planet_id", Value::str("route101"))])),
        (dflt.moon(Value::Noval), jo(vec![]))] {
        let explain = jo(vec![]);
        let out = ent.create(data, jo(vec![("explain", explain.clone())])).expect("create should reach its route");
        assert!(Rc::ptr_eq(&out, &ent));
        let url = match getp(&getp(&explain, "fetchdef"), "url") {
            Value::Str(s) => s,
            _ => String::new(),
        };
        for val in ["route101"] {
            assert!(url.contains(val), "{} lacks {}", url, val);
        }
    }
}

#[test]
fn moon_entity_direct_route() {
    let dflt = test_sdk(Value::Noval, at_path(&jo(vec![("params", jo(vec![("planet_id", Value::str("route101"))]))])));
    let fetchdef = dflt
        .prepare(jo(vec![("path", Value::str("/api/planet/{planet_id}/moon")), ("method", Value::str("GET"))]))
        .expect("prepare should fill its route");
    let url = match getp(&fetchdef, "url") {
        Value::Str(s) => s,
        _ => String::new(),
    };
    for val in ["route101"] {
        assert!(url.contains(val), "{} lacks {}", url, val);
    }
}

#[test]
fn moon_entity_basic() {
    let setup = moon_basic_setup(Value::Noval);
    // Per-op sdk-test-control.json skip — the basic test exercises a flow
    // with multiple ops; skipping any op skips the whole flow.
    let mode = if setup.live { "live" } else { "unit" };
    for op in ["create", "list", "update", "load", "remove"] {
        let (skip, reason) = is_control_skipped("entityOp", &format!("moon.{}", op), mode);
        if skip {
            let reason = if reason.is_empty() {
                "skipped via sdk-test-control.json".to_string()
            } else {
                reason
            };
            eprintln!("skip: {}", reason);
            return;
        }
    }
    if setup.live && std::env::var("VOXGIG_GETONLY_GUARD").map(|v| v == "TRUE").unwrap_or(false) {
        println!("{}", "LIVE STEP {\"id\":\"moon.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /api/planet/{planet_id}/moon\"}");
        println!("{}", "LIVE STEP {\"id\":\"moon.update.2\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs PUT /api/planet/{planet_id}/moon/{moon_id}\"}");
        println!("{}", "LIVE STEP {\"id\":\"moon.remove.4\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs DELETE /api/planet/{planet_id}/moon/{moon_id}\"}");
        println!("{}", "LIVE STEP {\"id\":\"moon.list.5\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: checks a removal this run does not make\"}");
    if setup.live {
        for live_key in ["planet01"] {
            if setup.synthetic_only || getp(&setup.idmap, live_key).is_noval() {
                live_miss(LIVE_STRICT, &format!("Live entity test blocked: needs {} via VOXGIG_SOLARDEMO_TEST_MOON_ENTID", live_key));
                return;
            }
        }
    }
    let client = setup.client.clone();
    if setup.live {
        let live_id = if setup.synthetic_only { Value::Noval } else { getp(&setup.idmap, "moon01") };
        live_pace();
        if !live_existing(&setup.data, LIVE_STRICT, "moon", "id", live_id, || {
            client
                .moon(Value::Noval)
                .list(jo(vec![("planet_id", getp(&setup.idmap, "planet01"))]), Value::Noval)
                .map(|list| ja(list.iter().map(|e| e.data(None)).collect::<Vec<Value>>()))
        }) {
            return;
        }
    }

    // Bootstrap entity data from existing test data (no create step in flow).
    let moon_ref01_data_raw = vs::items(&to_map(&getpath(&["existing", "moon"], &setup.data)));
    let moon_ref01_data = to_map(&vs::get_elem(
        &vs::get_elem(&moon_ref01_data_raw, &Value::Num(0.0), Value::Noval),
        &Value::Num(1.0),
        Value::Noval,
    ));
    if setup.live {
        live_pace();
    }
    // LIST
    let moon_ref01_ent = client.moon(Value::Noval);
    let moon_ref01_match = Value::empty_map();
    setp(&moon_ref01_match, "planet_id", getp(&setup.idmap, "planet01"));

    let moon_ref01_list = moon_ref01_ent
        .list(moon_ref01_match.clone(), Value::Noval)
        .expect("list failed");
    // list resolves to one ENTITY per record; the flow asserts on the
    // records, so map each through data().
    let moon_ref01_list = ja(moon_ref01_list.iter().map(|e| e.data(None)).collect::<Vec<Value>>());

    if setup.live {
        live_pace();
    }
    // LOAD
    let moon_ref01_match_dt0 = jo(vec![("id", getp(&moon_ref01_data, "id"))]);
    setp(&moon_ref01_match_dt0, "planet_id", match getp(&moon_ref01_data, "planet_id") {
        v @ (Value::Str(_) | Value::Num(_) | Value::Bool(_)) => v,
        _ => match getp(&setup.idmap, "planet_id") {
            v if v.is_nullish() => getp(&setup.idmap, "planet01"),
            v => v,
        },
    });
    let moon_ref01_data_dt0_loaded = moon_ref01_ent
        .load(moon_ref01_match_dt0.clone(), Value::Noval)
        .expect("load failed");
    let moon_ref01_data_dt0_load_result = to_map(&moon_ref01_data_dt0_loaded.data(None));
    assert!(
        matches!(moon_ref01_data_dt0_load_result, Value::Map(_)),
        "expected load result to be a map"
    );
    assert!(live_same_id(&getp(&moon_ref01_data_dt0_load_result, "id"), &getp(&moon_ref01_data, "id")), "expected load result id to match");

        return;
    }

    if setup.live {
        for live_key in ["planet01"] {
            if setup.synthetic_only || getp(&setup.idmap, live_key).is_noval() {
                live_miss(LIVE_STRICT, &format!("Live entity test blocked: needs {} via VOXGIG_SOLARDEMO_TEST_MOON_ENTID", live_key));
                return;
            }
        }
    }
    let client = setup.client.clone();
    if setup.live {
        live_pace();
    }
    // CREATE
    let moon_ref01_ent = client.moon(Value::Noval);
    let moon_ref01_data = to_map(&getp(
        &getpath(&["new", "moon"], &setup.data),
        "moon_ref01",
    ));
    setp(&moon_ref01_data, "planet_id", getp(&setup.idmap, "planet01"));

    let moon_ref01_data_result = moon_ref01_ent
        .create(moon_ref01_data.clone(), Value::Noval)
        .expect("create failed");
    let moon_ref01_data = to_map(&moon_ref01_data_result.data(None));
    assert!(
        matches!(moon_ref01_data, Value::Map(_)),
        "expected create result to be a map"
    );
    assert!(
        !getp(&moon_ref01_data, "id").is_noval(),
        "expected created entity to have an id"
    );

    if setup.live {
        live_pace();
    }
    // LIST
    let moon_ref01_match = Value::empty_map();
    setp(&moon_ref01_match, "planet_id", getp(&setup.idmap, "planet01"));

    let moon_ref01_list = moon_ref01_ent
        .list(moon_ref01_match.clone(), Value::Noval)
        .expect("list failed");
    // list resolves to one ENTITY per record; the flow asserts on the
    // records, so map each through data().
    let moon_ref01_list = ja(moon_ref01_list.iter().map(|e| e.data(None)).collect::<Vec<Value>>());

    let found_item = vs::select(
        &entity_list_to_data(&moon_ref01_list),
        &jo(vec![("id", getp(&moon_ref01_data, "id"))]),
    );
    assert!(
        !vs::is_empty(&found_item),
        "expected to find created entity in list"
    );

    if setup.live {
        live_pace();
    }
    // UPDATE
    let moon_ref01_data_up0_up = Value::empty_map();
    setp(&moon_ref01_data_up0_up, "id", getp(&moon_ref01_data, "id"));
    setp(&moon_ref01_data_up0_up, "planet_id", getp(&setup.idmap, "planet_id"));

    let moon_ref01_markdef_up0_name = "kind";
    let moon_ref01_markdef_up0_value = format!("Mark01-moon_ref01_{}", setup.now);
    setp(
        &moon_ref01_data_up0_up,
        moon_ref01_markdef_up0_name,
        Value::str(moon_ref01_markdef_up0_value.clone()),
    );

    let moon_ref01_resdata_up0_result = moon_ref01_ent
        .update(moon_ref01_data_up0_up.clone(), Value::Noval)
        .expect("update failed");
    let moon_ref01_resdata_up0 = to_map(&moon_ref01_resdata_up0_result.data(None));
    assert!(
        matches!(moon_ref01_resdata_up0, Value::Map(_)),
        "expected update result to be a map"
    );
    assert!(live_same_id(&getp(&moon_ref01_resdata_up0, "id"), &getp(&moon_ref01_data_up0_up, "id")), "expected update result id to match");
    assert_eq!(
        getp(&moon_ref01_resdata_up0, moon_ref01_markdef_up0_name),
        Value::str(moon_ref01_markdef_up0_value.clone()),
        "expected {} to be updated",
        moon_ref01_markdef_up0_name
    );

    if setup.live {
        live_pace();
    }
    // LOAD
    let moon_ref01_match_dt0 = jo(vec![("id", getp(&moon_ref01_data, "id"))]);
    setp(&moon_ref01_match_dt0, "planet_id", match getp(&moon_ref01_data, "planet_id") {
        v @ (Value::Str(_) | Value::Num(_) | Value::Bool(_)) => v,
        _ => match getp(&setup.idmap, "planet_id") {
            v if v.is_nullish() => getp(&setup.idmap, "planet01"),
            v => v,
        },
    });
    let moon_ref01_data_dt0_loaded = moon_ref01_ent
        .load(moon_ref01_match_dt0.clone(), Value::Noval)
        .expect("load failed");
    let moon_ref01_data_dt0_load_result = to_map(&moon_ref01_data_dt0_loaded.data(None));
    assert!(
        matches!(moon_ref01_data_dt0_load_result, Value::Map(_)),
        "expected load result to be a map"
    );
    assert!(live_same_id(&getp(&moon_ref01_data_dt0_load_result, "id"), &getp(&moon_ref01_data, "id")), "expected load result id to match");

    if setup.live {
        live_pace();
    }
    // REMOVE
    let moon_ref01_match_rm0 = jo(vec![("id", getp(&moon_ref01_data, "id"))]);
    setp(&moon_ref01_match_rm0, "planet_id", match getp(&setup.idmap, "planet_id") {
        v if v.is_nullish() => getp(&setup.idmap, "planet01"),
        v => v,
    });
    if !setup.live {
        let moon_ref01_match_rm0_found = to_map(&moon_ref01_ent
            .load(moon_ref01_match_rm0.clone(), Value::Noval)
            .expect("load before remove failed")
            .data(None));
        assert!(live_same_id(&getp(&moon_ref01_match_rm0_found, "id"), &getp(&moon_ref01_data, "id")), "the record loads before remove");
    }
    moon_ref01_ent
        .remove(moon_ref01_match_rm0.clone(), Value::Noval)
        .expect("remove failed");
    if !setup.live {
        match moon_ref01_ent.load(moon_ref01_match_rm0.clone(), Value::Noval) {
            Err(err) => assert!(err.not_found(), "the removed record must not load: {}", err),
            Ok(_) => panic!("the removed record must not load"),
        }
    }

    if setup.live {
        live_pace();
    }
    // LIST
    let moon_ref01_match_rt0 = Value::empty_map();
    setp(&moon_ref01_match_rt0, "planet_id", getp(&setup.idmap, "planet01"));

    let moon_ref01_list_rt0 = moon_ref01_ent
        .list(moon_ref01_match_rt0.clone(), Value::Noval)
        .expect("list failed");
    // list resolves to one ENTITY per record; the flow asserts on the
    // records, so map each through data().
    let moon_ref01_list_rt0 = ja(moon_ref01_list_rt0.iter().map(|e| e.data(None)).collect::<Vec<Value>>());

    let not_found_item = vs::select(
        &entity_list_to_data(&moon_ref01_list_rt0),
        &jo(vec![("id", getp(&moon_ref01_data, "id"))]),
    );
    assert!(
        vs::is_empty(&not_found_item),
        "expected removed entity to not be in list"
    );

}

fn moon_basic_setup(extra: Value) -> EntityTestSetup {
    load_env_local();

    let mut entity_data_file = manifest_dir();
    entity_data_file.push("..");
    entity_data_file.push(".sdk");
    entity_data_file.push("test");
    entity_data_file.push("entity");
    entity_data_file.push("moon");
    entity_data_file.push("MoonTestData.json");

    let entity_data = read_json(&entity_data_file);

    let options = jo(vec![("entity", getp(&entity_data, "existing"))]);

    let client = test_sdk(options, at_path(&extra));

    // Generate idmap via transform, matching the TS pattern.
    let idmap = vs::transform(
        &ja(vec![Value::str("moon01"), Value::str("moon02"), Value::str("moon03"), Value::str("planet01"), Value::str("planet02"), Value::str("planet03")]),
        &jo(vec![(
            "`$PACK`",
            ja(vec![
                Value::str(""),
                jo(vec![
                    ("`$KEY`", Value::str("`$COPY`")),
                    (
                        "`$VAL`",
                        ja(vec![
                            Value::str("`$FORMAT`"),
                            Value::str("upper"),
                            Value::str("`$COPY`"),
                        ]),
                    ),
                ]),
            ]),
        )]),
        None,
    )
    .unwrap_or_else(|_| Value::empty_map());

    // Whether *_ENTID supplied the idmap, read before env_override consumes
    // it: without it, the ids a live flow binds are the fixture's synthetic ones.
    let entid_env_raw = std::env::var("VOXGIG_SOLARDEMO_TEST_MOON_ENTID").unwrap_or_default();
    let idmap_overridden =
        !entid_env_raw.trim().is_empty() && entid_env_raw.trim().starts_with('{');

    let env = env_override(jo(vec![
        ("VOXGIG_SOLARDEMO_TEST_MOON_ENTID", idmap.clone()),
        ("VOXGIG_SOLARDEMO_TEST_LIVE", Value::str("FALSE")),
        ("VOXGIG_SOLARDEMO_TEST_EXPLAIN", Value::str("FALSE")),
    ]));

    let idmap_resolved = match to_map(&getp(&env, "VOXGIG_SOLARDEMO_TEST_MOON_ENTID")) {
        Value::Map(m) => Value::Map(m),
        _ => to_map(&idmap),
    };

    // Add planet_id alias for the update test.
    if getp(&idmap_resolved, "planet_id").is_noval() {
        let aliased = getp(&idmap_resolved, "planet01");
        setp(&idmap_resolved, "planet_id", aliased);
    }

    let live = getp(&env, "VOXGIG_SOLARDEMO_TEST_LIVE") == Value::str("TRUE");

    let client = if live {
        let merged = vs::merge(
            // live_client_options() FIRST, so the generated entries below win:
            // sdk-test-control.json's test.client.options adds to the live
            // client, it does not redirect it.
            &ja(vec![
                live_client_options(),
                Value::empty_map(),
                // A NON-NODE later entry REPLACES the accumulated map in
                // vs::merge, and the normal call passes Value::Noval - so a
                // a bare extra discarded live_client_options() and the
                // apikey/server map above it, and the live client was
                // constructed with nothing.
                match extra {
                    Value::Map(m) => Value::Map(m),
                    _ => Value::empty_map(),
                },
            ]),
            None,
        );
        VoxgigSolardemoSDK::new(at_path(&to_map(&merged))).unwrap()
    } else {
        client
    };

    EntityTestSetup {
        client,
        data: entity_data,
        idmap: idmap_resolved,
        env: env.clone(),
        explain: getp(&env, "VOXGIG_SOLARDEMO_TEST_EXPLAIN") == Value::str("TRUE"),
        live,
        synthetic_only: live && !idmap_overridden,
        now: now_ms(),
    }
}
