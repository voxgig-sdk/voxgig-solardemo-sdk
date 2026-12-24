package voxgig.voxgigsolardemosdk.sdktest;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.function.BiFunction;
import java.util.function.Supplier;

import org.junit.jupiter.api.Assumptions;
import org.junit.jupiter.api.Test;

import voxgig.voxgigsolardemosdk.core.Helpers;
import voxgig.voxgigsolardemosdk.core.VoxgigSolardemoSDK;
import voxgig.voxgigsolardemosdk.utility.Json;
import voxgig.voxgigsolardemosdk.utility.struct.Struct;

@SuppressWarnings({"unchecked", "unused"})
public class MoonDirectTest {

  // main.kit.test.live.strict is true (the default is true): a live
  // request that fails, or a live test missing an input it needs,
  // fails the test.
  // An account with no record for a test to read skips it either way.
  static final boolean LIVE_STRICT = true;

  static boolean liveOk(Map<String, Object> result) {
    int status = Helpers.toInt(result.get("status"));
    return result.get("err") == null && Boolean.TRUE.equals(result.get("ok"))
        && status >= 200 && status < 300;
  }

  static Map<String, Object> jm(Object... kv) {
    Map<String, Object> out = new LinkedHashMap<>();
    for (int i = 0; i < kv.length - 1; i += 2) {
      out.put(String.valueOf(kv[i]), kv[i + 1]);
    }
    return out;
  }

  @Test
  public void directListMoon() {
    List<Object> mockres = new ArrayList<>();
    mockres.add(jm("id", "direct01"));
    mockres.add(jm("id", "direct02"));
    DirectSetup setup = directSetup(mockres);
    String mode = setup.live ? "live" : "unit";
    String reason = RunnerSupport.skipReason("direct", "direct-list-moon", mode);
    Assumptions.assumeTrue(reason == null,
        reason == null || "".equals(reason)
            ? "skipped via sdk-test-control.json" : reason);
    if (setup.live) {
      for (String liveKey : new String[] { "planet01" }) {
        if (setup.idmap.get(liveKey) == null) {
          RunnerSupport.liveMiss(LIVE_STRICT, "Live test blocked: needs " + liveKey + " via VOXGIG_SOLARDEMO_TEST_MOON_ENTID");
        }
      }
    }
    if (setup.live) {
      RunnerSupport.livePace();
    }
    VoxgigSolardemoSDK client = setup.client;

    Map<String, Object> params = new LinkedHashMap<>();
    Map<String, Object> query = new LinkedHashMap<>();
    if (setup.live) {
      params.put("planet_id", setup.idmap.get("planet01"));
    }
    else {
      params.put("planet_id", "direct01");
    }

    Map<String, Object> result = client.direct(jm(
        "path", "api/planet/{planet_id}/moon",
        "method", "GET",
        "params", params,
        "query", query));
    if (setup.live) {
      if (!liveOk(result)) {
        RunnerSupport.liveMiss(LIVE_STRICT, "Live list failed: " + RunnerSupport.liveDescribe(result));
      }
      if (RunnerSupport.liveList(result.get("data")) == null) {
        RunnerSupport.liveMiss(LIVE_STRICT, "Live list returned no list: " + RunnerSupport.liveDescribe(result));
      }
    }
    else {
      assertEquals(true, result.get("ok"), "expected ok to be true");
      assertEquals(200, Helpers.toInt(result.get("status")), "expected status 200");
    }

    if (!setup.live) {
      assertTrue(result.get("data") instanceof List,
          "expected data to be an array, got " + result.get("data"));
      assertEquals(2, ((List<Object>) result.get("data")).size(), "expected 2 items");
      assertEquals(setup.body, result.get("text"), "expected text to be the body sent");

      assertEquals(1, setup.calls.size(), "expected 1 call");
      Map<String, Object> call = setup.calls.get(0);
      Map<String, Object> initMap = Helpers.toMapAny(call.get("init"));
      if (initMap != null) {
        assertEquals("GET", initMap.get("method"), "expected method GET");
      }
      String url = call.get("url") instanceof String ? (String) call.get("url") : "";
      assertTrue(url.contains("direct01"),
          "expected url to contain direct01, got " + url);
    }
  }

