# VoxgigSolardemo Elixir SDK



The Elixir SDK for the VoxgigSolardemo API — an entity-oriented client
following idiomatic, functional Elixir conventions.

The SDK exposes the API as semantic **Entities** — for example `VoxgigSolardemo.moon(sdk)` — each
carrying a small, uniform set of operations (`list`, `load`, `create`, `update`, `remove`) instead of raw URL
paths and query strings. You work with named resources and verbs, which
keeps the cognitive load low.

> Other languages, the CLI, and MCP server live alongside this one — see
> the [top-level README](../README.md).


## Install
This package is not yet published to Hex. Install it from
the GitHub release tag (`elixir/vX.Y.Z`, see [Tags](https://github.com/voxgig-sdk/voxgig-solardemo-sdk/tags))
by adding a git dependency to your `mix.exs`:

```elixir
def deps do
  [
    {:voxgig_solardemo, git: "https://github.com/voxgig-sdk/voxgig-solardemo-sdk.git", tag: "elixir/vX.Y.Z"}
  ]
end
```

Or from a local source checkout:

```elixir
def deps do
  [
    {:voxgig_solardemo, path: "../voxgig-solardemo-sdk/elixir"}
  ]
end
```

Then run `mix deps.get`.


### On Windows

The Makefile's `clean` recipe runs Unix shell commands: on Windows, run
it from Git Bash or WSL. Its other recipes call the toolchain
directly and run from any shell, and each one names the command it runs.

## Set up with a coding agent

To add this SDK to a project with a coding agent, paste this prompt into
the agent in that project:

```text
Add the Solar System API SDK for Elixir to this project.
Install it from the release tag at https://github.com/voxgig-sdk/voxgig-solardemo-sdk/tags. Its test client is `VoxgigSolardemo.test()`.
Write one test that builds the test client, which answers from an
in-memory mock with no network or credentials, calls one entity
operation and checks the result. Entity operations return the entity,
not plain data. Run the test until it passes.
Then show me how to build the live client.
```


## Tutorial: your first API call

This tutorial walks through creating a client, listing entities, and loading a specific record.

### 1. Create a client

```elixir
alias VoxgigSolardemo.Helpers, as: H

sdk = VoxgigSolardemo.new()
```

### 2. List moon records

`list/2` returns a `Voxgig.Struct` list of entities, one per record, and
raises on error; `Voxgig.Struct.getelem/2` reads an item, and `data_get/1`
an entity's record.

```elixir
try do
  moon = VoxgigSolardemo.moon(sdk)
  moon_list = VoxgigSolardemo.Entity.Moon.list(moon, VoxgigSolardemo.Helpers.deep(%{"planet_id" => "example"}))
  for i <- 0..(Voxgig.Struct.size(moon_list) - 1)//1 do
    IO.puts(Voxgig.Struct.jsonify(VoxgigSolardemo.Entity.Moon.data_get(Voxgig.Struct.getelem(moon_list, i))))
  end
rescue
  err -> IO.puts("list failed: " <> inspect(err))
end
```

### 3. Load a moon

Moon is nested under planet, so provide the `planet_id`.
`load/2` returns the entity and raises on error; `data_get/1` reads its
record.

```elixir
try do
  moon = VoxgigSolardemo.moon(sdk)
  moon = VoxgigSolardemo.Entity.Moon.load(moon, H.deep(%{"planet_id" => "example_planet_id", "id" => "example_id"}))
  IO.puts(Voxgig.Struct.jsonify(VoxgigSolardemo.Entity.Moon.data_get(moon)))
rescue
  err -> IO.puts("load failed: " <> inspect(err))
end
```

### 4. Create, update, and remove

```elixir
moon = VoxgigSolardemo.moon(sdk)

# Create — returns the created entity
created = VoxgigSolardemo.Entity.Moon.create(moon, H.deep(%{"planet_id" => "example_planet_id", "diameter" => 1, "id" => "example_id", "kind" => "example_kind", "name" => "example_name"}))

# Update
VoxgigSolardemo.Entity.Moon.update(moon, H.deep(%{"id" => Voxgig.Struct.getprop(VoxgigSolardemo.Entity.Moon.data_get(created), "id"), "planet_id" => "example_planet_id", "diameter" => 1}))

# Remove
VoxgigSolardemo.Entity.Moon.remove(moon, H.deep(%{"id" => Voxgig.Struct.getprop(VoxgigSolardemo.Entity.Moon.data_get(created), "id"), "planet_id" => "example_planet_id"}))
```


## Error handling

Entity operations raise on failure, so wrap them in `try` / `rescue`:

```elixir
try do
  planet = VoxgigSolardemo.planet(sdk)
  planet_list = VoxgigSolardemo.Entity.Planet.list(planet)
  for i <- 0..(Voxgig.Struct.size(planet_list) - 1)//1 do
    IO.puts(Voxgig.Struct.jsonify(VoxgigSolardemo.Entity.Planet.data_get(Voxgig.Struct.getelem(planet_list, i))))
  end
rescue
  err -> IO.puts("list failed: " <> inspect(err))
end
```

`direct/2` does **not** raise — it
returns a result node. Branch on `ok`; on failure `status` holds the HTTP
status (for error responses) and `err` holds a transport error:

```elixir
result = VoxgigSolardemo.direct(sdk, VoxgigSolardemo.Helpers.deep(%{
  "path" => "/api/planet/{planet_id}/moon",
  "method" => "GET",
  "params" => %{"planet_id" => "example_id"}
}))

unless Voxgig.Struct.getprop(result, "ok") do
  IO.puts("request failed: " <> inspect(Voxgig.Struct.getprop(result, "status")) <>
    " " <> inspect(Voxgig.Struct.getprop(result, "err")))
end
```


## How-to guides

### Make a direct HTTP request

For endpoints not covered by entity operations. `direct/2` never raises —
it returns a result node you branch on with `Voxgig.Struct.getprop/2`:

```elixir
alias Voxgig.Struct, as: S
alias VoxgigSolardemo.Helpers, as: H

result = VoxgigSolardemo.direct(sdk, H.deep(%{
  "path" => "/api/planet/{planet_id}/moon",
  "method" => "GET",
  "params" => %{"planet_id" => "example"}
}))

if S.getprop(result, "ok") do
  IO.inspect(S.getprop(result, "status"))  # 200
  IO.inspect(S.getprop(result, "data"))    # response body
else
  # A non-2xx response carries status + data (the error body); a
  # transport-level failure carries err instead.
  IO.inspect(S.getprop(result, "err"))
end
```

### Prepare a request without sending it

```elixir
alias VoxgigSolardemo.Helpers, as: H

# prepare/2 returns the fetch definition and raises on error.
fetchdef = VoxgigSolardemo.prepare(sdk, H.deep(%{
  "path" => "/api/planet/{planet_id}/moon",
  "method" => "GET",
  "params" => %{"planet_id" => "example"}
}))

IO.inspect(Voxgig.Struct.getprop(fetchdef, "url"))
IO.inspect(Voxgig.Struct.getprop(fetchdef, "method"))
```

### Use test mode

Create a mock client for unit testing — no server required:

```elixir
alias VoxgigSolardemo.Helpers, as: H

sdk = VoxgigSolardemo.test()

# Entity ops return the entity, and list one per record (raise on error).
planet = VoxgigSolardemo.planet(sdk)
planet_list = VoxgigSolardemo.Entity.Planet.list(planet, H.deep(%{}))
for i <- 0..(Voxgig.Struct.size(planet_list) - 1)//1 do
  IO.puts(Voxgig.Struct.jsonify(VoxgigSolardemo.Entity.Planet.data_get(Voxgig.Struct.getelem(planet_list, i))))
end
```

### Use a custom fetch function

Replace the HTTP transport with your own function. It receives `(url,
fetchdef)` and returns a `{response, error}` tuple:

```elixir
alias Voxgig.Struct, as: S
alias VoxgigSolardemo.Helpers, as: H

mock_fetch = fn _url, _fetchdef ->
  response = H.deep(%{
    "status" => 200,
    "statusText" => "OK",
    "headers" => %{},
    "json" => fn -> %{"id" => "mock01"} end
  })
  {response, nil}
end

sdk = VoxgigSolardemo.new(H.deep(%{
  "base" => "http://localhost:8080",
  "system" => %{"fetch" => mock_fetch}
}))
```

### Run the test suite

The generated suite runs offline, against the mock transport. This SDK
has no live tests.

```bash
cd elixir && mix test
```


## Reference

### VoxgigSolardemo

```elixir
sdk = VoxgigSolardemo.new(options)
```

Creates a new SDK client. `options` is a struct value node — build one from a
native map with `VoxgigSolardemo.Helpers.deep/1`.

| Option | Type | Description |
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
| `extend` | list \| nil | Feature instances to add to the client, beside those its options switch on. |
| `feature` | map | Settings per feature, keyed by feature name. Each feature lists its own options. |
| `utility` | map | Utilities to use in place of the client's own, keyed by utility name. |

### test

```elixir
sdk = VoxgigSolardemo.test(testopts, sdkopts)
```

Creates a test-mode client with mock transport. Both arguments may be `nil`.

### VoxgigSolardemo functions

| Function | Signature | Description |
| --- | --- | --- |
| `options` | `(client) :: map()` | Deep copy of current SDK options. |
| `get_utility` | `(client) :: map()` | The SDK utility node. |
| `prepare` | `(client, fetchargs) :: map()` | Build an HTTP request definition without sending. Raises on error. |
| `direct` | `(client, fetchargs) :: map()` | Build and send an HTTP request. Returns a result node (branch on `ok`). |
| `moon` | `(client, entopts \\ nil) :: entity` | Create a Moon entity handle. |
| `planet` | `(client, entopts \\ nil) :: entity` | Create a Planet entity handle. |

### Entity interface

Every entity's `VoxgigSolardemo.Entity.<Name>` module shares the same interface.

| Function | Signature | Description |
| --- | --- | --- |
| `load` | `(entity, reqmatch, ctrl \\ nil) :: entity` | Load a single entity by match criteria, and return it. Raises on error. |
| `list` | `(entity, reqmatch \\ nil, ctrl \\ nil) :: list()` | List entities matching the criteria, one per record. Raises on error. |
| `create` | `(entity, reqdata, ctrl \\ nil) :: entity` | Create a new entity, and return it. Raises on error. |
| `update` | `(entity, reqdata, ctrl \\ nil) :: entity` | Update an existing entity, and return it. Raises on error. |
| `remove` | `(entity, reqmatch \\ nil, ctrl \\ nil) :: entity` | Remove an entity, and return it marked as deleted. Raises on error. |
| `data_get` | `(entity) :: map()` | Get entity data. |
| `data_set` | `(entity, data)` | Set entity data. |
| `match_get` | `(entity) :: map()` | Get entity match criteria. |
| `match_set` | `(entity, match)` | Set entity match criteria. |
| `make` | `(entity) :: entity` | Create a new handle with the same options. |
| `get_name` | `(entity) :: String.t()` | Return the entity name. |

### Result shape

Entity operations return the entity, and `list` a list of entities, one per
record; an entity module's `data_get/1` reads an entity's record. They raise
a `VoxgigSolardemo.Error` on failure, so wrap calls in `try`/`rescue` to handle
errors.

The `direct/2` escape hatch never raises — it returns a result node you
branch on via `Voxgig.Struct.getprop(result, "ok")`:

| Key | Type | Description |
| --- | --- | --- |
| `ok` | `boolean()` | `true` if the HTTP status is 2xx. |
| `status` | `integer()` | HTTP status code. |
| `headers` | `map()` | Response headers. |
| `data` | `any()` | Parsed JSON response body. |
| `text` | `String.t()` | Response body as received, before parsing. |

`text` is empty when the response has no body, and absent when the body is
bytes rather than text or the client is in test mode.
On error, `ok` is `false` and `err` carries the error value.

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

Every operation lives on the entity's `VoxgigSolardemo.Entity.<Name>` module and
takes an entity handle built from the client:


### Moon

Create a handle: `moon = VoxgigSolardemo.moon(sdk)`

#### Operations

| Method | Description |
| --- | --- |
| `list(entity)` | List entities, optionally matching the given criteria. |
| `load(entity, match)` | Load a single entity by match criteria. |
| `create(entity, data)` | Create a new entity with the given data. |
| `update(entity, data)` | Update an existing entity. |
| `remove(entity, match)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `diameter` | `float()` |  |
| `id` | `String.t()` |  |
| `kind` | `String.t()` |  |
| `name` | `String.t()` |  |
| `planet_id` | `String.t()` |  |

#### Example: Load

```elixir
moon = VoxgigSolardemo.moon(sdk)
moon = VoxgigSolardemo.Entity.Moon.load(moon, VoxgigSolardemo.Helpers.deep(%{"id" => "moon_id", "planet_id" => "planet_id"}))
```

#### Example: List

```elixir
moon = VoxgigSolardemo.moon(sdk)
moon_list = VoxgigSolardemo.Entity.Moon.list(moon, VoxgigSolardemo.Helpers.deep(%{"planet_id" => "example"}))
```

#### Example: Create

```elixir
moon = VoxgigSolardemo.moon(sdk)
moon = VoxgigSolardemo.Entity.Moon.create(moon, VoxgigSolardemo.Helpers.deep(%{
  "planet_id" => "example_planet_id",  # String.t()
  "diameter" => 1,  # float()
  "id" => "example_id",  # String.t()
  "kind" => "example_kind",  # String.t()
  "name" => "example_name",  # String.t()
}))
```


### Planet

Create a handle: `planet = VoxgigSolardemo.planet(sdk)`

#### Operations

| Method | Description |
| --- | --- |
| `list(entity)` | List entities, optionally matching the given criteria. |
| `load(entity, match)` | Load a single entity by match criteria. |
| `create(entity, data)` | Create a new entity with the given data. |
| `update(entity, data)` | Update an existing entity. |
| `remove(entity, match)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `diameter` | `float()` |  |
| `forbidReason` | `String.t()` | Why the planet is forbidden, carried from the forbid action's `why`. |
| `forbidState` | `String.t()` | Set by the forbid action, and absent until it first runs. |
| `id` | `String.t()` |  |
| `kind` | `String.t()` |  |
| `name` | `String.t()` |  |
| `terraformState` | `String.t()` | Set by the terraform action, and absent until it first runs. |

#### Example: Load

```elixir
planet = VoxgigSolardemo.planet(sdk)
planet = VoxgigSolardemo.Entity.Planet.load(planet, VoxgigSolardemo.Helpers.deep(%{"id" => "planet_id"}))
```

#### Example: List

```elixir
planet = VoxgigSolardemo.planet(sdk)
planet_list = VoxgigSolardemo.Entity.Planet.list(planet)
```

#### Example: Create

```elixir
planet = VoxgigSolardemo.planet(sdk)
planet = VoxgigSolardemo.Entity.Planet.create(planet, VoxgigSolardemo.Helpers.deep(%{
  "diameter" => 1,  # float()
  "id" => "example_id",  # String.t()
  "kind" => "example_kind",  # String.t()
  "name" => "example_name",  # String.t()
}))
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

Features are the extension mechanism. A feature is a struct value node
carrying a closure for each hook it implements, keyed by pipeline stage
name (e.g. `PrePoint`). Each closure receives the context.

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

### Data as struct value nodes

The Elixir SDK models every runtime object — clients, contexts, results and
record data — as reference-stable struct value nodes from the vendored
`Voxgig.Struct` library rather than as compile-time structs. This mirrors
the dynamic nature of the API and lets a feature hook mutate a shared node
that every later pipeline stage observes — the immutable-Elixir way to honour
the shared-mutable hook contract.

Build inputs from native Elixir maps with `VoxgigSolardemo.Helpers.deep/1`,
and read fields off a record, which an entity's `data_get/1` returns, with
`Voxgig.Struct.getprop/2`.

### Memory: struct scopes

Struct nodes are rows in an ETS table, and nothing collects them. Every
operation, `direct/2`, `prepare/2` and an entity's `stream` therefore runs in a
struct scope (`Voxgig.Struct.scope/1`): when the call returns, the rows it
made are freed, except those its result reaches and those it wrote into a
node that outlives the call, such as the client, an entity or a feature's
records.

The rows a result reaches stay while the program runs. A long-running
program wraps each unit of work in `Voxgig.Struct.scope/1` and returns plain
Elixir data from it, such as a string, a number or the text of
`Voxgig.Struct.jsonify/1`; the scope then frees every row the work made.

- Build a client inside a scope only when that scope returns the client, or
  build it outside every scope. A client a scope does not return is freed
  with the scope.
- Pass a node through `Voxgig.Struct.keep/1` before you put it anywhere
  outside the heap: the process dictionary, an Agent, `:persistent_term`,
  or a message to a process that outlives the scope. `keep/1` makes the
  node and everything it reaches permanent.
- What the SDK hands a callback you supply is freed when the call ends:
  the fetch definition `system.fetch` receives, the arguments of a function in the `utility` option, the context a feature's hooks receive and the counters the `metrics` sink receives. A node stored outside the heap without `keep/1` is gone
  by the time you read it, and the read raises `ArgumentError` with
  "3rd argument: not a list" from `Voxgig.Struct.getprop/2`. Keep the
  node, or copy out plain data, such as the text of
  `Voxgig.Struct.jsonify/1`. What `debug` hands a sink is also in its records, so it outlives the call.
- A value replaced in a node that outlives the call stays in the heap,
  because a caller may still hold it. An entity reused across calls keeps each call's old match and data. The record-keeping feature `debug` adds one or two rows on every call. The `max` option of `debug` bounds the buffer, not the heap, since an evicted entry stays. Where what a client keeps need
  not outlive the work, build the client inside the scope that does the work,
  and both are freed together.

### Module structure

```
elixir/
├── lib/
│   ├── voxgig_solardemo.ex                 -- Main SDK module (entity factories)
│   ├── config.ex                 -- Resolved configuration
│   ├── schema.ex                 -- Generated option + entity specs
│   ├── features.ex               -- Feature factory
│   ├── pipeline.ex               -- Operation pipeline
│   └── voxgig_solardemo/
│       ├── context.ex            -- Operation context
│       ├── entity_base.ex        -- Shared entity behaviour
│       ├── error.ex              -- SDK error type
│       ├── feature.ex            -- Feature implementations
│       ├── helpers.ex            -- Value helpers (deep/1, ...)
│       ├── json.ex               -- JSON encode/decode
│       └── utility.ex            -- Utility functions
│   └── entity/                   -- Per-entity modules
├── mix.exs                       -- Package manifest
└── test/                         -- ExUnit suites
```

The main module `VoxgigSolardemo` exposes the SDK constructors and one entity
factory function per entity. Call an operation on the matching
`VoxgigSolardemo.Entity.<Name>` module.

### Entity state

Entity instances are stateful. After a successful `list`, the entity
stores the returned data and match criteria internally.

```elixir
planet = VoxgigSolardemo.planet(sdk)
VoxgigSolardemo.Entity.Planet.list(planet)

# VoxgigSolardemo.Entity.Planet.data_get(planet) now returns the planet data from the last list
# VoxgigSolardemo.Entity.Planet.match_get(planet) returns the last match criteria
```

Call `make/1` to create a fresh instance with the same configuration
but no stored state.

### Direct vs entity access

The entity interface handles URL construction, parameter placement,
and response parsing automatically. Use it for the operations each
entity declares.

`direct/2` gives full control over the HTTP request. Use it for
non-standard endpoints, bulk operations, or any path not modelled as
an entity. `prepare/2` builds the request without sending it — useful
for debugging or custom transport.


## Full Reference

See [REFERENCE.md](REFERENCE.md) for complete API reference
documentation including all method signatures, entity field schemas,
and detailed usage examples.
