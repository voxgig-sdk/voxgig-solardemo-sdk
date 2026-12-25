# VoxgigSolardemo Elixir SDK Reference

Complete API reference for the VoxgigSolardemo Elixir SDK.


## VoxgigSolardemo

### Constructor

```elixir
sdk = VoxgigSolardemo.new(options)
```

Create a new SDK client. `options` is a struct value node — build one from a
native map with `VoxgigSolardemo.Helpers.deep/1`.

The keys `options` takes are listed under [Client options](#client-options).

### Constructors

#### `VoxgigSolardemo.test(testopts \\ nil, sdkopts \\ nil)`

Create a test client with mock features active. Both arguments may be `nil`.

```elixir
sdk = VoxgigSolardemo.test()
```


### Functions

#### `VoxgigSolardemo.moon(client, entopts \\ nil)`

Create a `VoxgigSolardemo.Entity.Moon` handle.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `VoxgigSolardemo.planet(client, entopts \\ nil)`

Create a `VoxgigSolardemo.Entity.Planet` handle.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `options(client) :: map()`

Return a deep copy of the current SDK options.

#### `get_utility(client) :: map()`

Return the SDK utility node.

#### `direct(client, fetchargs) :: map()`

Make a direct HTTP request to any API endpoint. Returns a result node with
`ok`, `status`, `headers`, `data`, and `text` (or `err` on failure). This escape
hatch never raises — branch on `Voxgig.Struct.getprop(result, "ok")`.

**fetchargs keys:**

| Key | Type | Description |
| --- | --- | --- |
| `path` | `String.t()` | URL path with optional `{param}` placeholders. |
| `method` | `String.t()` | HTTP method (default: `"GET"`). |
| `params` | `map()` | Path parameter values. |
| `query` | `map()` | Query string parameters. |
| `headers` | `map()` | Request headers (merged with defaults). |
| `body` | `any()` | Request body (maps are JSON-serialized). |

#### `prepare(client, fetchargs) :: map()`

Prepare a fetch definition without sending. Returns the `fetchdef` and raises
on error.


---

## VoxgigSolardemo.Entity.Moon

```elixir
moon = VoxgigSolardemo.moon(sdk)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `diameter` | `float()` | Yes |  |
| `id` | `String.t()` | Yes |  |
| `kind` | `String.t()` | Yes |  |
| `name` | `String.t()` | Yes |  |
| `planet_id` | `String.t()` | Yes |  |

### Operations

#### `list(entity, reqmatch \\ nil, ctrl \\ nil) :: list()`

List entities matching the given criteria. The match must include `planet_id`. Returns a list of entities, one per record, and raises on error.

```elixir
moon_list = VoxgigSolardemo.Entity.Moon.list(moon, VoxgigSolardemo.Helpers.deep(%{"planet_id" => "example"}))
```

#### `load(entity, reqmatch, ctrl \\ nil) :: entity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get/1` reads, and raises on error.

```elixir
moon = VoxgigSolardemo.Entity.Moon.load(moon, VoxgigSolardemo.Helpers.deep(%{"id" => "moon_id", "planet_id" => "planet_id"}))
```

#### `create(entity, reqdata, ctrl \\ nil) :: entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```elixir
moon = VoxgigSolardemo.Entity.Moon.create(moon, VoxgigSolardemo.Helpers.deep(%{
  "planet_id" => "example_planet_id",  # String.t()
  "diameter" => 1,  # float()
  "id" => "example_id",  # String.t()
  "kind" => "example_kind",  # String.t()
  "name" => "example_name",  # String.t()
}))
```

#### `update(entity, reqdata, ctrl \\ nil) :: entity`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```elixir
moon = VoxgigSolardemo.Entity.Moon.update(moon, VoxgigSolardemo.Helpers.deep(%{
  "id" => "moon_id",
  "planet_id" => "planet_id",
  # Fields to update
}))
```

#### `remove(entity, reqmatch, ctrl \\ nil) :: entity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```elixir
moon = VoxgigSolardemo.Entity.Moon.remove(moon, VoxgigSolardemo.Helpers.deep(%{"id" => "moon_id", "planet_id" => "planet_id"}))
```

### Common Functions

#### `data_get(entity) :: map()`

Get the entity data.

#### `data_set(entity, data)`

Set the entity data.

#### `match_get(entity) :: map()`

Get the entity match criteria.

#### `match_set(entity, match)`

Set the entity match criteria.

#### `make(entity) :: entity`

Create a new `VoxgigSolardemo.Entity.Moon` handle with the same options.

#### `get_name(entity) :: String.t()`

Return the entity name.


---

## VoxgigSolardemo.Entity.Planet

```elixir
planet = VoxgigSolardemo.planet(sdk)
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `diameter` | `float()` | Yes |  |
| `forbidReason` | `String.t()` | No | Why the planet is forbidden, carried from the forbid action's `why`. |
| `forbidState` | `String.t()` | No | Set by the forbid action, and absent until it first runs. |
| `id` | `String.t()` | Yes |  |
| `kind` | `String.t()` | Yes |  |
| `name` | `String.t()` | Yes |  |
| `terraformState` | `String.t()` | No | Set by the terraform action, and absent until it first runs. |

### Operations

#### `list(entity, reqmatch \\ nil, ctrl \\ nil) :: list()`

List entities matching the given criteria. The match is optional — call `list(entity)` to list all records. Returns a list of entities, one per record, and raises on error.

```elixir
planet_list = VoxgigSolardemo.Entity.Planet.list(planet)
```

#### `load(entity, reqmatch, ctrl \\ nil) :: entity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get/1` reads, and raises on error.

```elixir
planet = VoxgigSolardemo.Entity.Planet.load(planet, VoxgigSolardemo.Helpers.deep(%{"id" => "planet_id"}))
```

#### `create(entity, reqdata, ctrl \\ nil) :: entity`

Create a new entity with the given data. Returns the created entity and raises on error.

```elixir
planet = VoxgigSolardemo.Entity.Planet.create(planet, VoxgigSolardemo.Helpers.deep(%{
  "diameter" => 1,  # float()
  "id" => "example_id",  # String.t()
  "kind" => "example_kind",  # String.t()
  "name" => "example_name",  # String.t()
}))
```

#### `update(entity, reqdata, ctrl \\ nil) :: entity`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```elixir
planet = VoxgigSolardemo.Entity.Planet.update(planet, VoxgigSolardemo.Helpers.deep(%{
  "id" => "planet_id",
  # Fields to update
}))
```

#### `remove(entity, reqmatch, ctrl \\ nil) :: entity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```elixir
planet = VoxgigSolardemo.Entity.Planet.remove(planet, VoxgigSolardemo.Helpers.deep(%{"id" => "planet_id"}))
```

### Common Functions

#### `data_get(entity) :: map()`

Get the entity data.

#### `data_set(entity, data)`

Set the entity data.

#### `match_get(entity) :: map()`

Get the entity match criteria.

#### `match_set(entity, match)`

Set the entity match criteria.

#### `make(entity) :: entity`

Create a new `VoxgigSolardemo.Entity.Planet` handle with the same options.

#### `get_name(entity) :: String.t()`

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
| `extend` | list \| nil | none | Feature instances to add to the client, beside those its options switch on. |
| `feature` | map | none | Settings per feature, keyed by feature name. Each feature lists its own options. |
| `utility` | map | none | Utilities to use in place of the client's own, keyed by utility name. |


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

```elixir
sdk = VoxgigSolardemo.new(VoxgigSolardemo.Helpers.deep(%{
  "feature" => %{
    "debug" => %{"active" => true},
    "idempotency" => %{"active" => true},
    "metrics" => %{"active" => true},
    "paging" => %{"active" => true},
    "ratelimit" => %{"active" => true},
    "retry" => %{"active" => true},
    "secrets" => %{"active" => true},
    "test" => %{"active" => true},
    "timeout" => %{"active" => true},
  }
}))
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

