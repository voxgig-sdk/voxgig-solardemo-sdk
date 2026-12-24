// Generated instance test for the moon entity.

#include "ctest.h"

int main(void) {
  VoxgigSolardemoSDK* sdk = test_sdk(NULL, NULL);
  CHECK(sdk != NULL, "sdk constructed");

  Entity* e = voxgigsolardemo_moon(sdk, NULL);
  CHECK(e != NULL, "entity instance");
  CHECK_STR_EQ(e->vt->get_name(e), "moon", "entity get_name");

  if (!v_is_noval(getp(getp(shared_config(), "feature"), "validate"))) {
    PNError* verr = NULL;
    Entity* ve = voxgigsolardemo_moon(test_sdk(NULL, at_path(cmap(1, "feature",
      cmap(1, "validate", cmap(1, "active", v_bool(true)))))), NULL);
    ve->vt->list(ve, cmap(1, "planet_id", v_num(1)), NULL, &verr);
    CHECK(NULL != verr && 0 == strcmp(verr->code, "validate_failed"),
      "an invalid request fails with validate_failed");
  }

  {
    VoxgigSolardemoSDK* rsdk = test_sdk(NULL, NULL);
    voxgig_value* explains[] = { voxgig_new_map(), voxgig_new_map(), voxgig_new_map() };
    Entity* onent = voxgigsolardemo_moon(rsdk, cmap(1, "planet_id", v_str("route101")));
    PNError* oerr = NULL;
    CHECK(onent == onent->vt->create(onent, voxgig_new_map(), cmap(1, "explain", explains[0]), &oerr) &&
      NULL == oerr, "create takes its route parameters from the entity");
    Entity* indata = voxgigsolardemo_moon(rsdk, NULL);
    PNError* derr = NULL;
    CHECK(indata == indata->vt->create(indata, cmap(1, "planet_id", v_str("route101")), cmap(1, "explain", explains[1]), &derr) &&
      NULL == derr, "create takes its route parameters from the data");
    VoxgigSolardemoSDK* dsdk = test_sdk(NULL, at_path(cmap(1, "params", cmap(1, "planet_id", v_str("route101")))));
    Entity* byopt = voxgigsolardemo_moon(dsdk, NULL);
    PNError* perr = NULL;
    CHECK(byopt == byopt->vt->create(byopt, voxgig_new_map(), cmap(1, "explain", explains[2]), &perr) &&
      NULL == perr, "create takes its route parameters from the params option");
    const char* shown[] = { "route101" };
    for (size_t i = 0; i < 3; i++) {
      voxgig_value* url = getpath2(explains[i], "fetchdef", "url");
      for (size_t j = 0; j < sizeof(shown) / sizeof(shown[0]); j++) {
        CHECK(voxgig_is_string(url) && NULL != strstr(voxgig_as_string(url), shown[j]),
          "create reaches the route its parameters fill");
      }
    }
  }

  {
    VoxgigSolardemoSDK* xsdk = test_sdk(NULL, at_path(cmap(1, "params", cmap(1, "planet_id", v_str("route101")))));
    PNError* xerr = NULL;
    voxgig_value* fetchdef = sdk_prepare(xsdk, cmap(2, "path", v_str("/api/planet/{planet_id}/moon"),
      "method", v_str("GET")), &xerr);
    const char* url = NULL == xerr ? get_str(fetchdef, "url") : NULL;
    CHECK(NULL != url && NULL != strstr(url, "route101"), "direct takes its route parameters from the params option");
  }

  TEST_SUMMARY("moon_entity");
}