  @Test
  public void directLoadMoon() {
    DirectSetup setup = directSetup(jm("id", "direct01"));
    String mode = setup.live ? "live" : "unit";
    String reason = RunnerSupport.skipReason("direct", "direct-load-moon", mode);
    Assumptions.assumeTrue(reason == null,
        reason == null || "".equals(reason)
            ? "skipped via sdk-test-control.json" : reason);
    if (setup.live) {
      for (String liveKey : new String[] { "planet01" }) {
        if (setup.idmap.get(liveKey) == null) {
          RunnerSupport.liveMiss(LIVE_STRICT, "Live test blocked: needs " + liveKey + " via VOXGIG_SOLARDEMO_TEST_MOON_ENTID");
        }
      }
    }
    if (setup.live) {
      RunnerSupport.livePace();
    }
    VoxgigSolardemoSDK client = setup.client;

    Map<String, Object> params = new LinkedHashMap<>();
    Map<String, Object> query = new LinkedHashMap<>();
    if (setup.live) {
      Map<String, Object> listParams = new LinkedHashMap<>();
      listParams.put("planet_id", setup.idmap.get("planet01"));
      Map<String, Object> listResult = client.direct(jm(
          "path", "api/planet/{planet_id}/moon",
          "method", "GET",
          "params", listParams));
      if (!liveOk(listResult)) {
        RunnerSupport.liveMiss(LIVE_STRICT, "Live list discovery failed: " + RunnerSupport.liveDescribe(listResult));
      }
      List<Object> listData = RunnerSupport.liveList(listResult.get("data"));
      if (listData == null) {
        RunnerSupport.liveMiss(LIVE_STRICT, "Live list discovery returned no list: " + RunnerSupport.liveDescribe(listResult));
      }
      if (listData.isEmpty()) {
        RunnerSupport.liveEmpty("The account has no moon record to load");
      }
      Map<String, Object> firstEnt = Helpers.toMapAny(listData.get(0));
      if (firstEnt == null || firstEnt.get("id") == null) {
        RunnerSupport.liveMiss(LIVE_STRICT, "Live load blocked: discovery returned no usable identity");
      }
      params.put("id", firstEnt.get("id"));
      params.put("planet_id", setup.idmap.get("planet01"));
    }
    else {
      params.put("id", "direct01");
      params.put("planet_id", "direct02");
    }

    Map<String, Object> result = client.direct(jm(
        "path", "api/planet/{planet_id}/moon/{id}",
        "method", "GET",
        "params", params,
        "query", query));
    if (setup.live) {
      if (!liveOk(result)) {
        RunnerSupport.liveMiss(LIVE_STRICT, "Live load failed: " + RunnerSupport.liveDescribe(result));
      }
      if (result.get("data") == null) {
        RunnerSupport.liveMiss(LIVE_STRICT, "Live load returned no data: " + RunnerSupport.liveDescribe(result));
      }
    }
    else {
      assertEquals(true, result.get("ok"), "expected ok to be true");
      assertEquals(200, Helpers.toInt(result.get("status")), "expected status 200");
      assertNotNull(result.get("data"), "expected data to be non-null");
    }

    if (!setup.live) {
      Map<String, Object> dataMap = Helpers.toMapAny(result.get("data"));
      if (dataMap != null) {
        assertEquals("direct01", dataMap.get("id"), "expected data.id to be direct01");
      }
      assertEquals(setup.body, result.get("text"), "expected text to be the body sent");

      assertEquals(1, setup.calls.size(), "expected 1 call");
      Map<String, Object> call = setup.calls.get(0);
      Map<String, Object> initMap = Helpers.toMapAny(call.get("init"));
      if (initMap != null) {
        assertEquals("GET", initMap.get("method"), "expected method GET");
      }
      String url = call.get("url") instanceof String ? (String) call.get("url") : "";
      assertTrue(url.contains("direct01"),
          "expected url to contain direct01, got " + url);
      assertTrue(url.contains("direct02"),
          "expected url to contain direct02, got " + url);
    }
  }

  static class DirectSetup {
    VoxgigSolardemoSDK client;
    List<Map<String, Object>> calls;
    boolean live;
    Map<String, Object> idmap;
    String body;
  }

  static DirectSetup directSetup(Object mockres) {
    RunnerSupport.loadEnvLocal();

    final List<Map<String, Object>> calls = new ArrayList<>();

    Map<String, Object> envm = new LinkedHashMap<>();
    envm.put("VOXGIG_SOLARDEMO_TEST_MOON_ENTID", new LinkedHashMap<>());
    envm.put("VOXGIG_SOLARDEMO_TEST_LIVE", "FALSE");
    Map<String, Object> env = RunnerSupport.envOverride(envm);

    boolean live = "TRUE".equals(env.get("VOXGIG_SOLARDEMO_TEST_LIVE"));

    DirectSetup setup = new DirectSetup();
    setup.calls = calls;

    if (live) {
      // sdk-test-control.json's test.client.options seeds the live
      // client; the generated fields below overwrite anything they name.
      Map<String, Object> mergedOpts =
          new LinkedHashMap<>(RunnerSupport.liveClientOptions());
      setup.client = new VoxgigSolardemoSDK(RunnerSupport.atPath(mergedOpts));
      setup.live = true;

      Map<String, Object> idmap = new LinkedHashMap<>();
      Object entidRaw = env.get("VOXGIG_SOLARDEMO_TEST_MOON_ENTID");
      if (entidRaw instanceof String && ((String) entidRaw).startsWith("{")) {
        Map<String, Object> parsed = Helpers.toMapAny(Json.parseOrNull((String) entidRaw));
        if (parsed != null) {
          idmap = parsed;
        }
      }
      else if (entidRaw instanceof Map) {
        idmap = (Map<String, Object>) entidRaw;
      }
      setup.idmap = idmap;
      return setup;
    }

    final Object mockdata = mockres != null ? mockres : jm("id", "direct01");
    final String body = Struct.jsonify(mockdata);
    BiFunction<String, Map<String, Object>, Map<String, Object>> mockFetch =
        (url, init) -> {
          calls.add(jm("url", url, "init", init));
          return jm(
              "status", 200,
              "statusText", "OK",
              "headers", new LinkedHashMap<>(),
              "json", (Supplier<Object>) () -> mockdata,
              "body", body);
        };

    setup.client = new VoxgigSolardemoSDK(RunnerSupport.atPath(jm(
        "auth", jm("active", false),
        "base", "http://localhost:8080",
        "system", jm("fetch", mockFetch))));
    setup.live = false;
    setup.idmap = new LinkedHashMap<>();
    setup.body = body;
    return setup;
  }
}
