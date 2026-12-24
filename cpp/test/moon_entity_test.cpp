// Generated basic-flow test for the moon entity (model-driven,
// unit mode; mirrors the rust/go TestEntity generator).

#include "runner_support.hpp"

namespace moon_entity_test {

using namespace sdk;
using namespace sdk::rs;

struct MoonSetup {
  std::shared_ptr<VoxgigSolardemoSDK> client;
  Value data;
  Value idmap;
  Value env;
  bool live = false;
  bool synthetic_only = false;
  long long now = 0;
};

static MoonSetup moon_basic_setup(const Value& extra) {
  load_env_local();

  std::string entity_data_file = "../.sdk/test/entity/moon/MoonTestData.json";
  Value entity_data = vs::parse_json(read_file(entity_data_file));

  Value options = vmap({{"entity", getp(entity_data, "existing")}});
  auto client = VoxgigSolardemoSDK::testSDK(options, sdktest::atPath(extra));

  // idmap via transform (upper-cased id name synthetics), matching the donors.
  Value idmap = Struct::transform(
      vlist({Value("moon01"), Value("moon02"), Value("moon03"), Value("planet01"), Value("planet02"), Value("planet03")}),
      vmap({{"`$PACK`", vlist({
        Value(""),
        vmap({
          {"`$KEY`", Value("`$COPY`")},
          {"`$VAL`", vlist({Value("`$FORMAT`"), Value("upper"), Value("`$COPY`")})}
        })
      })}}));
  if (!idmap.is_map()) idmap = vmap();

  Value env = env_override(vmap({
    {"VOXGIG_SOLARDEMO_TEST_MOON_ENTID", idmap},
    {"VOXGIG_SOLARDEMO_TEST_LIVE", Value("FALSE")},
    {"VOXGIG_SOLARDEMO_TEST_EXPLAIN", Value("FALSE")}
  }));

  Value idmap_resolved = Helpers::toMapAny(getp(env, "VOXGIG_SOLARDEMO_TEST_MOON_ENTID"));
  if (!idmap_resolved.is_map()) idmap_resolved = idmap;

  if (getp(idmap_resolved, "planet_id").is_undef()) {
    setp(idmap_resolved, "planet_id", getp(idmap_resolved, "planet01"));
  }

  bool live = getp(env, "VOXGIG_SOLARDEMO_TEST_LIVE") == Value("TRUE");
  if (live) {
    // sdk-test-control.json's test.client.options seeds the live client; the
    // generated fields below overwrite anything they name.
    Value liveopts = live_client_options();
    client = std::make_shared<VoxgigSolardemoSDK>(
        sdktest::atPath(Struct::merge(vlist({liveopts, extra.is_map() ? extra : vmap()}))));
  }

  MoonSetup s;
  s.client = client;
  s.data = entity_data;
  s.idmap = idmap_resolved;
  s.env = env;
  s.live = live;
  s.synthetic_only = false;
  s.now = now_ms();
  return s;
}

static void moon_entity_instance() {
  auto testsdk = VoxgigSolardemoSDK::testSDK();
  auto ent = testsdk->moon();
  ASSERT_EQ(ent->getName(), std::string("moon"), "entity name");
}


static bool moon_has_feature(const std::string& name) {
  Value fm = Helpers::toMapAny(getp(sharedConfig(), "feature"));
  return fm.is_map() && !getp(fm, name).is_undef();
}

static void moon_entity_validate() {
  if (!moon_has_feature("validate")) {
    std::cerr << "skip: feature not present in this SDK: validate\n";
    return;
  }
  auto vsdk = VoxgigSolardemoSDK::testSDK(Value::undef(), sdktest::atPath(vmap({{"feature",
      vmap({{"validate", vmap({{"active", Value(true)}})}})}})));
  std::string code;
  try {
    vsdk->moon()->list(vmap({{"planet_id", Value(1)}}), Value::undef());
  } catch (const SdkErrorPtr& err) {
    code = err->code;
  }
  ASSERT_EQ(code, std::string("validate_failed"), "an invalid request fails with validate_failed");
}

static void moon_entity_create_route() {
  std::vector<Value> explains = { vmap(), vmap(), vmap() };
  auto rsdk = VoxgigSolardemoSDK::testSDK(Value::undef(), Value::undef());
  auto onent = rsdk->moon(vmap({{"planet_id", Value("route101")}}));
  ASSERT_TRUE(onent.get() == onent->create(vmap(), vmap({{"explain", explains[0]}})).get(),
      "create takes its route parameters from the entity");
  auto indata = rsdk->moon();
  ASSERT_TRUE(indata.get() == indata->create(vmap({{"planet_id", Value("route101")}}), vmap({{"explain", explains[1]}})).get(),
      "create takes its route parameters from the data");
  auto dsdk = VoxgigSolardemoSDK::testSDK(Value::undef(), sdktest::atPath(vmap({{"params", vmap({{"planet_id", Value("route101")}})}})));
  auto byopt = dsdk->moon();
  ASSERT_TRUE(byopt.get() == byopt->create(vmap(), vmap({{"explain", explains[2]}})).get(),
      "create takes its route parameters from the params option");
  for (const auto& explain : explains) {
    Value url = getp(getp(explain, "fetchdef"), "url");
    for (const std::string val : { "route101" }) {
      ASSERT_TRUE(url.is_string() && std::string::npos != url.as_string().find(val),
          "create reaches the route its parameters fill");
    }
  }
}

static void moon_entity_direct_route() {
  auto xsdk = VoxgigSolardemoSDK::testSDK(Value::undef(), sdktest::atPath(vmap({{"params", vmap({{"planet_id", Value("route101")}})}})));
  std::string url;
  try {
    url = getp(xsdk->prepare(vmap({{"path", Value("/api/planet/{planet_id}/moon")}, {"method", Value("GET")}})), "url")
      .as_string();
  } catch (const std::exception& err) {
    url = err.what();
  }
  ASSERT_TRUE(std::string::npos != url.find("route101"), "direct takes its route parameters from the params option");
}

static void moon_entity_basic() {
  auto setup = moon_basic_setup(Value::undef());
  std::string mode = setup.live ? "live" : "unit";
  for (const std::string& op : std::vector<std::string>{"create", "list", "update", "load", "remove"}) {
    auto sk = is_control_skipped("entityOp", std::string("moon.") + op, mode);
    if (sk.first) { std::cerr << "skip: " << (sk.second.empty()? "sdk-test-control.json" : sk.second) << "\n"; return; }
  }
  auto client = setup.client;
  // CREATE
  auto moon_ref01_ent = client->moon();
  Value moon_ref01_data = Helpers::toMapAny(getp(Struct::getpath(setup.data, {"new", "moon"}), "moon_ref01"));
  if (!moon_ref01_data.is_map()) moon_ref01_data = vmap();
  setp(moon_ref01_data, "planet_id", getp(setup.idmap, "planet01"));
  {
    Value moon_ref01_data_result = moon_ref01_ent->create(Struct::clone(moon_ref01_data), Value::undef())->data();
    moon_ref01_data = Helpers::toMapAny(moon_ref01_data_result);
    if (!moon_ref01_data.is_map()) moon_ref01_data = vmap();
    ASSERT_TRUE(moon_ref01_data.is_map(), "expected create result to be a map");
    ASSERT_TRUE(!getp(moon_ref01_data, "id").is_undef(), "expected created entity to have an id");
  }

  // LIST
  Value moon_ref01_match = vmap();
  setp(moon_ref01_match, "planet_id", getp(setup.idmap, "planet01"));
  auto moon_ref01_list_ents = moon_ref01_ent->list(Struct::clone(moon_ref01_match), Value::undef());
  // list resolves to one ENTITY per record; the flow asserts on the records.
  Value moon_ref01_list = vlist();
  for (const auto& e : moon_ref01_list_ents) { moon_ref01_list.as_list()->push_back(e->data()); }
  ASSERT_TRUE(moon_ref01_list.is_list(), "expected list result to be an array");
  {
    std::vector<Value> found = Struct::select(entity_list_to_data(moon_ref01_list), vmap({{"id", getp(moon_ref01_data, "id")}}));
    ASSERT_TRUE(!found.empty(), "expected to find created entity in list");
  }

  // UPDATE
  Value moon_ref01_data_up0_up = vmap();
  setp(moon_ref01_data_up0_up, "id", getp(moon_ref01_data, "id"));
  setp(moon_ref01_data_up0_up, "planet_id", getp(setup.idmap, "planet_id"));
  std::string moon_ref01_data_up0_markval = std::string("Mark01-moon_ref01_") + std::to_string(setup.now);
  setp(moon_ref01_data_up0_up, "kind", Value(moon_ref01_data_up0_markval));
  Value moon_ref01_resdata_up0_result = moon_ref01_ent->update(Struct::clone(moon_ref01_data_up0_up), Value::undef())->data();
  Value moon_ref01_resdata_up0 = Helpers::toMapAny(moon_ref01_resdata_up0_result);
  if (!moon_ref01_resdata_up0.is_map()) moon_ref01_resdata_up0 = vmap();
  ASSERT_TRUE(moon_ref01_resdata_up0.is_map(), "expected update result to be a map");
  ASSERT_EQ_VAL(getp(moon_ref01_resdata_up0, "id"), getp(moon_ref01_data_up0_up, "id"), "expected update result id to match");
  ASSERT_EQ_VAL(getp(moon_ref01_resdata_up0, "kind"), Value(moon_ref01_data_up0_markval), "expected kind to be updated");

  // LOAD
  Value moon_ref01_match_dt0 = vmap({{"id", getp(moon_ref01_data, "id")}});
  {
    Value parent_id = getp(moon_ref01_data, "planet_id");
    if (!(parent_id.is_string() || parent_id.is_number() || parent_id.is_bool())) {
      parent_id = getp(setup.idmap, "planet_id");
      if (parent_id.is_undef() || parent_id.is_null()) parent_id = getp(setup.idmap, "planet01");
    }
    setp(moon_ref01_match_dt0, "planet_id", parent_id);
  }
  Value moon_ref01_data_dt0_loaded = moon_ref01_ent->load(Struct::clone(moon_ref01_match_dt0), Value::undef())->data();
  Value moon_ref01_data_dt0_load_result = Helpers::toMapAny(moon_ref01_data_dt0_loaded);
  ASSERT_TRUE(moon_ref01_data_dt0_load_result.is_map(), "expected load result to be a map");
  ASSERT_EQ_VAL(getp(moon_ref01_data_dt0_load_result, "id"), getp(moon_ref01_data, "id"), "expected load result id to match");

  // REMOVE
  {
    Value moon_ref01_match_rm0 = vmap({{"id", getp(moon_ref01_data, "id")}});
    {
      Value parent_id = getp(setup.idmap, "planet_id");
      if (parent_id.is_undef() || parent_id.is_null()) parent_id = getp(setup.idmap, "planet01");
      setp(moon_ref01_match_rm0, "planet_id", parent_id);
    }
    if (!setup.live) {
      ASSERT_EQ_VAL(getp(Helpers::toMapAny(moon_ref01_ent->load(Struct::clone(moon_ref01_match_rm0), Value::undef())->data()), "id"),
          getp(moon_ref01_data, "id"), "the record loads before remove");
    }
    moon_ref01_ent->remove(Struct::clone(moon_ref01_match_rm0), Value::undef());
    if (!setup.live) {
      bool moon_ref01_match_rm0_gone = false;
      try {
        moon_ref01_ent->load(Struct::clone(moon_ref01_match_rm0), Value::undef());
      } catch (const SdkErrorPtr& err) {
        moon_ref01_match_rm0_gone = err->notFound();
      }
      ASSERT_TRUE(moon_ref01_match_rm0_gone, "the removed record must not load");
    }
  }

  // LIST
  Value moon_ref01_match_rt0 = vmap();
  setp(moon_ref01_match_rt0, "planet_id", getp(setup.idmap, "planet01"));
  auto moon_ref01_list_rt0_ents = moon_ref01_ent->list(Struct::clone(moon_ref01_match_rt0), Value::undef());
  // list resolves to one ENTITY per record; the flow asserts on the records.
  Value moon_ref01_list_rt0 = vlist();
  for (const auto& e : moon_ref01_list_rt0_ents) { moon_ref01_list_rt0.as_list()->push_back(e->data()); }
  ASSERT_TRUE(moon_ref01_list_rt0.is_list(), "expected list result to be an array");
  {
    std::vector<Value> found = Struct::select(entity_list_to_data(moon_ref01_list_rt0), vmap({{"id", getp(moon_ref01_data, "id")}}));
    ASSERT_TRUE(found.empty(), "expected removed entity to not be in list");
  }

}

int suite() {
  T_RUN(moon_entity_instance);
  T_RUN(moon_entity_validate);
  T_RUN(moon_entity_create_route);
  T_RUN(moon_entity_direct_route);
  T_RUN(moon_entity_basic);
  return sdktest::summary("moon_entity_test");
}

} // namespace moon_entity_test

#ifndef SDK_TEST_GROUPED
int main() { return moon_entity_test::suite(); }
#endif
