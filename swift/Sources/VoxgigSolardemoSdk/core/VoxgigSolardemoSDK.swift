// VoxgigSolardemo SDK client.
//
// SDK TYPES ARE MODULE-QUALIFIED IN THIS FILE (`VoxgigSolardemoSdk.VMap`, not
// `VMap`), and only in this file. MainEntity_swift emits one accessor PER
// ENTITY into this class body, named after the entity - `Utility()`,
// `Spec()`, `Value()` for an API with entities of those names - and inside
// a class body a METHOD of that name shadows the TYPE for every unqualified
// use: `utility = Utility()` then reads as a call to the accessor, and
// `-> Utility` as a return type that does not exist. The entity TYPE is
// already renamed on such a collision (swiftSafeTypeName), but the accessor
// keeps the entity's own name, which is the public API. Qualifying by
// module - the generated module is <Name>Sdk, so `VoxgigSolardemoSdk.` lands as
// `<Name>Sdk.` - is the one spelling a method cannot shadow. The shared
// fixture's `utility` entity is what found this; every other swift file is
// outside this class and unaffected.

import Foundation

public final class VoxgigSolardemoSDK {
  public var mode = "live"
  private var _options: VoxgigSolardemoSdk.VMap = VoxgigSolardemoSdk.VMap()
  private let utility: VoxgigSolardemoSdk.Utility
  public var features: [BaseFeature] = []
  private var rootctx: VoxgigSolardemoSdk.Context!
  // The active binary feature, set by its initFeature.
  var binaryTransfers: VoxgigSolardemoSdk.BinaryTransfers? = nil
  // A signing feature's signer, which the base transport asks to sign each
  // redirect hop it follows itself.
  public var signer: ((VoxgigSolardemoSdk.Context, String, VoxgigSolardemoSdk.VMap) throws -> VoxgigSolardemoSdk.VMap)?
  // The secrets feature, where it is on, answers with what it resolved for a credential.
  var secrets: ((String) -> String)?

  public init(_ optionsIn: VoxgigSolardemoSdk.VMap? = nil) throws {
    utility = VoxgigSolardemoSdk.Utility()

    // The process-wide config (sdkgen rung L2): read-only on the request path,
    // so every client shares one rather than rebuilding it.
    let config = SdkConfig.sharedConfig()

    var ctxmap: [String: Any?] = [
      "owner": self,
      "utility": utility,
      "config": config,
      "shared": VoxgigSolardemoSdk.VMap(),
    ]
    if let o = optionsIn { ctxmap["options"] = o }

    rootctx = utility.makeContext(ctxmap, nil)

    _options = try utility.makeOptions(rootctx)

    if featureOption(rootctx, "test", "active") == .bool(true) {
      mode = "test"
    }

    // A copy: the client reads its own map, through the table made from it,
    // so a write into the context's changes no request.
    rootctx.options = clone(.map(_options)).asMap ?? VoxgigSolardemoSdk.VMap()

    // Add features in the resolved order (makeOptions puts an explicit list
    // order first, else defaults to test-first). Ordering matters: the `test`
    // feature installs the base mock transport and the features whose model
    // declares `transport: 'wrap'` wrap whatever is current, so `test`
    // must be added before them to sit at the base of the chain.
    let root: VoxgigSolardemoSdk.Context = rootctx
    let extend: [BaseFeature] = (option(root, OPTION["extend"]).asList?.items ?? [])
      .compactMap { $0.asNative as? BaseFeature }
    var placed: [BaseFeature] = []
    for fnameVal in option(root, DERIVED.featureorder).asList?.items ?? [] {
      let fname = fnameVal.asString ?? ""
      if fname == "" || featureOption(root, fname, "active") != .bool(true) {
        continue
      }
      let gen = SdkConfig.makeFeature(fname)
      // An active name with no generated class is legal when an
      // extend-supplied instance carries that name (station's adopt
      // path): the instance takes the slot the order gives its name.
      if gen.getName() != fname, let carried = extend.first(where: { $0.getName() == fname }) {
        placed.append(carried)
        utility.featureAdd(rootctx, carried)
      } else {
        utility.featureAdd(rootctx, gen)
      }
    }

    // An extend feature is active by its option, else by its own flag.
    func extActive(_ feat: BaseFeature) -> Bool {
      featureOption(root, feat.getName(), "active").asBool ?? feat.getActive()
    }
    for feat in extend where !placed.contains(where: { $0 === feat }) && extActive(feat) {
      utility.featureAdd(rootctx, feat)
    }

    // A signer wraps the base transport wherever it sits in the order: it
    // inits after the last base feature and before every wrapping one.
    func role(_ f: BaseFeature) -> String {
      gpath(config, "feature", f.getName(), "transport").asString ?? ""
    }
    let rest = features.filter { "sign" != role($0) }
    let at = (rest.lastIndex { "base" == role($0) } ?? -1) + 1
    let signers = features.filter { "sign" == role($0) }
    for f in Array(rest[..<at]) + signers + Array(rest[at...]) {
      utility.featureInit(rootctx, f)
    }

    utility.featureHook(rootctx, "PostConstruct")
  }

