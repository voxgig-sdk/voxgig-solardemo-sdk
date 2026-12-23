// Generated direct-call tests for the moon entity (unit mode;
// a mock system.fetch records calls). Mirrors the rust/go TestDirect.

#include "runner_support.hpp"

namespace moon_direct_test {

using namespace sdk;
using namespace sdk::rs;

struct MoonDirectSetup {
  std::shared_ptr<VoxgigSolardemoSDK> client;
  Value calls;
  bool live = false;
  std::string body;
};

static MoonDirectSetup moon_direct_setup(const Value& mockres) {
  Value calls = vlist();
  Value cshared = calls;
  Value data = is_nullish(mockres) ? vmap({{"id", Value("direct01")}}) : mockres;
  std::string body = Struct::jsonify(data);

  vs::Injector mock_fetch = [cshared, data, body](vs::Injection&, const Value& args, const std::string&, const Value&) -> Value {
    Value url = vs::getelem(args, Value(int64_t(0)));
    Value init = vs::getelem(args, Value(int64_t(1)));
    cshared.as_list()->push_back(vmap({{"url", url}, {"init", init}}));
    Value out = vmap();
    map_put(out, "status", Value(200));
    map_put(out, "statusText", Value("OK"));
    map_put(out, "headers", vmap());
    map_put(out, "json", json_thunk(data));
    map_put(out, "body", Value(body));
    return out;
  };

  Value opts = vmap({
    {"auth", vmap({{"active", Value(false)}})},
    {"base", Value("http://localhost:8080")},
    {"system", vmap({{"fetch", Value(mock_fetch)}})}
  });
  auto client = std::make_shared<VoxgigSolardemoSDK>(sdktest::atPath(opts));

  MoonDirectSetup s;
  s.client = client;
  s.calls = calls;
  s.live = false;
  s.body = body;
  return s;
}

static void moon_direct_list() {
  auto setup = moon_direct_setup(vlist({
    vmap({{"id", Value("direct01")}}),
    vmap({{"id", Value("direct02")}})
  }));
  auto sk = is_control_skipped("direct", "direct-list-moon", "unit");
  if (sk.first) { std::cerr << "skip\n"; return; }
  auto client = setup.client;

  Value params = vmap();
  setp(params, "planet_id", Value("direct01"));

  Value result = client->direct(vmap({
    {"path", Value("api/planet/{planet_id}/moon")},
    {"method", Value("GET")},
    {"params", params}
  }));

  ASSERT_EQ_VAL(getp(result, "ok"), Value(true), "expected ok true");
  ASSERT_EQ(Helpers::toInt(getp(result, "status")), 200, "expected status 200");
  Value data = getp(result, "data");
  ASSERT_TRUE(data.is_list(), "expected data to be an array");
  ASSERT_EQ((int)Struct::size(data), 2, "expected 2 items");
  ASSERT_EQ_VAL(getp(result, "text"), Value(setup.body), "expected text to be the body sent");
  ASSERT_EQ((int)setup.calls.as_list()->size(), 1, "expected 1 call");
  {
    Value call = (*setup.calls.as_list())[0];
    ASSERT_EQ_VAL(getp(getp(call, "init"), "method"), Value("GET"), "expected method GET");
    std::string url = as_str(getp(call, "url"));
    ASSERT_TRUE(url.find("direct01") != std::string::npos, "expected url to contain direct01");
  }
}

static void moon_direct_load() {
  auto setup = moon_direct_setup(vmap({{"id", Value("direct01")}}));
  auto sk = is_control_skipped("direct", "direct-load-moon", "unit");
  if (sk.first) { std::cerr << "skip\n"; return; }
  auto client = setup.client;

  Value params = vmap();
  setp(params, "id", Value("direct01"));
  setp(params, "planet_id", Value("direct02"));

  Value result = client->direct(vmap({
    {"path", Value("api/planet/{planet_id}/moon/{id}")},
    {"method", Value("GET")},
    {"params", params}
  }));

  ASSERT_EQ_VAL(getp(result, "ok"), Value(true), "expected ok true");
  ASSERT_EQ(Helpers::toInt(getp(result, "status")), 200, "expected status 200");
  ASSERT_TRUE(!getp(result, "data").is_undef(), "expected data to be non-nil");
  {
    Value data = getp(result, "data");
    if (data.is_map()) {
      ASSERT_EQ_VAL(getp(data, "id"), Value("direct01"), "expected data.id to be direct01");
    }
    ASSERT_EQ_VAL(getp(result, "text"), Value(setup.body), "expected text to be the body sent");
    ASSERT_EQ((int)setup.calls.as_list()->size(), 1, "expected 1 call");
    Value call = (*setup.calls.as_list())[0];
    ASSERT_EQ_VAL(getp(getp(call, "init"), "method"), Value("GET"), "expected method GET");
    ASSERT_EQ_VAL(getp(getp(getp(call, "init"), "headers"), "accept"), Value("application/json"),
      "expected accept application/json");
    std::string url = as_str(getp(call, "url"));
    ASSERT_TRUE(url.find("direct01") != std::string::npos, "expected url to contain direct01");
    ASSERT_TRUE(url.find("direct02") != std::string::npos, "expected url to contain direct02");
  }
}

int suite() {
  T_RUN(moon_direct_list);
  T_RUN(moon_direct_load);
  return sdktest::summary("moon_direct_test");
}

} // namespace moon_direct_test

#ifndef SDK_TEST_GROUPED
int main() { return moon_direct_test::suite(); }
#endif
