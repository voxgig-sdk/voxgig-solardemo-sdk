# VoxgigSolardemo Zig SDK



The Zig SDK for the VoxgigSolardemo API — an entity-oriented client following idiomatic Zig conventions.

The SDK exposes the API as semantic **Entities** — for example `client.moon(h.vnull())` — each
carrying a small, uniform set of operations (`list`, `load`, `create`, `update`, `remove`) instead of raw URL
paths and query strings. You work with named resources and verbs, which
keeps the cognitive load low.

> Other languages, the CLI, and MCP server live alongside this one — see
> the [top-level README](../README.md).


## Install
Zig has no central package registry, so this package is distributed as a
git tag (`zig/vX.Y.Z`, see [Tags](https://github.com/voxgig-sdk/voxgig-solardemo-sdk/tags)). Add it to
your `build.zig.zon` dependencies, or build from a source checkout:

```bash
cd zig && zig build
```

To depend on it from another project, add the tagged archive to
`build.zig.zon`:

```zig
.dependencies = .{
    .sdk = .{
        .url = "https://github.com/voxgig-sdk/voxgig-solardemo-sdk/archive/refs/tags/zig/vX.Y.Z.tar.gz",
        // .hash = "...", // filled in by `zig fetch`
    },
},
```


### On Windows

The Makefile's `clean` and `test` recipes run Unix shell commands: on Windows, run
them from Git Bash or WSL. Its other recipes call the toolchain
directly and run from any shell, and each one names the command it runs.

## Set up with a coding agent

To add this SDK to a project with a coding agent, paste this prompt into
the agent in that project:

```text
Add the Solar System API SDK for Zig to this project.
Install it from the release tag at https://github.com/voxgig-sdk/voxgig-solardemo-sdk/tags. Its test client is `sdk.test_sdk(h.vnull(), h.vnull())`.
Write one test that builds the test client, which answers from an
in-memory mock with no network or credentials, calls one entity
operation and checks the result. Entity operations return the entity,
not plain data. Run the test until it passes.
Then show me how to build the live client.
```


## Tutorial: your first API call

This tutorial walks through creating a client, listing entities, and loading a specific record.

### 1. Create a client

```zig
const std = @import("std");
const sdk = @import("sdk");
const h = sdk.h;

const client = switch (sdk.VoxgigSolardemoSDK.new(h.vnull())) {
    .ok => |c| c,
    .err => |e| std.debug.panic("{s}", .{e.msg}),
};
```

### 2. List moon records

`list()`'s `.ok` is a slice of entities, one per record — `switch` on
it. `asEntity().data(null)` reads an entity's record.

```zig
switch (client.moon(h.vnull()).list(h.jo(&.{.{ "planet_id", h.vstr("example") }}), h.vnull())) {
    .ok => |moon_list| {
        for (moon_list) |moon| {
            std.debug.print("{s}\n", .{h.stringify(moon.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

### 3. Load a moon

Moon is nested under planet, so provide the `planet_id`.
`load()`'s `.ok` carries the entity; `asEntity().data(null)` reads its
record.

```zig
switch (client.moon(h.vnull()).load(h.jo(&.{.{ "planet_id", h.vstr("example_planet_id") }, .{ "id", h.vstr("example_id") }}), h.vnull())) {
    .ok => |moon| std.debug.print("{s}\n", .{h.stringify(moon.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

### 4. Create, update, and remove

```zig
// Create — .ok carries the created entity
switch (client.moon(h.vnull()).create(h.jo(&.{.{ "planet_id", h.vstr("example_planet_id") }, .{ "diameter", h.vnum(1) }, .{ "id", h.vstr("example_id") }, .{ "kind", h.vstr("example_kind") }, .{ "name", h.vstr("example_name") }}), h.vnull())) {
    .ok => |created| std.debug.print("{s}\n", .{h.stringify(created.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}

// Update
switch (client.moon(h.vnull()).update(h.jo(&.{.{ "id", h.vstr("example_id") }, .{ "planet_id", h.vstr("example_planet_id") }, .{ "diameter", h.vnum(1) }}), h.vnull())) {
    .ok => |updated| std.debug.print("{s}\n", .{h.stringify(updated.asEntity().data(null))}),
    .err => |e| std.debug.print("update failed: {s}\n", .{e.msg}),
}

// Remove
switch (client.moon(h.vnull()).remove(h.jo(&.{.{ "id", h.vstr("example_id") }, .{ "planet_id", h.vstr("example_planet_id") }}), h.vnull())) {
    .ok => std.debug.print("removed\n", .{}),
    .err => |e| std.debug.print("remove failed: {s}\n", .{e.msg}),
}
```


## Error handling

Entity operations return a union of `.ok` and `.err`, so `switch` on the result:

```zig
switch (client.planet(h.vnull()).list(h.vnull(), h.vnull())) {
    .ok => |planet_list| {
        for (planet_list) |planet| {
            std.debug.print("{s}\n", .{h.stringify(planet.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

`direct()` does **not** fail on an error response — it
returns the result map. Branch on `ok`; on failure `status` holds the HTTP
status (for error responses) and `err` holds a transport error:

```zig
const result = client.direct(h.jo(&.{
    .{ "path", h.vstr("/api/planet/{planet_id}/moon") },
    .{ "method", h.vstr("GET") },
    .{ "params", h.jo(&.{.{ "planet_id", h.vstr("example_id") }}) },
}));

if (!(h.get_bool(result, "ok") orelse false)) {
    std.debug.print("request failed: {d} {s}\n", .{
        h.to_int(h.getp(result, "status")), h.stringify(h.getp(result, "err")),
    });
}
```


## How-to guides

### Make a direct HTTP request

For endpoints not covered by entity methods:

```zig
const result = client.direct(h.jo(&.{
    .{ "path", h.vstr("/api/planet/{planet_id}/moon") },
    .{ "method", h.vstr("GET") },
    .{ "params", h.jo(&.{.{ "planet_id", h.vstr("example") }}) },
}));

if (h.get_bool(result, "ok") orelse false) {
    std.debug.print("{d}\n", .{h.to_int(h.getp(result, "status"))}); // 200
    std.debug.print("{s}\n", .{h.stringify(h.getp(result, "data"))}); // response body
} else {
    // A non-2xx response carries status + data (the error body); a
    // transport-level failure carries err instead. Only one is present.
    std.debug.print("{s}\n", .{h.get_str(result, "err") orelse ""});
}
```

### Prepare a request without sending it

```zig
// prepare() returns the fetch definition (an error union — use `catch`/`try`).
const fetchdef = client.prepare(h.jo(&.{
    .{ "path", h.vstr("/api/planet/{planet_id}/moon") },
    .{ "method", h.vstr("GET") },
    .{ "params", h.jo(&.{.{ "planet_id", h.vstr("example") }}) },
})) catch unreachable;

std.debug.print("{s}\n", .{h.get_str(fetchdef, "url") orelse ""});
std.debug.print("{s}\n", .{h.get_str(fetchdef, "method") orelse ""});
std.debug.print("{s}\n", .{h.stringify(h.getp(fetchdef, "headers"))});
```

### Use test mode

Create a mock client for unit testing — no server required:

```zig
const client = sdk.test_sdk(h.vnull(), h.vnull());

// list's .ok is one entity per mock record, .err the error.
switch (client.planet(h.vnull()).list(h.vnull(), h.vnull())) {
    .ok => |planet_list| {
        for (planet_list) |planet| {
            std.debug.print("{s}\n", .{h.stringify(planet.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

### Point at a different server

Override the base URL to reach a local or staging server:

```zig
const client = switch (sdk.VoxgigSolardemoSDK.new(h.jo(&.{
    .{ "base", h.vstr("http://localhost:8080") },
}))) {
    .ok => |c| c,
    .err => |e| std.debug.panic("{s}", .{e.msg}),
};
```

### Run the test suite

The generated suite runs offline, against the mock transport. This SDK
has no live tests.

```bash
cd zig && zig build test
```


## Reference

### VoxgigSolardemoSDK

```zig
const std = @import("std");
const sdk = @import("sdk");
const h = sdk.h;

const client = switch (sdk.VoxgigSolardemoSDK.new(options)) {
    .ok => |c| c,
    .err => |e| std.debug.panic("{s}", .{e.msg}),
};
```

Creates a new SDK client. `options` is a `Value` map (`h.vnull()` for
none) carrying any of the following keys:

| Option | Value type | Description |
| --- | --- | --- |
| `client.id` | string | The client id an OAuth2 token exchange sends. |
| `client.scope` | string | The scope an OAuth2 token exchange asks for. |
| `client.secret` | string | The client secret an OAuth2 token exchange sends. |
| `refresh` | string | The refresh token an OAuth2 token exchange sends. |
| `base` | string | The base URL every request path is joined to. |
| `path.prefix` | string | A path added before every request path. |
| `path.suffix` | string | A path added after every request path. |
| `server.name` | string \| nil | The name of a declared server. A non-empty base URL option wins. |
| `server.variable` | map | Values for the variables in the base URL, keyed by variable name. |
| `headers` | map | Headers sent with every request, keyed by header name. |
| `params` | map | Default values for path and query parameters, keyed by parameter name. A value given on the call or the entity wins, and an operation never receives a parameter it does not declare. |
| `limit.buffer` | number \| nil | The most bytes a response body read into memory may hold. Unset, the client allows 16 MiB. |
| `system.fetch` | any | A transport function the client sends every request through, in place of its own. |
| `test.active` | boolean | Whether the client is in test mode, answered by the test feature's mock transport. |
| `tls.ca` | string | A PEM certificate authority, trusted in place of the system's. |
| `tls.fingerprint` | string | The SHA-256 fingerprint of the one server certificate to trust. |
| `allow.method` | list | The HTTP methods the client may send. |
| `allow.op` | list | The operations the client may call, each an operation key such as `load` or `<entity>.<op>`. |
| `clean.active` | boolean | Whether the client masks credentials in everything it emits. |
| `clean.hint` | integer | How many trailing characters of a masked value stay visible. |
| `clean.keys` | list | Field names whose values are masked, matched by containment ignoring case, `-` and `_`. |
| `clean.mask` | string | The text that replaces a masked value. |
| `clean.min` | integer | The length of the shortest value the client registers for masking. |
| `clean.values` | list | Further values to mask wherever they appear. |
| `feature` | map | Settings per feature, keyed by feature name. Each feature lists its own options. |

### test_sdk

```zig
const client = sdk.test_sdk(testopts, sdkopts);
```

Creates a test-mode client with mock transport. Both arguments may be
`h.vnull()`.

### VoxgigSolardemoSDK methods

| Method | Signature | Description |
| --- | --- | --- |
| `options` | `() Value` | Deep copy of the current SDK options. |
| `get_utility` | `() *Utility` | Copy of the SDK utility object. |
| `prepare` | `(fetchargs: Value) E!Value` | Build an HTTP request definition without sending. |
| `direct` | `(fetchargs: Value) Value` | Build and send an HTTP request. Returns a result map (branch on `ok`). |
| `moon` | `(entopts: Value) *MoonEntity` | Create a Moon entity instance. |
| `planet` | `(entopts: Value) *PlanetEntity` | Create a Planet entity instance. |

### Entity interface

All entities share the same interface.

| Method | Signature | Description |
| --- | --- | --- |
| `load` | `(reqmatch: Value, ctrl: Value) EntResult` | Load a single entity by match criteria. |
| `list` | `(reqmatch: Value, ctrl: Value) EntListResult` | List entities matching the criteria (`.ok` is a slice of entities, one per record). |
| `create` | `(reqdata: Value, ctrl: Value) EntResult` | Create a new entity. |
| `update` | `(reqdata: Value, ctrl: Value) EntResult` | Update an existing entity. |
| `remove` | `(reqmatch: Value, ctrl: Value) EntResult` | Remove an entity, which is returned marked as deleted. |
| `stream` | `(action: []const u8, args: Value, callopts: Value) StreamResult` | Run an op through the pipeline: `.ok` with its result items, or `.err` with the error that failed it. |
| `data` | `(args: ?Value) Value` | Get entity data (pass a map to set). |
| `matchv` | `(args: ?Value) Value` | Get entity match criteria (pass a map to set). |
| `get_name` | `() []const u8` | Return the entity name. |

### Result shape

Entity operations return a result union — `switch` on it: `.ok` carries
the entity (`EntResult`), or for `list` a slice of entities, one per record
(`EntListResult`), and `asEntity().data(null)` reads an entity's record;
`.err` carries the branded error pointer.

The `direct()` escape hatch returns a result `Value` map directly (no
error union) — even on a non-2xx response — that you branch on via
`h.get_bool(result, "ok")`:

| Key | Type | Description |
| --- | --- | --- |
| `ok` | `bool` | `true` if the HTTP status is 2xx. |
| `status` | `number` | HTTP status code. |
| `headers` | `map` | Response headers. |
| `data` | `any` | Parsed JSON response body. |
| `text` | `string` | Response body as received, before parsing. |

`text` is empty when the response has no body, and absent when the body is
bytes rather than text or the client is in test mode.
On error, `ok` is `false` and `err` carries the error message.

### Entities

#### Moon

| Field | Description |
| --- | --- |
| `diameter` |  |
| `id` |  |
| `kind` |  |
| `name` |  |
| `planet_id` |  |

Operations: list, load, create, update, remove.

API path: `/api/planet/{planet_id}/moon`

#### Planet

| Field | Description |
| --- | --- |
| `diameter` |  |
| `forbidReason` | Why the planet is forbidden, carried from the forbid action's `why`. |
| `forbidState` | Set by the forbid action, and absent until it first runs. |
| `id` |  |
| `kind` |  |
| `name` |  |
| `terraformState` | Set by the terraform action, and absent until it first runs. |

Operations: list, load, create, update, remove.

API path: `/api/planet`



## Entities


### Moon

Create an instance: `const moon = client.moon(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. |
| `create(reqdata, ctrl)` | Create a new entity with the given data. |
| `update(reqdata, ctrl)` | Update an existing entity. |
| `remove(reqmatch, ctrl)` | Remove the matching entity. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity (for `list`, a slice of entities, one per record), whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `diameter` | `f64` |  |
| `id` | `[]const u8` |  |
| `kind` | `[]const u8` |  |
| `name` | `[]const u8` |  |
| `planet_id` | `[]const u8` |  |

#### Example: Load

```zig
switch (client.moon(h.vnull()).load(h.jo(&.{.{ "id", h.vstr("moon_id") }, .{ "planet_id", h.vstr("planet_id") }}), h.vnull())) {
    .ok => |moon| std.debug.print("{s}\n", .{h.stringify(moon.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### Example: List

```zig
switch (client.moon(h.vnull()).list(h.jo(&.{.{ "planet_id", h.vstr("example") }}), h.vnull())) {
    .ok => |moon_list| {
        for (moon_list) |moon| {
            std.debug.print("{s}\n", .{h.stringify(moon.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

#### Example: Create

```zig
switch (client.moon(h.vnull()).create(h.jo(&.{
    .{ "planet_id", h.vstr("example_planet_id") }, // []const u8
    .{ "diameter", h.vnum(1) }, // f64
    .{ "id", h.vstr("example_id") }, // []const u8
    .{ "kind", h.vstr("example_kind") }, // []const u8
    .{ "name", h.vstr("example_name") }, // []const u8
}), h.vnull())) {
    .ok => |moon| std.debug.print("{s}\n", .{h.stringify(moon.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```


### Planet

Create an instance: `const planet = client.planet(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. |
| `create(reqdata, ctrl)` | Create a new entity with the given data. |
| `update(reqdata, ctrl)` | Update an existing entity. |
| `remove(reqmatch, ctrl)` | Remove the matching entity. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity (for `list`, a slice of entities, one per record), whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `diameter` | `f64` |  |
| `forbidReason` | `[]const u8` | Why the planet is forbidden, carried from the forbid action's `why`. |
| `forbidState` | `[]const u8` | Set by the forbid action, and absent until it first runs. |
| `id` | `[]const u8` |  |
| `kind` | `[]const u8` |  |
| `name` | `[]const u8` |  |
| `terraformState` | `[]const u8` | Set by the terraform action, and absent until it first runs. |

#### Example: Load

```zig
switch (client.planet(h.vnull()).load(h.jo(&.{.{ "id", h.vstr("planet_id") }}), h.vnull())) {
    .ok => |planet| std.debug.print("{s}\n", .{h.stringify(planet.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### Example: List

```zig
switch (client.planet(h.vnull()).list(h.vnull(), h.vnull())) {
    .ok => |planet_list| {
        for (planet_list) |planet| {
            std.debug.print("{s}\n", .{h.stringify(planet.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

#### Example: Create

```zig
switch (client.planet(h.vnull()).create(h.jo(&.{
    .{ "diameter", h.vnum(1) }, // f64
    .{ "id", h.vstr("example_id") }, // []const u8
    .{ "kind", h.vstr("example_kind") }, // []const u8
    .{ "name", h.vstr("example_name") }, // []const u8
}), h.vnull())) {
    .ok => |planet| std.debug.print("{s}\n", .{h.stringify(planet.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```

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

> **Order matters for `ratelimit`, `retry`, `secrets`, `timeout`.** These wrap the
> transport, so each one wraps whatever is already installed: the order you
> activate them in IS the nesting order. Activating them as an ordered list
> rather than a map is what fixes that order.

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

Features are the extension mechanism. A feature is a `Feature` whose
`dispatch` function receives each pipeline stage's name and the context.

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

Features are initialized in order. Hooks fire in the order features
were added, so later features can override earlier ones.

### Data as `Value`

The Zig SDK uses a single dynamic `Value` type throughout rather than a
typed struct per entity. `Value` is the vendored voxgig struct port's
`JsonValue` (a JSON-shaped tagged union: `.string`, `.integer`,
`.float`, `.bool`, `.array`, `.object`, `.null`). This mirrors the
dynamic nature of the API and keeps the SDK flexible — no code generation is
needed when the API schema changes.

Build request maps with the `h.jo` / `h.ja` helpers and read fields back
with `h.getp` (or the typed `h.get_str` / `h.get_bool` / `h.to_int`
accessors); use `h.to_map` to safely coerce a value to a map.

### Module structure

```
zig/
├── root.zig                     -- Module root (re-exports the public surface)
├── build.zig                    -- Build + test wiring
├── core/                        -- Pipeline types, config, client (sdk.zig)
├── entity/                      -- Per-entity clients (one file each)
├── feature/                     -- Feature implementations
├── utility/                     -- Utilities + the vendored voxgig struct port
└── test/                        -- Test suites
```

The public API is re-exported from `root.zig`, so `@import("sdk")` reaches
the SDK client, `Value`, and the `h` (helpers) namespace directly. Import
entity or utility modules only when needed.

### Entity state

Entity instances are stateful. After a successful `list`, the entity
stores the returned data and match criteria internally.

```zig
const planet = client.planet(h.vnull());
switch (planet.list(h.vnull(), h.vnull())) {
    .ok => {},
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}

// planet.asEntity().data(null) now returns the planet data from the last list
// planet.asEntity().matchv(null) returns the last match criteria
```

Call `asEntity().makeEnt()` to create a fresh instance with the same configuration
but no stored state.

### Direct vs entity access

The entity interface handles URL construction, parameter placement,
and response parsing automatically. Use it for the operations each
entity declares.

`direct()` gives full control over the HTTP request. Use it for
non-standard endpoints, bulk operations, or any path not modelled as
an entity. `prepare()` builds the request without sending it — useful
for debugging or custom transport.


## Full Reference

See [REFERENCE.md](REFERENCE.md) for complete API reference
documentation including all method signatures, entity field schemas,
and detailed usage examples.
