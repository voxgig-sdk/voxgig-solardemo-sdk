// planet entity test (generated from the API model).

import XCTest

@testable import VoxgigSolardemoSdk

final class PlanetEntityTest: XCTestCase {
  func testInstance() throws {
    let sdk = try VoxgigSolardemoSDK.testSDK(nil, nil)
    let ent = sdk.Planet()
    XCTAssertEqual(ent.getName(), "planet")
  }

  func testFreed() throws {
    struct Held { weak var ent: VoxgigSolardemoEntityBase? }
    let sdkopts: VMap? = !PlanetEntityTest.hasFeature("streaming") ? nil : SdkRunner.atPath(vm(
      ("feature", .map(vm(("streaming", .map(vm(("active", .bool(true))))))))))
    let sdk = try VoxgigSolardemoSDK.testSDK(vm(("entity", .map(vm(("planet", .map(vm(
      ("f1", .map(vm(("id", .string("f1"))))),
      ("f2", .map(vm(("id", .string("f2")))))))))))), sdkopts)

    var made = Held()
    do {
      let ent = sdk.Planet()
      made.ent = ent
    }
    XCTAssertNil(made.ent, "an entity the caller let go outlived its scope")

    var ran = Held()
    var items: [Held] = []
    do {
      let ent = sdk.Planet()
      ran.ent = ent
      let out = try? ent.list(VMap(), nil)
      items = (out?.asList?.items ?? []).map { Held(ent: $0.asNative as? VoxgigSolardemoEntityBase) }
    }
    XCTAssertNil(ran.ent, "an entity that ran list outlived its scope")
    XCTAssertFalse(items.isEmpty, "list made no entity")
    XCTAssertTrue(items.allSatisfy { nil == $0.ent }, "an entity list made outlived its scope")

    weak var kept: VoxgigSolardemoSDK? = nil
    var ent: VoxgigSolardemoEntityBase? = nil
    do {
      let client = try VoxgigSolardemoSDK.testSDK(nil, nil)
      kept = client
      ent = client.Planet()
    }
    XCTAssertNotNil(kept, "an entity let its client go")
    do {
      _ = try ent!.list(VMap(), nil)
    } catch {
      let code = (error as? VoxgigSolardemoError)?.code ?? ""
      XCTAssertFalse(["client_freed", "fetch_no_client"].contains(code), "\(error)")
    }
    ent = nil
    XCTAssertNil(kept, "a client outlived its last entity")
  }

  func testStream() async throws {
    // Seed two records (under the test feature's entity key) and activate
    // the streaming feature where this SDK generates it.
    let fixtures = vm(("entity", .map(vm(("planet", .map(vm(
      ("s1", .map(vm(("id", .string("s1"))))),
      ("s2", .map(vm(("id", .string("s2"))))))))))))
    let sdkopts: VMap? = !PlanetEntityTest.hasFeature("streaming") ? nil : SdkRunner.atPath(vm(
      ("feature", .map(vm(("streaming", .map(vm(("active", .bool(true))))))))))
    let sdk = try VoxgigSolardemoSDK.testSDK(fixtures, sdkopts)
    let ent = sdk.Planet()

    // Materialised list result for the same op.
    let listed = try ent.list(VMap(), nil)
    let listedN = listed.asList?.items.count ?? 0

    // stream("list") yields items via the streaming feature's iterator.
    var streamed: [Value] = []
    let seq = try ent.stream("list", VMap(), nil)
    for await item in seq { streamed.append(item) }
    XCTAssertGreaterThan(streamed.count, 0, "expected stream to yield items")
    XCTAssertEqual(streamed.count, listedN)

    // Fallback: with streaming inactive, stream still yields the materialised
    // items.
    let sdk2 = try VoxgigSolardemoSDK.testSDK(fixtures, nil)
    let ent2 = sdk2.Planet()
    var streamed2: [Value] = []
    let seq2 = try ent2.stream("list", VMap(), nil)
    for await item in seq2 { streamed2.append(item) }
    XCTAssertEqual(streamed2.count, listedN)
  }

