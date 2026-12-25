# VoxgigSolardemo Zig SDK Reference

Complete API reference for the VoxgigSolardemo Zig SDK.


## VoxgigSolardemoSDK

### Constructor

```zig
const std = @import("std");
const sdk = @import("sdk");
const h = sdk.h;

const client = switch (sdk.VoxgigSolardemoSDK.new(options)) {
    .ok => |c| c,
    .err => |e| std.debug.panic("{s}", .{e.msg}),
};
```

Create a new SDK client instance. `options` is a `Value` map
(`h.vnull()` for none).

The keys `options` takes are listed under [Client options](#client-options).

### Static Functions

#### `test_sdk(testopts: Value, sdkopts: Value) *VoxgigSolardemoSDK`

Create a test client with mock features active. Both arguments may be
`h.vnull()`.

```zig
const client = sdk.test_sdk(h.vnull(), h.vnull());
```


### Instance Methods

#### `moon(entopts: Value) *MoonEntity`

Create a new `MoonEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `planet(entopts: Value) *PlanetEntity`

Create a new `PlanetEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `options() Value`

Return a deep copy of the current SDK options.

#### `get_utility() *Utility`

Return a copy of the SDK utility object.

#### `direct(fetchargs: Value) Value`

Make a direct HTTP request to any API endpoint. Returns a result `Value`
map with `ok`, `status`, `headers`, `data`, and `text` (or `err` on failure).
This escape hatch returns a map even on a non-2xx response — branch on
`h.get_bool(result, "ok")`.

**Parameters (`fetchargs` map keys):**

| Key | Value type | Description |
| --- | --- | --- |
| `path` | `string` | URL path with optional `{param}` placeholders. |
| `method` | `string` | HTTP method (default: `"GET"`). |
| `params` | `map` | Path parameter values. |
| `query` | `map` | Query string parameters. |
| `headers` | `map` | Request headers (merged with defaults). |
| `body` | `any` | Request body (maps are JSON-serialized). |

#### `prepare(fetchargs: Value) E!Value`

Prepare a fetch definition without sending. Returns the fetchdef (use
`catch`/`try` to handle the error union).


---

## MoonEntity

```zig
const moon = client.moon(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `diameter` | `f64` | Yes |  |
| `id` | `[]const u8` | Yes |  |
| `kind` | `[]const u8` | Yes |  |
| `name` | `[]const u8` | Yes |  |
| `planet_id` | `[]const u8` | Yes |  |

### Operations

#### `list(reqmatch: Value, ctrl: Value) EntListResult`

List entities matching the given criteria. The match must include `planet_id`. `.ok` is a slice of entities, one per record.

```zig
switch (client.moon(h.vnull()).list(h.jo(&.{.{ "planet_id", h.vstr("example") }}), h.vnull())) {
    .ok => |results| {
        for (results) |result| {
            std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

#### `load(reqmatch: Value, ctrl: Value) EntResult`

Load a single entity matching the given criteria. `.ok` carries the entity, whose record `asEntity().data(null)` reads, and `.err` the branded error.

```zig
switch (client.moon(h.vnull()).load(h.jo(&.{.{ "id", h.vstr("moon_id") }, .{ "planet_id", h.vstr("planet_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### `create(reqdata: Value, ctrl: Value) EntResult`

Create a new entity with the given data. `.ok` carries the created entity.

```zig
switch (client.moon(h.vnull()).create(h.jo(&.{
    .{ "planet_id", h.vstr("example_planet_id") }, // []const u8
    .{ "diameter", h.vnum(1) }, // f64
    .{ "id", h.vstr("example_id") }, // []const u8
    .{ "kind", h.vstr("example_kind") }, // []const u8
    .{ "name", h.vstr("example_name") }, // []const u8
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```

#### `update(reqdata: Value, ctrl: Value) EntResult`

Update an existing entity. The data must include the entity `id`. `.ok` carries the updated entity.

```zig
switch (client.moon(h.vnull()).update(h.jo(&.{
    .{ "id", h.vstr("moon_id") },
    .{ "planet_id", h.vstr("planet_id") },
    // Fields to update
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("update failed: {s}\n", .{e.msg}),
}
```

#### `remove(reqmatch: Value, ctrl: Value) EntResult`

Remove the entity matching the given criteria. `.ok` carries the entity, marked as deleted, and `.err` the branded error.

```zig
switch (client.moon(h.vnull()).remove(h.jo(&.{.{ "id", h.vstr("moon_id") }, .{ "planet_id", h.vstr("planet_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("remove failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## PlanetEntity

```zig
const planet = client.planet(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `diameter` | `f64` | Yes |  |
| `forbidReason` | `[]const u8` | No | Why the planet is forbidden, carried from the forbid action's `why`. |
| `forbidState` | `[]const u8` | No | Set by the forbid action, and absent until it first runs. |
| `id` | `[]const u8` | Yes |  |
| `kind` | `[]const u8` | Yes |  |
| `name` | `[]const u8` | Yes |  |
| `terraformState` | `[]const u8` | No | Set by the terraform action, and absent until it first runs. |

### Operations

#### `list(reqmatch: Value, ctrl: Value) EntListResult`

List entities matching the given criteria. The match is optional — pass `h.vnull()` to list all records. `.ok` is a slice of entities, one per record.

```zig
switch (client.planet(h.vnull()).list(h.vnull(), h.vnull())) {
    .ok => |results| {
        for (results) |result| {
            std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

#### `load(reqmatch: Value, ctrl: Value) EntResult`

Load a single entity matching the given criteria. `.ok` carries the entity, whose record `asEntity().data(null)` reads, and `.err` the branded error.

```zig
switch (client.planet(h.vnull()).load(h.jo(&.{.{ "id", h.vstr("planet_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### `create(reqdata: Value, ctrl: Value) EntResult`

Create a new entity with the given data. `.ok` carries the created entity.

```zig
switch (client.planet(h.vnull()).create(h.jo(&.{
    .{ "diameter", h.vnum(1) }, // f64
    .{ "id", h.vstr("example_id") }, // []const u8
    .{ "kind", h.vstr("example_kind") }, // []const u8
    .{ "name", h.vstr("example_name") }, // []const u8
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```

#### `update(reqdata: Value, ctrl: Value) EntResult`

Update an existing entity. The data must include the entity `id`. `.ok` carries the updated entity.

```zig
switch (client.planet(h.vnull()).update(h.jo(&.{
    .{ "id", h.vstr("planet_id") },
    // Fields to update
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("update failed: {s}\n", .{e.msg}),
}
```

#### `remove(reqmatch: Value, ctrl: Value) EntResult`

Remove the entity matching the given criteria. `.ok` carries the entity, marked as deleted, and `.err` the branded error.

```zig
switch (client.planet(h.vnull()).remove(h.jo(&.{.{ "id", h.vstr("planet_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("remove failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## Client options

A client takes these options when it is created. Where you leave one out, it
starts from the default shown: the SDK's own configuration where it sets one,
else the option schema's. The rows run by concern, from the credential to the
code a caller supplies, and by name within each.
A dotted name is a key inside a block, so `client.id` is the
`id` key of `client`.
A credential's default is never printed.

| Option | Type | Default | Description |
| --- | --- | --- | --- |
| `client.id` | string | none | The client id an OAuth2 token exchange sends. |
| `client.scope` | string | `''` | The scope an OAuth2 token exchange asks for. |
| `client.secret` | string | none | The client secret an OAuth2 token exchange sends. |
| `refresh` | string | none | The refresh token an OAuth2 token exchange sends. |
| `base` | string | `'http://localhost:8901'` | The base URL every request path is joined to. |
| `path.prefix` | string | `''` | A path added before every request path. |
| `path.suffix` | string | `''` | A path added after every request path. |
| `server.name` | string \| nil | none | The name of a declared server. A non-empty base URL option wins. |
| `server.variable` | map | none | Values for the variables in the base URL, keyed by variable name. |
| `headers` | map | `{content-type: 'application/json'}` | Headers sent with every request, keyed by header name. |
| `params` | map | none | Default values for path and query parameters, keyed by parameter name. A value given on the call or the entity wins, and an operation never receives a parameter it does not declare. |
| `limit.buffer` | number \| nil | none | The most bytes a response body read into memory may hold. Unset, the client allows 16 MiB. |
| `system.fetch` | any | none | A transport function the client sends every request through, in place of its own. |
| `test.active` | boolean | `false` | Whether the client is in test mode, answered by the test feature's mock transport. |
| `tls.ca` | string | `''` | A PEM certificate authority, trusted in place of the system's. |
| `tls.fingerprint` | string | `''` | The SHA-256 fingerprint of the one server certificate to trust. |
| `allow.method` | list | `['GET', 'PUT', 'POST', 'PATCH', 'DELETE', 'OPTIONS']` | The HTTP methods the client may send. |
| `allow.op` | list | `['create', 'update', 'patch', 'load', 'list', 'remove', 'command', 'direct', 'graphql']` | The operations the client may call, each an operation key such as `load` or `<entity>.<op>`. |
| `clean.active` | boolean | `true` | Whether the client masks credentials in everything it emits. |
| `clean.hint` | integer | `0` | How many trailing characters of a masked value stay visible. |
| `clean.keys` | list | `['key', 'secret', 'token', 'refresh', 'password', 'passwd', 'authorization', 'cookie', 'credential', 'signature']` | Field names whose values are masked, matched by containment ignoring case, `-` and `_`. |
| `clean.mask` | string | `'[redacted]'` | The text that replaces a masked value. |
| `clean.min` | integer | `4` | The length of the shortest value the client registers for masking. |
| `clean.values` | list | `[]` | Further values to mask wherever they appear. |
| `feature` | map | none | Settings per feature, keyed by feature name. Each feature lists its own options. |


---

## Features

| Feature | Version | Description |
| --- | --- | --- |
| `debug` | 0.0.1 | Debug capture |
| `idempotency` | 0.0.1 | Idempotency |
| `metrics` | 0.0.1 | Metrics |
| `paging` | 0.0.1 | Paging |
| `ratelimit` | 0.0.1 | Rate limiting |
| `retry` | 0.0.1 | Retry |
| `secrets` | 0.1.0 | Secrets |
| `test` | 0.0.1 | Test transport |
| `timeout` | 0.0.1 | Timeout |


Features are activated via the `feature` option:

```zig
const client = switch (sdk.VoxgigSolardemoSDK.new(h.jo(&.{
    .{ "feature", h.jo(&.{
        .{ "debug", h.jo(&.{.{ "active", h.vbool(true) }}) },
        .{ "idempotency", h.jo(&.{.{ "active", h.vbool(true) }}) },
        .{ "metrics", h.jo(&.{.{ "active", h.vbool(true) }}) },
        .{ "paging", h.jo(&.{.{ "active", h.vbool(true) }}) },
        .{ "ratelimit", h.jo(&.{.{ "active", h.vbool(true) }}) },
        .{ "retry", h.jo(&.{.{ "active", h.vbool(true) }}) },
        .{ "secrets", h.jo(&.{.{ "active", h.vbool(true) }}) },
        .{ "test", h.jo(&.{.{ "active", h.vbool(true) }}) },
        .{ "timeout", h.jo(&.{.{ "active", h.vbool(true) }}) },
    }) },
}))) {
    .ok => |c| c,
    .err => |e| std.debug.panic("{s}", .{e.msg}),
};
```


### Configuring features

Each feature is inactive until switched on, and an SDK with no feature
configured does no feature work at all.
Every option below keeps its default unless you name it.
A dotted name is a key inside a block, so `param.cursor` is the
`cursor` key of `param`.

The array form of `feature` is significant: several features wrap the
transport, and the order you list them in is the order they nest.

#### Ordering

`ratelimit`, `retry`, `secrets`, `timeout` wrap the transport. Each
wraps whatever is already installed, so **activation order is nesting order**:
a feature activated later sits OUTSIDE one activated earlier, and sees the call
first.

That decides behaviour, not just sequence: a feature that short-circuits the
call stops every feature nested inside it from
ever seeing that call.

`debug`, `idempotency`, `metrics`, `paging` attach to pipeline hooks
rather than the transport, so their order does not affect what they observe.

#### `debug`

Debug capture.

**Configuration**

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

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.debug.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Attaches to pipeline hooks, not the transport, so activation order does
  not change what it observes.
- Inactive by default: leaving it out costs nothing at runtime.

#### `idempotency`

Idempotency.

**Configuration**

| Option | Default |
|---|---|
| `active` | `false` |
| `header` | `'Idempotency-Key'` |
| `methods` | `['POST', 'PUT', 'PATCH', 'DELETE']` |
| `ops` | `['create', 'update', 'remove']` |

| Option | Type |
|---|---|
| `keygen` | function |

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.idempotency.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Attaches to pipeline hooks, not the transport, so activation order does
  not change what it observes.
- Inactive by default: leaving it out costs nothing at runtime.

#### `metrics`

Metrics.

**Configuration**

| Option | Default |
|---|---|
| `active` | `false` |

| Option | Type |
|---|---|
| `now` | function |
| `sink` | function |

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.metrics.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Attaches to pipeline hooks, not the transport, so activation order does
  not change what it observes.
- Inactive by default: leaving it out costs nothing at runtime.

#### `paging`

Paging.

**Configuration**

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

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.paging.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Attaches to pipeline hooks, not the transport, so activation order does
  not change what it observes.
- Inactive by default: leaving it out costs nothing at runtime.

#### `ratelimit`

Rate limiting.

**Configuration**

| Option | Default |
|---|---|
| `active` | `false` |
| `rate` | `5` |

| Option | Type |
|---|---|
| `burst` | number |
| `now` | function |
| `sleep` | function |

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.ratelimit.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Wraps the transport: its place in the activation order decides what it
  sees. See [Ordering](#ordering) above.
- Inactive by default: leaving it out costs nothing at runtime.

#### `retry`

Retry.

**Configuration**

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

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.retry.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Wraps the transport: its place in the activation order decides what it
  sees. See [Ordering](#ordering) above.
- Inactive by default: leaving it out costs nothing at runtime.

#### `secrets`

Secrets.

**Configuration**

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

**Usage**

Set `feature.secrets.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Wraps the transport: its place in the activation order decides what it
  sees. See [Ordering](#ordering) above.
- Also attaches to pipeline hooks.
- Inactive by default: leaving it out costs nothing at runtime.

#### `test`

Test transport.

**Configuration**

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

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.test.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Installs the BASE transport that the wrapping features wrap, so it must be
  activated before them.
- Also attaches to pipeline hooks.
- Inactive by default: leaving it out costs nothing at runtime.

#### `timeout`

Timeout.

**Configuration**

| Option | Default |
|---|---|
| `active` | `false` |
| `ms` | `30000` |

| Option | Type |
|---|---|
| `now` | function |
| `timer.clear` | function |
| `timer.set` | function |

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.timeout.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Wraps the transport: its place in the activation order decides what it
  sees. See [Ordering](#ordering) above.
- Inactive by default: leaving it out costs nothing at runtime.