  public func options() -> VoxgigSolardemoSdk.VMap {
    return clone(.map(_options)).asMap ?? VoxgigSolardemoSdk.VMap()
  }

  public func getUtility() -> VoxgigSolardemoSdk.Utility {
    return VoxgigSolardemoSdk.Utility.copy(utility)
  }

  public func getRootCtx() -> VoxgigSolardemoSdk.Context {
    return rootctx
  }

  public func prepare(_ fetchargsIn: VoxgigSolardemoSdk.VMap?) throws -> VoxgigSolardemoSdk.VMap {
    let utility = self.utility

    let fetchargs = fetchargsIn ?? VoxgigSolardemoSdk.VMap()

    let ctrl = gp(fetchargs, "ctrl").asMap ?? VoxgigSolardemoSdk.VMap()

    let ctx = utility.makeContext(["opname": "prepare", "ctrl": ctrl], rootctx)

    let path = gp(fetchargs, "path").asString ?? ""
    var method = gp(fetchargs, "method").asString ?? ""
    if method == "" { method = "GET" }
    method = method.uppercased()

    if !allows(option(ctx, DERIVED.allowmethod), method) {
      throw ctx.makeError("spec_method_allow",
        "Method \"\(method)\" not allowed by SDK option " + optionPath("allow.method") + " value: \""
          + listText(option(ctx, OPTION["allow.method"])) + "\"")
    }

    let pathParams = directParams(ctx, path, gp(fetchargs, "params").asMap)
    let query = gp(fetchargs, "query").asMap ?? VoxgigSolardemoSdk.VMap()

    let headers = utility.prepareHeaders(ctx)

    let basev = option(ctx, OPTION["base"]).asString ?? ""
    let prefix = option(ctx, OPTION["path.prefix"]).asString ?? ""
    let suffix = option(ctx, OPTION["path.suffix"]).asString ?? ""

    let specmap = VoxgigSolardemoSdk.VMap()
    specmap.entries["base"] = .string(basev)
    specmap.entries["prefix"] = .string(prefix)
    specmap.entries["suffix"] = .string(suffix)
    specmap.entries["path"] = .string(path)
    specmap.entries["method"] = .string(method)
    specmap.entries["params"] = .map(pathParams)
    specmap.entries["query"] = .map(query)
    specmap.entries["headers"] = .map(headers)
    specmap.entries["body"] = gp(fetchargs, "body")
    specmap.entries["step"] = .string("start")
    ctx.spec = VoxgigSolardemoSdk.Spec(specmap)

    // Merge user-provided headers.
    if let uhm = gp(fetchargs, "headers").asMap {
      for (k, v) in uhm.entries {
        ctx.spec!.headers.entries[k] = v
      }
    }

    // A raw request has no point to declare its response type, so it asks
    // for the JSON it reads: an API that negotiates on Accept otherwise
    // answers in its own default format. A caller's own accept wins.
    if !ctx.spec!.headers.entries.keys.contains(where: { $0.lowercased() == "accept" }) {
      ctx.spec!.headers.entries["accept"] = .string("application/json")
    }

    _ = try utility.prepareAuth(ctx)

    return try utility.makeFetchDef(ctx)
  }

  // Raw endpoint access is operator-controllable, like every entity op.
  // Blocking it means denying BOTH the 'direct' and 'graphql' tokens, since
  // either one reaches the same endpoint.
  public func direct(_ fetchargsIn: VoxgigSolardemoSdk.VMap?) -> VoxgigSolardemoSdk.VMap {
    if !opAllowed("direct") {
      return opDenied("direct")
    }

    return rawRequest(fetchargsIn)
  }

  // Is this raw-access op permitted by the SDK's allow.op option?
  private func opAllowed(_ op: String) -> Bool {
    return allows(option(rootctx, DERIVED.allowop), op)
  }

