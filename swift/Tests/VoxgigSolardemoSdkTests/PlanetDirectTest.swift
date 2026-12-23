// planet direct API test (generated from the API model).

import XCTest

@testable import VoxgigSolardemoSdk

final class PlanetDirectTest: XCTestCase {
  func testDirectMock() throws {
    final class CallBox: @unchecked Sendable { var count = 0; var lastUrl = "" }
    let box = CallBox()
    let body = #"{"id":"direct01"}"#
    let fetch: SystemFetch = { url, _ in
      box.count += 1
      box.lastUrl = url
      let m = VMap()
      m.entries["status"] = .int(200)
      m.entries["statusText"] = .string("OK")
      m.entries["headers"] = .map(VMap())
      m.entries["json"] = .nat({ () -> Value in .map(vm(("id", .string("direct01")))) } as NativeCall0)
      m.entries["body"] = .string(body)
      return .map(m)
    }

    let system = VMap()
    system.entries["fetch"] = .nat(fetch)
    let opts = VMap()
    opts.entries["auth"] = .map(vm(("active", .bool(false))))
    opts.entries["base"] = .string("http://localhost:8080")
    opts.entries["system"] = .map(system)
    let sdk = try VoxgigSolardemoSDK(SdkRunner.atPath(opts))

    let args = VMap()
    args.entries["path"] = .string("/planet")
    args.entries["method"] = .string("GET")
    let result = sdk.direct(args)

    XCTAssertEqual(gp(.map(result), "ok"), .bool(true))
    XCTAssertEqual(gp(.map(result), "status"), .int(200))
    XCTAssertEqual(gp(.map(result), "text"), .string(body))
    XCTAssertEqual(box.count, 1)
    if let data = gp(.map(result), "data").asMap {
      XCTAssertEqual(data.entries["id"], .string("direct01"))
    } else {
      XCTFail("expected data map")
    }
  }
}
