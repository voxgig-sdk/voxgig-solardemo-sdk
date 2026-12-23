---
name: voxgig-solardemo-sdk-haskell
description: "Call the Solar System API through its generated SDK for Haskell: build a client, test offline with the mock client, and use its entities (Moon, Planet). Use when writing or changing code that calls this API."
---

# VoxgigSolardemo SDK for Haskell

## Set up

- Haskell: install it from the release tag at https://github.com/voxgig-sdk/voxgig-solardemo-sdk/tags. The test client is its test-mode constructor, as its README shows.

## Rules

- Every entity operation returns the entity, not plain data: `list`
  returns one entity per record, and the record is read through the
  entity's data accessor.
- The test client answers from an in-memory mock, with no network and no
  credentials, so a first test needs neither.
- The client's direct method sends a request to a route no entity
  covers, and its prepare method builds the request without sending it.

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

README.md and REFERENCE.md beside this file give every signature and example.