  // A failed operation throws from a stream as it does from the operation; under
  // throw false the stream ends quietly. The caller's ctrl stays its own.
  func testStreamError() async throws {
    let offline = vm(("net", .map(vm(("offline", .bool(true))))))
    var err: Error? = nil
    do { _ = try VoxgigSolardemoSDK.testSDK(offline, nil).Planet().stream("list", VMap(), nil) } catch { err = error }
    XCTAssertTrue((err as? VoxgigSolardemoError)?.message.contains("offline") ?? false,
      "expected the transport failure to raise from the stream, got \(String(describing: err))")

    var quiet: [Value] = []
    let seq = try VoxgigSolardemoSDK.testSDK(offline, nil).Planet()
      .stream("list", VMap(), vm(("ctrl", .map(vm(("throw", .bool(false)))))))
    for await item in seq { quiet.append(item) }
    XCTAssertEqual(quiet.count, 0, "throw false should end the stream quietly")

    if PlanetEntityTest.hasFeature("rbac") {
      let denied = try VoxgigSolardemoSDK.testSDK(nil, SdkRunner.atPath(
        vm(("feature", .map(vm(("rbac", .map(vm(("active", .bool(true)), ("deny", .bool(true)))))))))))
      var denyerr: Error? = nil
      do { _ = try denied.Planet().stream("list", VMap(), nil) } catch { denyerr = error }
      XCTAssertEqual((denyerr as? VoxgigSolardemoError)?.code, "rbac_denied",
        "expected the rbac denial to raise from the stream, got \(String(describing: denyerr))")
    }
  }

  func testStreamCtrl() async throws {
    let explain = VMap()
    let ctrl = vm(("explain", .map(explain)))
    let seq = try VoxgigSolardemoSDK.testSDK(nil, nil).Planet().stream("list", VMap(), vm(("ctrl", .map(ctrl))))
    for await _ in seq {}
    XCTAssertEqual(ctrl.entries.count, 1, "the stream changed the caller's ctrl")
    XCTAssertTrue(ctrl.entries["explain"]?.asMap === explain, "the caller's explain record is not its own")
    XCTAssertFalse(explain.entries.isEmpty, "the caller's explain record was not filled")
  }

  // A swift hook cannot throw, so the failure here is the transport's: makeError
  // fires PreUnexpected for it, under throw false too.
  func testUnexpected() throws {
    final class CountHook: BaseFeature {
      var unexpected = 0
      override init() { super.init(); name = "counthook"; version = "0.0.1"; active = true }
      override func preUnexpected(_ ctx: Context) { unexpected += 1 }
    }
    let hook = CountHook()
    let sdk = try VoxgigSolardemoSDK.testSDK(vm(("net", .map(vm(("offline", .bool(true)))))), nil)
    sdk.features.append(hook)
    var err: Error? = nil
    do { _ = try sdk.Planet().list(VMap(), nil) } catch { err = error }
    XCTAssertTrue((err as? VoxgigSolardemoError)?.message.contains("offline") ?? false,
      "expected the transport failure, got \(String(describing: err))")
    XCTAssertGreaterThan(hook.unexpected, 0, "PreUnexpected did not fire")

    let fired = hook.unexpected
    _ = try sdk.Planet().list(VMap(), vm(("throw", .bool(false))))
    XCTAssertGreaterThan(hook.unexpected, fired, "PreUnexpected did not fire under throw false")
  }

  // An invalid request fails with validate's own error, before it is sent.
  func testValidate() throws {
    try XCTSkipUnless(PlanetEntityTest.hasFeature("validate"), "feature not present in this SDK: validate")
    let client = try VoxgigSolardemoSDK.testSDK(nil, SdkRunner.atPath(
      vm(("feature", .map(vm(("validate", .map(vm(("active", .bool(true)))))))))))
    var err: Error? = nil
    do { _ = try client.Planet().list(vm(("diameter", .string("x"))), nil) } catch { err = error }
    XCTAssertEqual((err as? VoxgigSolardemoError)?.code, "validate_failed",
      "expected validate_failed, got \(String(describing: err))")
  }

  // True when this SDK was generated with the named feature.
  static func hasFeature(_ name: String) -> Bool {
    gp(SdkConfig.makeConfig(), "feature").asMap?.entries[name] != nil
  }
}
