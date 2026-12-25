# VoxgigSolardemo Lean SDK



The Lean SDK for the VoxgigSolardemo API — an entity-oriented client
for Lean 4. The API is surfaced as capitalised Entities with a small, uniform
verb set (`list`, `load`, `create`, `update`, `remove`); every operation is
driven by the embedded config through the dependency-free vendored voxgig
`Value` struct model, and runs in struct's `SIO` monad.

> Other languages, the CLI, and MCP server live alongside this one — see
> the [top-level README](../README.md).


## Install
This package is not yet published to [Reservoir](https://reservoir.lean-lang.org).
Install it from the GitHub release tag (`lean/vX.Y.Z`, see
[Tags](https://github.com/voxgig-sdk/voxgig-solardemo-sdk/tags)) or from a source checkout. The runtime is
dependency-free (only the Lean 4 prelude + Std; the HTTP transport shells out
to `curl`), so a plain Lake build is all that is needed:

```bash
cd lean && lake build
```

Run the offline struct-corpus test (no server needed) and the live entity
tests (point them at a server with `SDK_TEST_BASE`):

```bash
lake exe corpus omnismoke
lake exe corpus structcorpus
SDK_TEST_BASE=http://localhost:8901 lake exe runner
```


## Set up with a coding agent

To add this SDK to a project with a coding agent, paste this prompt into
the agent in that project:

```text
Add the Solar System API SDK for Lean to this project.
Install it from the release tag at https://github.com/voxgig-sdk/voxgig-solardemo-sdk/tags. Its test client is its test-mode constructor, as its README shows.
Write one test that builds the test client, which answers from an
in-memory mock with no network or credentials, calls one entity
operation and checks the result. Entity operations return their result
as a plain value, not an entity instance. Run the test until it passes.
Then show me how to build the live client.
```


## Tutorial: your first API call

This tutorial walks through creating a client, listing entities, and loading a specific record.

Construct a client with `Sdk.newSdk` and call an entity op. Everything runs
in struct's `SIO` monad, so wrap your calls and `.run` them on a fresh `mkCtx`:

```lean
import SdkClient

open VoxgigStruct

def main : IO Unit := do
  let ctx ← mkCtx
  (do
    let sdk ← Sdk.newSdk (← emptyMap)
    let result ← Moon.list sdk (← emptyMap) (← emptyMap)
    IO.println s!"result: {← stringify result}"
  ).run ctx
```


## Error handling

Entity operations throw an `IO.userError` on failure, so wrap them in
`try` / `catch`:

```lean
import SdkClient

open VoxgigStruct

def main : IO Unit := do
  let ctx ← mkCtx
  (do
    let sdk ← Sdk.newSdk (← emptyMap)
    try
      let result ← Planet.list sdk (← emptyMap) (← emptyMap)
      IO.println s!"result: {← stringify result}"
    catch err =>
      IO.eprintln s!"list failed: {err}"
  ).run ctx
```

With `throw` set to `false` in the control map the operation returns
instead, and the map's `err` holds the error:

```lean
    let ctrl ← newMap #[("throw", .bool false)]
    let _ ← Planet.list sdk (← emptyMap) ctrl
    let err ← getprop ctrl (.str "err") .noval
    if !(isNullish err) then
      IO.eprintln s!"list failed: {← stringify err}"
```


## How-to guides

**Handle a missing record.** A `load` that finds nothing yields a
non-map value, so match on it:

```lean
match (← Moon.load sdk m (← emptyMap)) with
| .map _ => IO.println "found"
| _ => IO.println "not found"
```

**Run a long-lived program.** Each operation releases what it made, but
a result it returns stays on the heap after you drop it. Run each unit of work
in a scope of your own that returns a scalar, and keep what you need as Lean
data:

```lean
for id in ids do
  let _ ← scope (do
    match (← Moon.load sdk (← newMap #[("id", .str id)]) (← emptyMap)) with
    | .map _ => IO.println s!"{id} found"
    | _ => IO.println s!"{id} not found"
    pure .noval)
```

Build `sdk` before the loop, outside every scope.

**Test without a server.** `Sdk.testSdk0` takes seed data (the shape of the
generated test data) and answers operations from an in-memory store, so entity
behaviour can be exercised offline:

```lean
let seed ← SdkJson.jsonRead (← IO.FS.readFile "../.sdk/test/entity/moon/MoonTestData.json")
let sdk ← Sdk.testSdk0 seed
```


## Reference

Every value crossing the SDK boundary — options, request payloads,
responses and results — is a vendored voxgig `Value` (see `VoxgigStruct.lean`):
a JSON-shaped, heap-backed node. Operations run in struct's `SIO` monad
(`ReaderT Ctx IO`), so a single `mkCtx` is threaded through a run:

```lean
let ctx ← mkCtx
(do
  let sdk ← Sdk.newSdk (← emptyMap)
  ...
).run ctx
```

Build values with `newMap` / `newList`, read them with `getprop` / `getpath`,
and render them with `stringify` (debug) or `jsonify` (strict JSON).

### Client options

`Sdk.newSdk` takes its options as a `Value` map:

| Option | Type | Description |
| --- | --- | --- |
| `client.id` | `String` | The client id an OAuth2 token exchange sends. |
| `client.scope` | `String` | The scope an OAuth2 token exchange asks for. |
| `client.secret` | `String` | The client secret an OAuth2 token exchange sends. |
| `refresh` | `String` | The refresh token an OAuth2 token exchange sends. |
| `base` | `String` | The base URL every request path is joined to. |
| `path.prefix` | `String` | A path added before every request path. |
| `path.suffix` | `String` | A path added after every request path. |
| `headers` | `Value` | Headers sent with every request, keyed by header name. |
| `params` | `Value` | Defaults for the path and query parameters an operation declares, keyed by the model's name or the API's: used where the call gives none. A parameter no operation declares is never sent. |
| `test.active` | `Value` | Whether the client is in test mode, answered by the test feature's mock transport. |
| `allow.method` | `Value` | The HTTP methods the client may send. |
| `allow.op` | `Value` | The operations the client may call, each an operation key such as `load` or `<entity>.<op>`. |
| `clean.active` | `Value` | Whether the client masks credentials in everything it emits. |
| `clean.hint` | `Value` | How many trailing characters of a masked value stay visible. |
| `clean.keys` | `Value` | Field names whose values are masked, matched by containment ignoring case, `-` and `_`. |
| `clean.mask` | `String` | The text that replaces a masked value. |
| `clean.min` | `Value` | The length of the shortest value the client registers for masking. |
| `clean.values` | `Value` | Further values to mask wherever they appear. |
| `feature` | `Value` | Settings per feature, keyed by feature name. Each feature lists its own options. |

A dotted name is a key inside a map, so `client.id` is the `id` key of `client`.

`Sdk.options client` returns a copy of the options the client resolved: a
write to the copy changes nothing.


## Entities

### Moon

Operations are in the `Moon` namespace; each takes the client first
and per-call options last.

| Op | Call |
| --- | --- |
| `list` | `Moon.list sdk match (← emptyMap)` |
| `load` | `Moon.load sdk match (← emptyMap)` |
| `create` | `Moon.create sdk data (← emptyMap)` |
| `update` | `Moon.update sdk match data (← emptyMap)` |
| `remove` | `Moon.remove sdk match (← emptyMap)` |

### Planet

Operations are in the `Planet` namespace; each takes the client first
and per-call options last.

| Op | Call |
| --- | --- |
| `list` | `Planet.list sdk match (← emptyMap)` |
| `load` | `Planet.load sdk match (← emptyMap)` |
| `create` | `Planet.create sdk data (← emptyMap)` |
| `update` | `Planet.update sdk match data (← emptyMap)` |
| `remove` | `Planet.remove sdk match (← emptyMap)` |

## Features

This SDK ships 9 optional features.
Each is **inactive until you switch it on**, so an SDK you have not
configured behaves exactly as if none of them existed, with no measurable overhead.

Activate a feature by name in the `feature` client option:

| Feature | What it does |
|---|---|
| [`debug`](#debug) | Debug capture |
| [`idempotency`](#idempotency) | Idempotency |
| [`metrics`](#metrics) | Metrics |
| [`paging`](#paging) | Paging |
| [`ratelimit`](#ratelimit) | Rate limiting |
| [`retry`](#retry) | Retry |
| [`secrets`](#secrets) | Secrets |
| [`test`](#test) | Test transport |
| [`timeout`](#timeout) | Timeout |

Each feature's options are listed below.
A dotted name is a key inside a block, so `param.cursor` is the
`cursor` key of `param`.

> **`ratelimit`, `retry`, `secrets`, `timeout` wrap the transport**, so each one wraps
> whatever is already installed. This SDK composes them in a fixed catalog
> order, not the order you activate them in, and takes `feature` as a map.

### debug

Debug capture.

| Option | Default |
|---|---|
| `active` | `false` |
| `max` | `100` |
| `redact` | `['authorization', 'cookie', 'set-cookie', 'api-key', 'apikey', 'x-api-key', 'idempotency-key']` |
| `trace` | `false` |

| Option | Type |
|---|---|
| `now` | function |
| `sink` | function |

Set `feature.debug.active` to enable it, then override any of the options above.

### idempotency

Idempotency.

| Option | Default |
|---|---|
| `active` | `false` |
| `header` | `'Idempotency-Key'` |
| `methods` | `['POST', 'PUT', 'PATCH', 'DELETE']` |
| `ops` | `['create', 'update', 'remove']` |

| Option | Type |
|---|---|
| `keygen` | function |

Set `feature.idempotency.active` to enable it, then override any of the options above.

### metrics

Metrics.

| Option | Default |
|---|---|
| `active` | `false` |

| Option | Type |
|---|---|
| `now` | function |
| `sink` | function |

Set `feature.metrics.active` to enable it, then override any of the options above.

### paging

Paging.

| Option | Default |
|---|---|
| `active` | `false` |
| `next` | `'auto'` |
| `ops` | `['list']` |
| `param.cursor` | `'cursor'` |
| `param.limit` | `'limit'` |
| `param.page` | `'page'` |
| `start` | `1` |
| `variable.after` | `'after'` |
| `variable.first` | `'first'` |

| Option | Type |
|---|---|
| `limit` | number |

Set `feature.paging.active` to enable it, then override any of the options above.

### ratelimit

Rate limiting.

| Option | Default |
|---|---|
| `active` | `false` |
| `rate` | `5` |

| Option | Type |
|---|---|
| `burst` | number |
| `now` | function |
| `sleep` | function |

Set `feature.ratelimit.active` to enable it, then override any of the options above.

`ratelimit` wraps the transport, so its position among the other
transport features decides what it sees. A feature activated later wraps one
activated earlier.

### retry

Retry.

| Option | Default |
|---|---|
| `active` | `false` |
| `count` | `2` |
| `delay.max` | `2000` |
| `delay.min` | `50` |
| `factor` | `2` |
| `statuses` | `[408, 425, 429, 500, 502, 503, 504]` |

| Option | Type |
|---|---|
| `jitter` | boolean |
| `sleep` | function |

Set `feature.retry.active` to enable it, then override any of the options above.

`retry` wraps the transport, so its position among the other
transport features decides what it sees. A feature activated later wraps one
activated earlier.

### secrets

Secrets.

| Option | Default |
|---|---|
| `active` | `false` |
| `cache` | `true` |
| `exchange.active` | `false` |
| `exchange.grant` | `'refresh_token'` |
| `exchange.method` | `'POST'` |
| `exchange.path` | `'auth/token'` |
| `exchange.redirect` | `'refuse'` |
| `exchange.request` | `'refresh_token'` |
| `exchange.response` | `'access_token'` |
| `exchange.retries` | `1` |
| `exchange.statuses` | `[401]` |
| `exchange.url` | `''` |
| `name` | `''` |
| `providers` | `[]` |

Set `feature.secrets.active` to enable it, then override any of the options above.

`secrets` wraps the transport, so its position among the other
transport features decides what it sees. A feature activated later wraps one
activated earlier.

### test

Test transport.

| Option | Default |
|---|---|
| `active` | `false` |

| Option | Type |
|---|---|
| `binary` | map |
| `entity` | map |
| `net.body` | map |
| `net.error.times` | number |
| `net.fail.status` | number |
| `net.fail.times` | number |
| `net.latency.max` | number |
| `net.latency.min` | number |
| `net.offline` | boolean |
| `net.sleep` | function |

Set `feature.test.active` to enable it, then override any of the options above.

### timeout

Timeout.

| Option | Default |
|---|---|
| `active` | `false` |
| `ms` | `30000` |

| Option | Type |
|---|---|
| `now` | function |
| `timer.clear` | function |
| `timer.set` | function |

Set `feature.timeout.active` to enable it, then override any of the options above.

`timeout` wraps the transport, so its position among the other
transport features decides what it sees. A feature activated later wraps one
activated earlier.


## Advanced

> The sections above cover everyday use. The material below explains the
> SDK's internals — useful when extending it with custom features, but not
> needed for normal use.

### The operation pipeline

Every entity operation follows a six-stage pipeline. Each stage fires a
feature hook before executing:

```
PrePoint → PreSpec → PreRequest → PreResponse → PreResult → PreDone
```

- **PrePoint**: Resolves which API endpoint to call based on the operation name and entity configuration.
- **PreSpec**: Builds the HTTP spec — URL, method, headers, body — from the resolved point and the caller's parameters.
- **PreRequest**: Sends the HTTP request. Features can intercept here to replace the transport.
- **PreResponse**: Parses the raw HTTP response.
- **PreResult**: Extracts the business data from the parsed response.
- **PreDone**: Final stage before returning to the caller. Entity state (match, data) is updated here.

If any stage errors, the pipeline short-circuits and the error surfaces
to the caller — see [Error handling](#error-handling) for how that looks
in this language.

### Features and hooks

Features are the extension mechanism. A feature implements hooks named
after the pipeline stages, and each hook receives the context.

The SDK ships with built-in features:

- **DebugFeature**: Debug capture
- **IdempotencyFeature**: Idempotency
- **MetricsFeature**: Metrics
- **PagingFeature**: Paging
- **RatelimitFeature**: Rate limiting
- **RetryFeature**: Retry
- **SecretsFeature**: Secrets
- **TestFeature**: Test transport
- **TimeoutFeature**: Timeout

Features are initialized in a fixed catalog order, whatever order they
were added in.

The SDK is **config-driven**: the API model is embedded as JSON in
`SdkConfig.lean` and parsed into a `Value` when a client is constructed. An
operation looks up its entity and op in that model, selects the matching
endpoint (a point whose `select.exist` keys are satisfied), builds the URL from
the point's path parts, applies the request transform, performs the call, then
applies the response transform. Because the pipeline is data-driven rather than
generated per entity, every entity and every API follow exactly the same path.

The HTTP transport shells out to `curl` via `IO.Process` — Lean 4 has no HTTP
library in its standard distribution, and this keeps the package free of Lake
dependencies.

**Memory.** Every `Value` map and list is a slot on a heap that the struct
context (`Ctx`) owns, and function values, modify functions and injections
are ids into arrays beside it. Each operation runs inside
`VoxgigStruct.scope`: when it returns, every slot and id it made is
released, apart from what its result holds and what it wrote into a node that
existed before the call. Those older nodes are the options map passed as
`ctrl` (its `err`, the `explain` record when one is asked for, and
`paging`) and the client's `track` map, where features keep their
records. A failed operation releases too: its error is Lean data, raised after
its scope has closed, and it leaves only `ctrl.err`, the explain record and
the features' records.

A released slot can be handed out again, so a handle to one is checked: using
it raises `struct: a node handle (<index> generation <n>) was used after the
scope that made it ended` (`function`, `modify function` or
`injection` in place of `node` for those kinds). Three rules follow:

- Build a client outside any scope of your own. A client built inside one
  holds nodes that scope releases, and using it afterwards raises.
- Keep nothing an operation made in Lean state past the operation: an
  `IO.Ref`, a closure or a structure field holding a `Value` handle goes
  stale when the operation returns. Copy what you need into Lean data (a
  `String`, a number), or write it into a node made before the call. The
  same holds for a function you supply: a transport passed to
  `SdkRuntime.mkClientWith`, or a feature your project defines, may keep
  strings, numbers and its own Lean data across operations, and may write
  into the client's `track` map, but may not keep a node it was handed.
- Use one `Ctx` per thread. A scope truncates the context's arrays when it
  closes, so two operations running at once on one context release each
  other's nodes.

A node that outlives a scope is never released afterwards, even once nothing
reaches it: a result you drop, or a feature record that a newer one replaced,
stays on the heap. A long-running program therefore runs each call, or each
unit of work, in a scope of its own that returns a scalar or nothing.

Some features keep records on `track` for every operation. Each record
replaces or joins the ones before it, and a replaced record's node is not
released, so with one of these on the heap grows by about this much per
operation (measured by `test/TMemory.lean` on its own small model):

| Feature | What it keeps | Slots per operation |
| --- | --- | --- |
| `log` | the last request spec and context, cleaned | the size of that record, about 35 there |
| `rbac` | the last permission decision | 1 |
| `paging` | the last paging record, also on the result and `ctrl.paging` | 1 per `list` |
| `cost` | the last priced call | 1 |
| `debug` | recent entries, capped in number | 3 |
| `audit` | recent entries, capped in number | 2 |
| `telemetry` | every span | 2 |
| `netsim` | every condition it applied | 2 |

The other features keep only counters and strings, and grow nothing.

### Entity access

The entity interface handles URL construction, parameter placement,
and response parsing automatically. Use it for the operations each
entity declares.

This SDK has no `direct` or `prepare` method: every call is an
entity operation, so a route that no entity declares is out of its
reach.


## Full Reference

See [REFERENCE.md](REFERENCE.md) for complete API reference
documentation including all method signatures, entity field schemas,
and detailed usage examples.