  private func opDenied(_ op: String) -> VoxgigSolardemoSdk.VMap {
    let allow = listText(option(rootctx, OPTION["allow.op"]))
    let r = VoxgigSolardemoSdk.VMap()
    r.entries["ok"] = .bool(false)
    r.entries["err"] = .nat(VoxgigSolardemoError(
      op + "_allow",
      "VoxgigSolardemoSDK: \(op): operation not allowed by SDK option "
        + optionPath("allow.op") + " value: \"\(allow)\"", nil))
    return r
  }

  // Ungated request path shared by direct and graphql, each of which checks
  // its own allow.op token first. Private, rather than a flag on fetchargs:
  // a caller-supplied marker would let anyone opt straight back out of the
  // gate by passing it.
  private func rawRequest(_ fetchargsIn: VoxgigSolardemoSdk.VMap?) -> VoxgigSolardemoSdk.VMap {
    let utility = self.utility

    // The error is returned rather than passed through makeError, so it is
    // cleaned here.
    let fetchdef: VoxgigSolardemoSdk.VMap
    do {
      fetchdef = try prepare(fetchargsIn)
    } catch {
      let r = VoxgigSolardemoSdk.VMap()
      r.entries["ok"] = .bool(false)
      r.entries["err"] = utility.clean(rootctx, .nat(error))
      return r
    }

    let fetchargs = fetchargsIn ?? VoxgigSolardemoSdk.VMap()
    let ctrl = gp(fetchargs, "ctrl").asMap ?? VoxgigSolardemoSdk.VMap()

    let ctx = utility.makeContext(["opname": "direct", "ctrl": ctrl], rootctx)

    let url = gp(fetchdef, "url").asString ?? ""

    let fetched: VoxgigSolardemoSdk.Value
    do {
      fetched = try utility.fetcher(ctx, url, fetchdef)
    } catch {
      let r = VoxgigSolardemoSdk.VMap()
      r.entries["ok"] = .bool(false)
      r.entries["err"] = utility.clean(ctx, .nat(error))
      return r
    }

    if isNil(fetched) {
      let r = VoxgigSolardemoSdk.VMap()
      r.entries["ok"] = .bool(false)
      r.entries["err"] = .nat(ctx.makeError("direct_no_response", "response: undefined"))
      return r
    }

    if let fm = fetched.asMap {
      let status = toInt(gp(fm, "status"))
      let headers = gp(fm, "headers")

      // No-body responses (204, 304) and explicit zero content-length must
      // skip JSON parsing.
      var contentLength = ""
      if let hm = headers.asMap, let cl = hm.entries["content-length"], !isNil(cl) {
        contentLength = stringify(cl)
      }
      let noBody = status == 204 || status == 304 || contentLength == "0"

      var jsonData: VoxgigSolardemoSdk.Value = .noval
      if !noBody, let jf = gp(fm, "json").asNative as? VoxgigSolardemoSdk.NativeCall0 {
        jsonData = jf()
      }

      var bodyErr: Swift.Error? = nil
      if !noBody, gp(fm, "unreadable") == .bool(true) {
        var failed: Swift.Error? = nil
        if status < 200 || status >= 300 {
          failed = ctx.makeError(
            "request_status", "request: \(status): \(gp(fm, "statusText").asString ?? "")")
        }
        bodyErr = VoxgigSolardemoSdk.Response.unreadableBody(
          ctx, status, headers, gp(fm, "body"), gp(fetchdef, "headers"), failed)
      }

      let r = VoxgigSolardemoSdk.VMap()
      r.entries["ok"] = .bool(bodyErr == nil && status >= 200 && status < 300)
      r.entries["status"] = .int(Int64(status))
      r.entries["headers"] = headers
      r.entries["data"] = jsonData
      // Bytes are not text: decoding them would invent characters.
      let textv: String? = noBody ? "" : gp(fm, "body").asString
      if let text = textv,
        !VoxgigSolardemoSdk.Response.isBinary(nil, VoxgigSolardemoSdk.Response.headerValue(headers, "content-type"))
      {
        r.entries["text"] = .string(text)
      }
      if let bodyErr = bodyErr {
        r.entries["err"] = utility.clean(ctx, .nat(bodyErr))
      }
      return r
    }

    let r = VoxgigSolardemoSdk.VMap()
    r.entries["ok"] = .bool(false)
    r.entries["err"] = .nat(ctx.makeError("direct_invalid", "invalid response type"))
    return r
  }

