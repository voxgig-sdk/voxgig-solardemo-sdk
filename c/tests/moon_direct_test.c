// Generated direct-call test for the moon entity (mirrors the
// rust TestDirect generator; unit mode uses a mock system.fetch transport).

#include "ctest.h"

#include <stdlib.h>
#include <string.h>

static int CALLS = 0;
static char LAST_URL[1024];

// Mock transport: records the call, returns 200 + the ud response as json and text.
static voxgig_value* moon_mock(void* ud, voxgig_value* args) {
  CALLS++;
  voxgig_value* url = voxgig_getelem(args, v_int(0), NULL);
  if (voxgig_is_string(url)) {
    snprintf(LAST_URL, sizeof(LAST_URL), "%s", voxgig_as_string(url));
  }
  voxgig_value* data = (voxgig_value*)ud;
  char* body = voxgig_jsonify(data, NULL);
  voxgig_value* out = cmap(5,
    "status", v_num(200),
    "statusText", v_str("OK"),
    "headers", v_map(),
    "json", json_thunk(data),
    "body", v_str(body));
  free(body);
  return out;
}

static VoxgigSolardemoSDK* moon_direct_setup(voxgig_value* mockres) {
  voxgig_value* opts = cmap(3,
    "auth", cmap(1, "active", v_bool(false)),
    "base", v_str("http://localhost:8080"),
    "system", cmap(1, "fetch", vfn(moon_mock, mockres)));
  return voxgigsolardemo_sdk_new(at_path(opts), NULL);
}

int main(void) {

  // LIST
  {
    CALLS = 0;
    voxgig_value* mockres = clist(2,
      cmap(1, "id", v_str("direct01")),
      cmap(1, "id", v_str("direct02")));
    VoxgigSolardemoSDK* sdk = moon_direct_setup(mockres);
    voxgig_value* params = v_map();
    setp(params, "planet_id", v_str("direct01"));
    PNError* err = NULL;
    voxgig_value* result = sdk_direct(sdk, cmap(3,
      "path", v_str("api/planet/{planet_id}/moon"),
      "method", v_str("GET"),
      "params", params), &err);
    CHECK(err == NULL, "list: no error");
    voxgig_value* okv = getp(result, "ok");
    CHECK(voxgig_is_bool(okv) && voxgig_as_bool(okv), "list: ok true");
    CHECK_INT_EQ(to_int(getp(result, "status")), 200, "list: status 200");
    voxgig_value* data = getp(result, "data");
    CHECK(voxgig_is_list(data), "list: data is array");
    CHECK_INT_EQ(voxgig_size(data), 2, "list: 2 items");
    char* body = voxgig_jsonify(mockres, NULL);
    CHECK_STR_EQ(get_str(result, "text"), body, "list: text is the body sent");
    free(body);
    CHECK_INT_EQ(CALLS, 1, "list: one call");
    CHECK(strstr(LAST_URL, "direct01") != NULL, "list: url has direct01");
  }

  // LOAD
  {
    CALLS = 0;
    voxgig_value* mockres = cmap(1, "id", v_str("direct01"));
    VoxgigSolardemoSDK* sdk = moon_direct_setup(mockres);
    voxgig_value* params = v_map();
    setp(params, "id", v_str("direct01"));
    setp(params, "planet_id", v_str("direct02"));
    PNError* err = NULL;
    voxgig_value* result = sdk_direct(sdk, cmap(3,
      "path", v_str("api/planet/{planet_id}/moon/{id}"),
      "method", v_str("GET"),
      "params", params), &err);
    CHECK(err == NULL, "load: no error");
    voxgig_value* okv = getp(result, "ok");
    CHECK(voxgig_is_bool(okv) && voxgig_as_bool(okv), "load: ok true");
    CHECK_INT_EQ(to_int(getp(result, "status")), 200, "load: status 200");
    voxgig_value* data = getp(result, "data");
    CHECK(!v_is_noval(data), "load: data present");
    if (voxgig_is_map(data)) {
      CHECK_STR_EQ(get_str(data, "id"), "direct01", "load: data.id");
    }
    char* body = voxgig_jsonify(mockres, NULL);
    CHECK_STR_EQ(get_str(result, "text"), body, "load: text is the body sent");
    free(body);
    CHECK_INT_EQ(CALLS, 1, "load: one call");
    CHECK(strstr(LAST_URL, "direct01") != NULL, "load: url has direct01");
    CHECK(strstr(LAST_URL, "direct02") != NULL, "load: url has direct02");
  }

  TEST_SUMMARY("voxgigsolardemo_moon_direct");
}
