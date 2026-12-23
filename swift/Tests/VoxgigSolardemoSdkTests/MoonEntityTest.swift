// moon entity test (generated from the API model).

import XCTest

@testable import VoxgigSolardemoSdk

final class MoonEntityTest: XCTestCase {
  func testInstance() throws {
    let sdk = try VoxgigSolardemoSDK.testSDK(nil, nil)
    let ent = sdk.Moon()
    XCTAssertEqual(ent.getName(), "moon")
  }

  func testFreed() throws {
    struct Held { weak var ent: VoxgigSolardemoEntityBase? }
    let sdkopts: VMap? = !MoonEntityTest.hasFeature("streaming") ? nil : SdkRunner.atPath(vm(
      ("feature", .map(vm(("streaming", .map(vm(("active", .bool(true))))))))))
    let sdk = try VoxgigSolardemoSDK.testSDK(vm(("entity", .map(vm(("moon", .map(vm(
      ("f1", .map(vm(("id", .string("f1"))))),
      ("f2", .map(vm(("id", .string("f2")))))))))))), sdkopts)

    var made = Held()
    do {
      let ent = sdk.Moon()
      made.ent = ent
    }
    XCTAssertNil(made.ent, "an entity the caller let go outlived its scope")

    var ran = Held()
    var items: [Held] = []
    do {
      let ent = sdk.Moon()
      ran.ent = ent
      let out = try? ent.list(vm(("planet_id", .string("route101"))), nil)
      items = (out?.asList?.items ?? []).map { Held(ent: $0.asNative as? VoxgigSolardemoEntityBase) }
    }
    XCTAssertNil(ran.ent, "an entity that ran list outlived its scope")
    XCTAssertTrue(items.allSatisfy { nil == $0.ent }, "an entity list made outlived its scope")

    weak var kept: VoxgigSolardemoSDK? = nil
    var ent: VoxgigSolardemoEntityBase? = nil
    do {
      let client = try VoxgigSolardemoSDK.testSDK(nil, nil)
      kept = client
      ent = client.Moon()
    }
    XCTAssertNotNil(kept, "an entity let its client go")
    do {
      _ = try ent!.list(vm(("planet_id", .string("route101"))), nil)
    } catch {
      let code = (error as? VoxgigSolardemoError)?.code ?? ""
      XCTAssertFalse(["client_freed", "fetch_no_client"].contains(code), "\(error)")
    }
    ent = nil
    XCTAssertNil(kept, "a client outlived its last entity")
  }

  // An invalid request fails with validate's own error, before it is sent.
  func testValidate() throws {
    try XCTSkipUnless(MoonEntityTest.hasFeature("validate"), "feature not present in this SDK: validate")
    let client = try VoxgigSolardemoSDK.testSDK(nil, SdkRunner.atPath(
      vm(("feature", .map(vm(("validate", .map(vm(("active", .bool(true)))))))))))
    var err: Error? = nil
    do { _ = try client.Moon().list(vm(("planet_id", .int(1))), nil) } catch { err = error }
    XCTAssertEqual((err as? VoxgigSolardemoError)?.code, "validate_failed",
      "expected validate_failed, got \(String(describing: err))")
  }

  // True when this SDK was generated with the named feature.
  static func hasFeature(_ name: String) -> Bool {
    gp(SdkConfig.makeConfig(), "feature").asMap?.entries[name] != nil
  }
}