  // Raw GraphQL access: the pressure valve that makes the generated surface's
  // deliberate omissions (per-call selection sets, typed filter builders,
  // batching, subscriptions) livable — the whole schema stays reachable.
  //
  // Thin wrapper over the same prepare/fetch path direct uses, with the one
  // thing raw direct cannot do for GraphQL: a GraphQL failure rides HTTP 200
  // as a top-level `errors` array, so status alone would report a failed
  // query as ok.
  //
  // NOTE: like direct, this bypasses the feature pipeline: no feature
  // hook runs on this path.
  public func graphql(
    _ query: String, _ variables: VoxgigSolardemoSdk.VMap? = nil, _ ctrl: VoxgigSolardemoSdk.VMap? = nil
  ) -> VoxgigSolardemoSdk.VMap {
    if !opAllowed("graphql") {
      return opDenied("graphql")
    }

    let headers = VoxgigSolardemoSdk.VMap()
    headers.entries["content-type"] = .string("application/json")

    let body = VoxgigSolardemoSdk.VMap()
    body.entries["query"] = .string(query)
    body.entries["variables"] = .map(variables ?? VoxgigSolardemoSdk.VMap())

    let fetchargs = VoxgigSolardemoSdk.VMap()
    fetchargs.entries["method"] = .string("POST")
    fetchargs.entries["headers"] = .map(headers)
    fetchargs.entries["body"] = .map(body)
    fetchargs.entries["ctrl"] = .map(ctrl ?? VoxgigSolardemoSdk.VMap())

    let res = rawRequest(fetchargs)

    // Errors are read BEFORE any status check: a GraphQL parse or validation
    // failure comes back as HTTP 400 carrying the standard { errors: [...] }
    // body, and the raw path represents a non-2xx as ok:false with no err —
    // so returning early on status would discard the server's own
    // diagnostics, which are the only useful part of that response.
    guard let errors = gp(gp(.map(res), "data"), "errors").asList,
          !errors.items.isEmpty else {
      return res
    }

    var msg = gp(errors.items[0], "message").asString ?? ""
    if msg.isEmpty { msg = "graphql error" }

    res.entries["ok"] = .bool(false)
    res.entries["err"] = .nat(VoxgigSolardemoError(
      "graphql_error", "VoxgigSolardemoSDK: graphql: " + msg, nil))
    res.entries["graphql"] = .list(errors)

    return res
  }


  // Moon returns a Moon entity bound to this client.
  // Idiomatic usage: try client.Moon().list(nil) or
  // try client.Moon().load(vm(("id", .string("..."))), nil).
  public func Moon(_ entopts: VMap? = nil) -> VoxgigSolardemoEntityBase {
    return MoonEntity(self, entopts)
  }

  // Planet returns a Planet entity bound to this client.
  // Idiomatic usage: try client.Planet().list(nil) or
  // try client.Planet().load(vm(("id", .string("..."))), nil).
  public func Planet(_ entopts: VMap? = nil) -> VoxgigSolardemoEntityBase {
    return PlanetEntity(self, entopts)
  }


  public static func testSDK(_ testoptsIn: VoxgigSolardemoSdk.VMap?, _ sdkoptsIn: VoxgigSolardemoSdk.VMap?) throws -> VoxgigSolardemoSDK {
    let sdkopts = clone(.map(sdkoptsIn ?? VoxgigSolardemoSdk.VMap())).asMap ?? VoxgigSolardemoSdk.VMap()

    let testopts = clone(.map(testoptsIn ?? VoxgigSolardemoSdk.VMap())).asMap ?? VoxgigSolardemoSdk.VMap()
    testopts.entries["active"] = .bool(true)

    // Each test option goes where the model places it.
    _ = try? setpath(.map(sdkopts), .string(optionPath("feature") + ".test"), .map(VoxgigSolardemoSdk.VMap()))
    for (key, val) in testopts.entries {
      _ = try? setpath(.map(sdkopts), .string(featurePath("test", key)), val)
    }

    let sdk = try VoxgigSolardemoSDK(sdkopts)
    sdk.mode = "test"
    return sdk
  }
}

// The client holds the credential in its options. Its default prints name
// it and nothing more, and its mirror - which `dump` and a structured
// logger walk, private stored properties included - shows only the mode
// and the feature names.
extension VoxgigSolardemoSDK: CustomStringConvertible, CustomDebugStringConvertible, CustomReflectable {
  public var description: Swift.String { "VoxgigSolardemoSDK" }
  public var debugDescription: Swift.String { "VoxgigSolardemoSDK(mode: " + mode + ")" }
  public var customMirror: Swift.Mirror {
    Swift.Mirror(self, children: ["mode": mode, "features": features.map { $0.getName() }])
  }
}
