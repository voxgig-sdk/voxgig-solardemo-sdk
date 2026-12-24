// Generated: the shared config after test-mode operations.
//
// Every client on a thread reads one config, so an operation that writes into
// it changes what each client after it reads. This test calls each operation
// at each endpoint, with every path and query parameter given, then compares.

use voxgig_solardemo_sdk::core::config::shared_config;
use voxgig_solardemo_sdk::core::helpers::jo;
use voxgig_solardemo_sdk::{make_config, test_sdk, VoxgigSolardemoEntityBase, Value};

#[test]
fn test_mode_operations_leave_the_shared_config_as_built() {
    let client = test_sdk(Value::Noval, Value::Noval);
    let mut calls = 0;
    let _ = client.moon(Value::Noval).load(jo(vec![("id", Value::str("p1")), ("planet_id", Value::str("p1"))]), Value::Noval);
    calls += 1;
    let _ = client.moon(Value::Noval).list(jo(vec![("planet_id", Value::str("p1"))]), Value::Noval);
    calls += 1;
    let _ = client.moon(Value::Noval).create(jo(vec![("planet_id", Value::str("p1"))]), Value::Noval);
    calls += 1;
    let _ = client.moon(Value::Noval).update(jo(vec![("id", Value::str("p1")), ("planet_id", Value::str("p1"))]), Value::Noval);
    calls += 1;
    let _ = client.moon(Value::Noval).remove(jo(vec![("id", Value::str("p1")), ("planet_id", Value::str("p1"))]), Value::Noval);
    calls += 1;
    let _ = client.planet(Value::Noval).load(jo(vec![("id", Value::str("p1"))]), Value::Noval);
    calls += 1;
    let _ = client.planet(Value::Noval).list(jo(vec![]), Value::Noval);
    calls += 1;
    let _ = client.planet(Value::Noval).create(jo(vec![("id", Value::str("p1"))]), Value::Noval);
    calls += 1;
    let _ = client.planet(Value::Noval).create(jo(vec![("id", Value::str("p1"))]), Value::Noval);
    calls += 1;
    let _ = client.planet(Value::Noval).create(jo(vec![]), Value::Noval);
    calls += 1;
    let _ = client.planet(Value::Noval).update(jo(vec![("id", Value::str("p1"))]), Value::Noval);
    calls += 1;
    let _ = client.planet(Value::Noval).remove(jo(vec![("id", Value::str("p1"))]), Value::Noval);
    calls += 1;

    assert!(0 < calls, "no operation was called");
    assert!(
        shared_config() == make_config(),
        "a test-mode operation changed the config every client shares"
    );
}
