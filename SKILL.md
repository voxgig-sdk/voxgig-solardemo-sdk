---
name: voxgig-solardemo-sdk
description: "Call the Solar System API through its generated SDK in C, Clojure, C++, C#, Dart, Elixir, Go, Haskell, Java, JavaScript, Kotlin, Lean, Lua, OCaml, Perl, PHP, Python, Ruby, Rust, Scala, Swift, TypeScript, Zig: build a client, test offline with the mock client, and use its entities (Moon, Planet). Use when writing or changing code that calls this API."
---

# VoxgigSolardemo SDK

## Set up

- C (`c/`): install it from the release tag at https://github.com/voxgig-sdk/voxgig-solardemo-sdk/tags. The test client is `test_sdk(NULL, NULL)`.
- Clojure (`clojure/`): install it from the release tag at https://github.com/voxgig-sdk/voxgig-solardemo-sdk/tags. The test client is `(api/test-sdk nil nil)`.
- C++ (`cpp/`): install it from the release tag at https://github.com/voxgig-sdk/voxgig-solardemo-sdk/tags. The test client is `VoxgigSolardemoSDK::testSDK()`.
- C# (`csharp/`): install it from the release tag at https://github.com/voxgig-sdk/voxgig-solardemo-sdk/tags. The test client is `VoxgigSolardemoSDK.TestSDK(null, null)`.
- Dart (`dart/`): install it from the release tag at https://github.com/voxgig-sdk/voxgig-solardemo-sdk/tags. The test client is its test-mode constructor, as its README shows.
- Elixir (`elixir/`): install it from the release tag at https://github.com/voxgig-sdk/voxgig-solardemo-sdk/tags. The test client is `VoxgigSolardemo.test()`.
- Go (`go/`): install it with `go get github.com/voxgig-sdk/voxgig-solardemo-sdk/go@latest`. The test client is `sdk.Test()`.
- Haskell (`haskell/`): install it from the release tag at https://github.com/voxgig-sdk/voxgig-solardemo-sdk/tags. The test client is its test-mode constructor, as its README shows.
- Java (`java/`): install it from the release tag at https://github.com/voxgig-sdk/voxgig-solardemo-sdk/tags. The test client is `VoxgigSolardemoSDK.testSDK(null, null)`.
- JavaScript (`js/`): install it from the release tag at https://github.com/voxgig-sdk/voxgig-solardemo-sdk/tags. The test client is `VoxgigSolardemoSDK.test()`.
- Kotlin (`kotlin/`): install it from the release tag at https://github.com/voxgig-sdk/voxgig-solardemo-sdk/tags. The test client is `VoxgigSolardemoSDK.testSDK(null, null)`.
- Lean (`lean/`): install it from the release tag at https://github.com/voxgig-sdk/voxgig-solardemo-sdk/tags. The test client is its test-mode constructor, as its README shows.
- Lua (`lua/`): install it from the release tag at https://github.com/voxgig-sdk/voxgig-solardemo-sdk/tags. The test client is `sdk.test()`.
- OCaml (`ocaml/`): install it from the release tag at https://github.com/voxgig-sdk/voxgig-solardemo-sdk/tags. The test client is `Sdk_client.test ()`.
- Perl (`perl/`): install it from the release tag at https://github.com/voxgig-sdk/voxgig-solardemo-sdk/tags. The test client is `VoxgigSolardemoSDK->test()`.
- PHP (`php/`): install it from the release tag at https://github.com/voxgig-sdk/voxgig-solardemo-sdk/tags. The test client is `VoxgigSolardemoSDK::test()`.
- Python (`py/`): install it from the release tag at https://github.com/voxgig-sdk/voxgig-solardemo-sdk/tags. The test client is `VoxgigSolardemoSDK.test()`.
- Ruby (`rb/`): install it from the release tag at https://github.com/voxgig-sdk/voxgig-solardemo-sdk/tags. The test client is `VoxgigSolardemoSDK.test`.
- Rust (`rust/`): install it from the release tag at https://github.com/voxgig-sdk/voxgig-solardemo-sdk/tags. The test client is `test_sdk(Value::Noval, Value::Noval)`.
- Scala (`scala/`): install it from the release tag at https://github.com/voxgig-sdk/voxgig-solardemo-sdk/tags. The test client is `VoxgigSolardemoSDK.testSDK(null, null)`.
- Swift (`swift/`): install it from the release tag at https://github.com/voxgig-sdk/voxgig-solardemo-sdk/tags. The test client is `try VoxgigSolardemoSDK.testSDK(nil, nil)`.
- TypeScript (`ts/`): install it from the release tag at https://github.com/voxgig-sdk/voxgig-solardemo-sdk/tags. The test client is `VoxgigSolardemoSDK.test()`.
- Zig (`zig/`): install it from the release tag at https://github.com/voxgig-sdk/voxgig-solardemo-sdk/tags. The test client is `sdk.test_sdk(h.vnull(), h.vnull())`.

## Rules

- Every entity operation returns the entity, not plain data: `list`
  returns one entity per record, and the record is read through the
  entity's data accessor. In Lean, an operation returns its result as a
  plain value: that SDK has no entity instance.
- The test client answers from an in-memory mock, with no network and no
  credentials, so a first test needs neither.
- The client's direct method sends a request to a route no entity
  covers, and its prepare method builds the request without sending it.
  In Lean, the client has neither method: every call is an entity
  operation.

## Entities

### Moon

| Operation | Method | Route |
| --- | --- | --- |
| `list` | GET | `/api/planet/{planet_id}/moon` |
| `load` | GET | `/api/planet/{planet_id}/moon/{moon_id}` |
| `create` | POST | `/api/planet/{planet_id}/moon` |
| `update` | PUT | `/api/planet/{planet_id}/moon/{moon_id}` |
| `remove` | DELETE | `/api/planet/{planet_id}/moon/{moon_id}` |

### Planet

| Operation | Method | Route |
| --- | --- | --- |
| `list` | GET | `/api/planet` |
| `load` | GET | `/api/planet/{planet_id}` |
| `create` | POST | `/api/planet` |
| `update` | PUT | `/api/planet/{planet_id}` |
| `remove` | DELETE | `/api/planet/{planet_id}` |

## Reference

Each language directory holds its own README.md, REFERENCE.md and SKILL.md.
