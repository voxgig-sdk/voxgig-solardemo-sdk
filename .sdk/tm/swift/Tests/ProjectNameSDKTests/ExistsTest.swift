// VoxgigSolardemo SDK exists test.

import XCTest

@testable import VoxgigSolardemoSdk

final class ExistsTest: XCTestCase {
  func testMode() throws {
    let testsdk = try VoxgigSolardemoSDK.testSDK(nil, nil)
    XCTAssertEqual(testsdk.mode, "test")
  }
}
