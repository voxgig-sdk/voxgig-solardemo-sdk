---
name: voxgig-solardemo-sdk-lean
description: "Call the Solar System API through its generated SDK for Lean: build a client, test offline with the mock client, and use its entities (Moon, Planet). Use when writing or changing code that calls this API."
---

# VoxgigSolardemo SDK for Lean

## Set up

- Lean: install it from the release tag at https://github.com/voxgig-sdk/voxgig-solardemo-sdk/tags. The test client is its test-mode constructor, as its README shows.

## Rules

- Every entity operation returns its result as a plain value: this SDK
  has no entity instance, so there is no data accessor to read.
- The test client answers from an in-memory mock, with no network and no
  credentials, so a first test needs neither.
- The client has no direct or prepare method: every call is an entity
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

README.md and REFERENCE.md beside this file give every signature and example.
