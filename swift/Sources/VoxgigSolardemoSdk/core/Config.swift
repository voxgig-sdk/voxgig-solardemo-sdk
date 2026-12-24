// VoxgigSolardemo SDK - generated model configuration and feature
// factory. GENERATED from the API model - do not edit by hand.

import Foundation

public enum SdkConfig {
  public static func makeConfig() -> VMap {
    let json = #"""
{"main":{"name":"VoxgigSolardemo","slug":"voxgig-solardemo","version":"0.1.0","target":"swift"},"feature":{"debug":{"options":{"active":false,"max":100,"redact":["authorization","cookie","set-cookie","api-key","apikey","x-api-key","idempotency-key"],"trace":false},"optspec":{"now":"`$FUNCTION`","onEntry":"`$FUNCTION`"},"strict":true,"transport":"none"},"idempotency":{"options":{"active":false,"header":"Idempotency-Key","methods":["POST","PUT","PATCH","DELETE"],"ops":["create","update","remove"]},"optspec":{"keygen":"`$FUNCTION`"},"strict":true,"transport":"none"},"metrics":{"options":{"active":false},"optspec":{"now":"`$FUNCTION`","sink":"`$FUNCTION`"},"strict":true,"transport":"none"},"paging":{"options":{"active":false,"next":"auto","ops":["list"],"variable":{"after":"after","first":"first"},"param":{"cursor":"cursor","limit":"limit","page":"page"},"start":1},"optspec":{"limit":"`$NUMBER`","ops":"`$LIST`"},"strict":true,"transport":"none"},"ratelimit":{"options":{"active":false,"rate":5},"optspec":{"burst":"`$NUMBER`","now":"`$FUNCTION`","sleep":"`$FUNCTION`"},"strict":true,"transport":"wrap"},"retry":{"options":{"active":false,"factor":2,"statuses":[408,425,429,500,502,503,504],"delay":{"max":2000,"min":50},"count":2},"optspec":{"jitter":"`$BOOLEAN`","sleep":"`$FUNCTION`"},"strict":true,"transport":"wrap"},"secrets":{"options":{"active":false,"cache":true,"exchange":{"active":false,"grant":"refresh_token","method":"POST","path":"auth/token","redirect":"refuse","request":"refresh_token","response":"access_token","retries":1,"statuses":[401],"url":""},"name":"","providers":[]},"optspec":{"exchange":{"url":["`$NOF`",{"min":1},["`$EXACT`",""],["`$LIKE`","^[Hh][Tt][Tt][Pp][Ss]?://[^/?#]"],"`$NIL`"]}},"strict":true,"transport":"wrap"},"test":{"options":{"active":false},"optspec":{"binary":"`$MAP`","entity":"`$MAP`","net":{"body":"`$MAP`","errorTimes":"`$NUMBER`","failStatus":"`$NUMBER`","failTimes":"`$NUMBER`","latency":{"max":"`$NUMBER`","min":"`$NUMBER`"},"offline":"`$BOOLEAN`","sleep":"`$FUNCTION`"}},"strict":true,"transport":"base"},"timeout":{"options":{"active":false,"ms":30000},"optspec":{"clearTimer":"`$FUNCTION`","now":"`$FUNCTION`","setTimer":"`$FUNCTION`"},"strict":true,"transport":"wrap"}},"options":{"base":"http://localhost:8901","headers":{"content-type":"application/json"}},"entity":{"moon":{"fields":[{"name":"diameter","title":"Diameter","type":"`$NUMBER`","req":true,"format":"float"},{"name":"id","title":"Id","type":"`$STRING`","req":true},{"name":"kind","title":"Kind","type":"`$STRING`","req":true},{"name":"name","title":"Name","type":"`$STRING`","req":true},{"name":"planet_id","title":"Planet Id","type":"`$STRING`","req":true}],"id":{"field":"id","name":"id"},"name":"moon","op":{"create":{"input":"data","name":"create","points":[{"kind":"http","method":"POST","orig":"/api/planet/{planet_id}/moon","segments":[{"lit":"api"},{"lit":"planet"},{"var":"planet_id"},{"lit":"moon"}],"parts":["api","planet","{planet_id}","moon"],"rename":{},"transform":{"req":"`reqdata`","res":"`body`"},"args":{"params":[{"name":"planet_id","orig":"planet_id","type":"`$STRING`","kind":"param","reqd":true}]},"select":{"exist":["planet_id"]},"credential":"none","response":{"kind":"json","media":"application/json"}}]},"list":{"input":"data","name":"list","points":[{"kind":"http","method":"GET","orig":"/api/planet/{planet_id}/moon","segments":[{"lit":"api"},{"lit":"planet"},{"var":"planet_id"},{"lit":"moon"}],"parts":["api","planet","{planet_id}","moon"],"rename":{},"transform":{"req":"`reqdata`","res":"`body`"},"args":{"params":[{"name":"planet_id","orig":"planet_id","type":"`$STRING`","kind":"param","reqd":true}]},"select":{"exist":["planet_id"]},"credential":"none","response":{"kind":"json","media":"application/json"}}]},"load":{"input":"data","name":"load","points":[{"kind":"http","method":"GET","orig":"/api/planet/{planet_id}/moon/{moon_id}","segments":[{"lit":"api"},{"lit":"planet"},{"var":"planet_id"},{"lit":"moon"},{"var":"id"}],"parts":["api","planet","{planet_id}","moon","{id}"],"rename":{"param":{"moon_id":"id"}},"transform":{"req":"`reqdata`","res":"`body`"},"args":{"params":[{"name":"id","orig":"moon_id","type":"`$STRING`","kind":"param","reqd":true},{"name":"planet_id","orig":"planet_id","type":"`$STRING`","kind":"param","reqd":true}]},"select":{"exist":["id","planet_id"]},"credential":"none","response":{"kind":"json","media":"application/json"}}]},"remove":{"input":"data","name":"remove","points":[{"kind":"http","method":"DELETE","orig":"/api/planet/{planet_id}/moon/{moon_id}","segments":[{"lit":"api"},{"lit":"planet"},{"var":"planet_id"},{"lit":"moon"},{"var":"id"}],"parts":["api","planet","{planet_id}","moon","{id}"],"rename":{"param":{"moon_id":"id"}},"transform":{"req":"`reqdata`","res":"`body`"},"args":{"params":[{"name":"id","orig":"moon_id","type":"`$STRING`","kind":"param","reqd":true},{"name":"planet_id","orig":"planet_id","type":"`$STRING`","kind":"param","reqd":true}]},"select":{"exist":["id","planet_id"]},"credential":"none"}]},"update":{"input":"data","name":"update","points":[{"kind":"http","method":"PUT","orig":"/api/planet/{planet_id}/moon/{moon_id}","segments":[{"lit":"api"},{"lit":"planet"},{"var":"planet_id"},{"lit":"moon"},{"var":"id"}],"parts":["api","planet","{planet_id}","moon","{id}"],"rename":{"param":{"moon_id":"id"}},"transform":{"req":"`reqdata`","res":"`body`"},"args":{"params":[{"name":"id","orig":"moon_id","type":"`$STRING`","kind":"param","reqd":true},{"name":"planet_id","orig":"planet_id","type":"`$STRING`","kind":"param","reqd":true}]},"select":{"exist":["id","planet_id"]},"credential":"none","response":{"kind":"json","media":"application/json"}}]}},"relations":{"ancestors":[[{"entity":"$.main.kit.entity.planet","kind":"param"}]]}},"planet":{"fields":[{"name":"diameter","title":"Diameter","type":"`$NUMBER`","req":true,"format":"float"},{"name":"forbidReason","title":"Forbid Reason","type":"`$STRING`","short":"Why the planet is forbidden, carried from the forbid action's `why`.","readOnly":true},{"name":"forbidState","title":"Forbid State","type":"`$STRING`","short":"Set by the forbid action, and absent until it first runs.","readOnly":true},{"name":"id","title":"Id","type":"`$STRING`","req":true},{"name":"kind","title":"Kind","type":"`$STRING`","req":true},{"name":"name","title":"Name","type":"`$STRING`","req":true},{"name":"terraformState","title":"Terraform State","type":"`$STRING`","short":"Set by the terraform action, and absent until it first runs.","readOnly":true}],"id":{"field":"id","name":"id"},"name":"planet","op":{"create":{"input":"data","name":"create","points":[{"kind":"http","method":"POST","orig":"/api/planet/{planet_id}/forbid","segments":[{"lit":"api"},{"lit":"planet"},{"var":"id"},{"lit":"forbid"}],"parts":["api","planet","{id}","forbid"],"rename":{"param":{"planet_id":"id"}},"transform":{"req":"`reqdata`","res":"`body`"},"args":{"params":[{"name":"id","orig":"planet_id","type":"`$STRING`","kind":"param","reqd":true}],"path":[{"name":"id"}]},"select":{"$action":"forbid","exist":["id"]},"credential":"none","response":{"kind":"json","media":"application/json"}},{"kind":"http","method":"POST","orig":"/api/planet/{planet_id}/terraform","segments":[{"lit":"api"},{"lit":"planet"},{"var":"id"},{"lit":"terraform"}],"parts":["api","planet","{id}","terraform"],"rename":{"param":{"planet_id":"id"}},"transform":{"req":"`reqdata`","res":"`body`"},"args":{"params":[{"name":"id","orig":"planet_id","type":"`$STRING`","kind":"param","reqd":true}],"path":[{"name":"id"}]},"select":{"$action":"terraform","exist":["id"]},"credential":"none","response":{"kind":"json","media":"application/json"}},{"kind":"http","method":"POST","orig":"/api/planet","segments":[{"lit":"api"},{"lit":"planet"}],"parts":["api","planet"],"rename":{},"transform":{"req":"`reqdata`","res":"`body`"},"args":{},"select":{},"credential":"none","response":{"kind":"json","media":"application/json"}}]},"list":{"input":"data","name":"list","points":[{"kind":"http","method":"GET","orig":"/api/planet","segments":[{"lit":"api"},{"lit":"planet"}],"parts":["api","planet"],"rename":{},"transform":{"req":"`reqdata`","res":"`body`"},"args":{},"select":{},"credential":"none","response":{"kind":"json","media":"application/json"}}]},"load":{"input":"data","name":"load","points":[{"kind":"http","method":"GET","orig":"/api/planet/{planet_id}","segments":[{"lit":"api"},{"lit":"planet"},{"var":"id"}],"parts":["api","planet","{id}"],"rename":{"param":{"planet_id":"id"}},"transform":{"req":"`reqdata`","res":"`body`"},"args":{"params":[{"name":"id","orig":"planet_id","type":"`$STRING`","kind":"param","reqd":true}]},"select":{"exist":["id"]},"credential":"none","response":{"kind":"json","media":"application/json"}}]},"remove":{"input":"data","name":"remove","points":[{"kind":"http","method":"DELETE","orig":"/api/planet/{planet_id}","segments":[{"lit":"api"},{"lit":"planet"},{"var":"id"}],"parts":["api","planet","{id}"],"rename":{"param":{"planet_id":"id"}},"transform":{"req":"`reqdata`","res":"`body`"},"args":{"params":[{"name":"id","orig":"planet_id","type":"`$STRING`","kind":"param","reqd":true}]},"select":{"exist":["id"]},"credential":"none"}]},"update":{"input":"data","name":"update","points":[{"kind":"http","method":"PUT","orig":"/api/planet/{planet_id}","segments":[{"lit":"api"},{"lit":"planet"},{"var":"id"}],"parts":["api","planet","{id}"],"rename":{"param":{"planet_id":"id"}},"transform":{"req":"`reqdata`","res":"`body`"},"args":{"params":[{"name":"id","orig":"planet_id","type":"`$STRING`","kind":"param","reqd":true}]},"select":{"exist":["id"]},"credential":"none","response":{"kind":"json","media":"application/json"}}]}},"relations":{"ancestors":[]}}},"servers":[{"name":"0","url":"http://localhost:8901"}]}
"""#
    // A config that did not parse would build every client without its defaults.
    do {
      return try JSON.parse(json).asMap ?? VMap()
    } catch {
      fatalError("SdkConfig: the generated JSON does not parse: \(error)")
    }
  }

  // SHARED CONFIG (sdkgen rung L2).
  //
  // The SDK reads the config on every request and never writes to it, so one
  // instance is shared by every client rather than rebuilt per client - the
  // difference between parsing the embedded JSON once and once per client.
  //
  // A static let in an enum is lazy and initialised exactly once, thread-safe
  // via swift_once.
  //
  // The result is SHARED: treat it as read-only. Callers that need to mutate
  // should use makeConfig, which always parses a fresh copy.
  private static let sharedConfigVal: VMap = makeConfig()

  public static func sharedConfig() -> VMap {
    return sharedConfigVal
  }

  public static func makeFeature(_ name: String) -> BaseFeature {
    switch name {
    case "debug": return DebugFeature()
    case "idempotency": return IdempotencyFeature()
    case "metrics": return MetricsFeature()
    case "paging": return PagingFeature()
    case "ratelimit": return RatelimitFeature()
    case "retry": return RetryFeature()
    case "secrets": return SecretsFeature()
    case "test": return TestFeature()
    case "timeout": return TimeoutFeature()
    default: return BaseFeature()
    }
  }

  // The plugin definitions the model selected per feature, as [Any] so a
  // feature can consume them without core naming the plugin module's
  // types. Empty when no active feature declares active plugin groups for
  // this target.
  private static let featurePluginsVal: [String: [Any]] = [:]

  // featurePlugins is the definitions list for one feature's chain.
  public static func featurePlugins(_ name: String) -> [Any] {
    return featurePluginsVal[name] ?? []
  }
}
