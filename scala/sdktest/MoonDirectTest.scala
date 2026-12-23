// Generated direct-call tests for the moon entity (mirrors the java
// TestDirect generator). A dependency-free scala-cli test object driven by
// SdkEntityTestMain: an offline mock transport records each call and the
// asserts confirm path-param substitution and the response shape.

import java.util.{ArrayList, LinkedHashMap, List => JList, Map => JMap}
import java.util.function.{BiFunction, Supplier}

import voxgig.voxgigsolardemosdk.core.{Helpers, SdkEntity, VoxgigSolardemoSDK}

object MoonDirectTest {

  private class DirectSetup(val client: VoxgigSolardemoSDK, val calls: JList[JMap[String, Object]], val body: String)

  private def directSetup(mockres: Object): DirectSetup = {
    val calls = new ArrayList[JMap[String, Object]]()
    val mockdata: Object = if (mockres != null) mockres else SdkTestSupport.om("id" -> "direct01")
    val body = voxgig.voxgigsolardemosdk.utility.struct.Struct.jsonify(mockdata)
    val mockFetch: BiFunction[String, JMap[String, Object], Object] =
      (url, init) => {
        calls.add(SdkTestSupport.om("url" -> url, "init" -> init))
        val js: Supplier[Object] = () => mockdata
        SdkTestSupport.om(
          "status" -> SdkTestSupport.I(200),
          "statusText" -> "OK",
          "headers" -> new LinkedHashMap[String, Object](),
          "json" -> js,
          "body" -> body)
      }
    val client = new VoxgigSolardemoSDK(SdkTestSupport.atPath(SdkTestSupport.om(
      "auth" -> SdkTestSupport.om("active" -> SdkTestSupport.B(false)),
      "base" -> "http://localhost:8080",
      "system" -> SdkTestSupport.om("fetch" -> mockFetch))))
    new DirectSetup(client, calls, body)
  }

  def run(rep: SdkTestReport): Unit = {
    rep.scope("direct-list-moon") {
      val setup = directSetup(SdkTestSupport.jl(
          SdkTestSupport.om("id" -> "direct01"),
          SdkTestSupport.om("id" -> "direct02")))
      val client = setup.client

      val params = new LinkedHashMap[String, Object]()
      params.put("planet_id", "direct01")
      val result = client.direct(SdkTestSupport.om(
          "path" -> "api/planet/{planet_id}/moon",
          "method" -> "GET",
          "params" -> params))

      rep.eq("direct-list-moon.ok", java.lang.Boolean.TRUE, result.get("ok"))
      rep.eqI("direct-list-moon.status", 200, Helpers.toInt(result.get("status")))
      rep.check("direct-list-moon.islist", result.get("data").isInstanceOf[JList[?]], "expected data to be an array, got " + result.get("data"))
      val listData = result.get("data").asInstanceOf[JList[Object]]
      rep.eqI("direct-list-moon.size", 2, listData.size())
      rep.eq("direct-list-moon.text", setup.body, result.get("text"))
      rep.eqI("direct-list-moon.calls", 1, setup.calls.size())
      val url = setup.calls.get(0).get("url") match { case s: String => s; case _ => "" }
      rep.check("direct-list-moon.url1", url.contains("direct01"), "expected url to contain direct01, got " + url)
    }

    rep.scope("direct-load-moon") {
      val setup = directSetup(SdkTestSupport.om("id" -> "direct01"))
      val client = setup.client

      val params = new LinkedHashMap[String, Object]()
      params.put("id", "direct01")
      params.put("planet_id", "direct02")
      val result = client.direct(SdkTestSupport.om(
          "path" -> "api/planet/{planet_id}/moon/{id}",
          "method" -> "GET",
          "params" -> params))

      rep.eq("direct-load-moon.ok", java.lang.Boolean.TRUE, result.get("ok"))
      rep.eqI("direct-load-moon.status", 200, Helpers.toInt(result.get("status")))
      rep.check("direct-load-moon.data", result.get("data") != null, "expected data to be non-null")
      val dataMap = Helpers.toMapAny(result.get("data"))
      if (dataMap != null) rep.eq("direct-load-moon.dataId", "direct01", dataMap.get("id"))
      rep.eq("direct-load-moon.text", setup.body, result.get("text"))
      rep.eqI("direct-load-moon.calls", 1, setup.calls.size())
      val url = setup.calls.get(0).get("url") match { case s: String => s; case _ => "" }
      rep.check("direct-load-moon.url1", url.contains("direct01"), "expected url to contain direct01, got " + url)
      rep.check("direct-load-moon.url2", url.contains("direct02"), "expected url to contain direct02, got " + url)
    }
  }
}
