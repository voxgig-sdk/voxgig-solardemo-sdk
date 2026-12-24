// The entities the codec and binary suites drive, and their binary handles; generated per model.

import Foundation

@testable import VoxgigSolardemoSdk

enum CodecEntities {
  // An entity's binary handle, whatever the entity's class.
  struct AnyHandle {
    let bytes: (VMap?, VMap?) throws -> Data
    let put: (Any, VMap?, VMap?) throws -> VoxgigSolardemoEntityBase
    let stream: (VMap?, VMap?) throws -> BinaryReadStream
    let pipe: (Any, VMap?, VMap?) throws -> VoxgigSolardemoEntityBase
    let save: (String, VMap?, VMap?) throws -> VoxgigSolardemoEntityBase
    let saveInto: (String, VMap?, VMap?) throws -> VoxgigSolardemoEntityBase
    let info: () throws -> VMap?
    let token: () throws -> VMap?
  }

  // An upload session entity's send(), token() and resume().
  struct AnySession {
    let send: (Any, VMap?, VMap?) throws -> VoxgigSolardemoEntityBase
    let token: () throws -> VMap
    let resume: (VMap) throws -> VoxgigSolardemoEntityBase
  }

  static let entities: [String: (VoxgigSolardemoSDK) -> VoxgigSolardemoEntityBase] = [
    "moon": { $0.Moon() },
    "planet": { $0.Planet() },
  ]

  static func handle(_ entity: VoxgigSolardemoEntityBase, _ slot: String?) -> AnyHandle? {
    return nil
  }

  static func session(_ entity: VoxgigSolardemoEntityBase) -> AnySession? {
    return nil
  }
}
