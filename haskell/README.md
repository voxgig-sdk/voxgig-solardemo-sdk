# VoxgigSolardemo Haskell SDK



The Haskell SDK for the VoxgigSolardemo API — an entity-oriented client following idiomatic Haskell conventions (pure functions, explicit `IO`, and the dependency-free vendored `Value` struct model).

The SDK exposes the API as capitalised, semantic **Entities** — for example `moon sdk VNoval` — each
carrying a small, uniform set of operations (`eList`, `eLoad`, `eCreate`, `eUpdate`, `eRemove`) instead of raw URL
paths and query strings. You work with named resources and verbs, which
keeps the cognitive load low.

> Other languages, the CLI, and MCP server live alongside this one — see
> the [top-level README](../README.md).


## Install
This package is not yet published to Hackage. Install it from the GitHub
release tag (`haskell/vX.Y.Z`, see [Tags](https://github.com/voxgig-sdk/voxgig-solardemo-sdk/tags)) or from a source checkout. The
runtime has no third-party dependencies (only the GHC boot libraries:
`base`, `containers`, `array`, `text`, `time`), so the bundled Makefile drives
stock GHC with no cabal solve:

```bash
cd haskell && make test
```

The generated `voxgig-voxgig-solardemo-sdk.cabal` builds it with `cabal` or `stack`:

```bash
cd haskell && cabal build
```


## Set up with a coding agent

To add this SDK to a project with a coding agent, paste this prompt into
the agent in that project:

```text
Add the Solar System API SDK for Haskell to this project.
Install it from the release tag at https://github.com/voxgig-sdk/voxgig-solardemo-sdk/tags. Its test client is its test-mode constructor, as its README shows.
Write one test that builds the test client, which answers from an
in-memory mock with no network or credentials, calls one entity
operation and checks the result. Entity operations return the entity,
not plain data. Run the test until it passes.
Then show me how to build the live client.
```


## Tutorial: your first API call

This tutorial walks through creating a client, listing entities, and loading a specific record.

### 1. Create a client

```haskell
{-# LANGUAGE PatternSynonyms #-}
import Data.IORef (readIORef)
import qualified SdkClient as Sdk
import VoxgigStruct (Value (..), pattern Str, emptyMap, stringify)
import SdkHelpers (jo)

main :: IO ()
main = do
  sdk <- Sdk.newSdk0
```

Entity operations return the entity, whose record `eDataGet` reads, and
raise on error (via `Control.Exception.throwIO`). Wrap a call in
`Control.Exception.try` to recover from failures.

### 2. List moon records

`eList ent match ctrl` resolves to one ENTITY per record and raises on
error. Read a record with `eDataGet`.

```haskell
  ent <- Sdk.moon sdk VNoval
  match <- emptyMap
  ctrl <- emptyMap
  moonList <- Sdk.eList ent match ctrl
  mapM_ (\en -> putStrLn =<< stringify =<< Sdk.eDataGet en) moonList
```

### 3. Load a moon

Moon is nested under planet, so provide the `planet_id`.
`eLoad` resolves to the ENTITY and raises on error; `eDataGet` gives the
record.

```haskell
  moonEnt <- Sdk.moon sdk VNoval
  m <- jo [("planet_id", Str "example_planet_id"), ("id", Str "example_id")]
  ctrl2 <- emptyMap
  moon <- Sdk.eLoad moonEnt m ctrl2
  putStrLn =<< stringify =<< Sdk.eDataGet moon
```

### 4. Create, update, and remove

```haskell
  createEnt <- Sdk.moon sdk VNoval
  d <- jo [("planet_id", Str "example_planet_id"), ("diameter", VNum 1), ("id", Str "example_id"), ("kind", Str "example_kind"), ("name", Str "example_name")]
  cctrl <- emptyMap
  created <- Sdk.eCreate createEnt d cctrl
  putStrLn =<< stringify =<< Sdk.eDataGet created
```

```haskell
  updateEnt <- Sdk.moon sdk VNoval
  upd <- jo [("id", Str "example_id"), ("planet_id", Str "example_planet_id"), ("diameter", VNum 1)]
  uctrl <- emptyMap
  updated <- Sdk.eUpdate updateEnt upd uctrl
  putStrLn =<< stringify =<< Sdk.eDataGet updated
```

```haskell
  removeEnt <- Sdk.moon sdk VNoval
  rm <- jo [("id", Str "example_id"), ("planet_id", Str "example_planet_id")]
  rctrl <- emptyMap
  -- Resolves to the entity, marked as deleted; it keeps the data it held.
  removed <- Sdk.eRemove removeEnt rm rctrl
  print =<< readIORef (Sdk.eDeleted removed)
```


## Error handling

Entity operations raise on failure (via `Control.Exception.throwIO`), so
catch the exception with `Control.Exception.try`:

```haskell
{-# LANGUAGE PatternSynonyms #-}
import Control.Exception (SomeException, try)
import qualified SdkClient as Sdk
import VoxgigStruct (Value (..), pattern Str, emptyMap, stringify)
import SdkHelpers (jo)

main :: IO ()
main = do
  sdk <- Sdk.newSdk0
  ent <- Sdk.planet sdk VNoval
  arg <- emptyMap
  ctrl <- emptyMap
  got <- try (Sdk.eList ent arg ctrl)
  case got of
    Left err -> putStrLn ("list failed: " ++ show (err :: SomeException))
    Right planetList -> mapM_ (\en -> putStrLn =<< stringify =<< Sdk.eDataGet en) planetList
```

`F.direct` does **not** raise — it returns the result `Value`. Branch on
`ok`; on failure `status` holds the HTTP status (for error responses) and
`err` holds a transport error:

```haskell
{-# LANGUAGE PatternSynonyms #-}
import qualified SdkClient as Sdk
import qualified SdkFeatures as F
import VoxgigStruct (Value (..), pattern Str, stringify)
import SdkHelpers (jo, getp)

main :: IO ()
main = do
  sdk <- Sdk.newSdk0
  params <- jo [("planet_id", Str "example_id")]
  args <- jo [("path", Str "/api/planet/{planet_id}/moon"), ("method", Str "GET"), ("params", params)]
  result <- F.direct sdk args
  ok <- getp result "ok"
  case ok of
    VBool True -> pure ()
    _ -> do
      status <- stringify =<< getp result "status"
      err <- stringify =<< getp result "err"
      putStrLn ("request failed: " ++ status ++ " " ++ err)
```


## How-to guides

### Make a direct HTTP request

For endpoints not covered by entity accessors, use `direct` — it never
raises and returns a result `Value` you branch on via its `ok` field:

```haskell
{-# LANGUAGE PatternSynonyms #-}
import qualified SdkClient as Sdk
import qualified SdkFeatures as F
import VoxgigStruct (Value (..), pattern Str, stringify)
import SdkHelpers (jo, getp)

main :: IO ()
main = do
  sdk <- Sdk.newSdk0
  params <- jo [("planet_id", Str "example")]
  args <- jo [("path", Str "/api/planet/{planet_id}/moon"), ("method", Str "GET"), ("params", params)]
  result <- F.direct sdk args
  ok <- getp result "ok"
  case ok of
    VBool True -> do
      status <- getp result "status"   -- e.g. VNum 200
      body <- getp result "data"       -- the response body
      putStrLn =<< stringify status
      putStrLn =<< stringify body
    _ -> do
      -- A non-2xx response carries status + data (the error body); a
      -- transport-level failure carries err instead.
      status <- getp result "status"
      err <- getp result "err"
      putStrLn =<< stringify status
      putStrLn =<< stringify err
```

### Prepare a request without sending it

```haskell
{-# LANGUAGE PatternSynonyms #-}
import qualified SdkClient as Sdk
import qualified SdkFeatures as F
import VoxgigStruct (Value (..), pattern Str, stringify)
import SdkHelpers (jo, getp)

main :: IO ()
main = do
  sdk <- Sdk.newSdk0
  params <- jo [("planet_id", Str "example")]
  args <- jo [("path", Str "/api/planet/{planet_id}/moon"), ("method", Str "GET"), ("params", params)]
  -- prepare returns the fetch definition and raises on error.
  fetchdef <- F.prepare sdk args
  url <- getp fetchdef "url"
  method <- getp fetchdef "method"
  putStrLn =<< stringify url
  putStrLn =<< stringify method
```

### Use test mode

Create a mock client for unit testing — no server required:

```haskell
{-# LANGUAGE PatternSynonyms #-}
import qualified SdkClient as Sdk
import qualified SdkFeatures as F
import VoxgigStruct (Value (..), pattern Str, emptyMap, stringify)
import SdkHelpers (jo)

main :: IO ()
main = do
  -- The offline mock starts empty: seed the record the call reads.
  seedRecord <- jo [("id", Str "test01")]
  seedRecords <- jo [("test01", seedRecord)]
  seedEntities <- jo [("planet", seedRecords)]
  seed <- jo [("entity", seedEntities)]
  sdk <- Sdk.testSdk seed VNoval
  ent <- Sdk.planet sdk VNoval
  arg <- emptyMap
  ctrl <- emptyMap
  -- eList returns one entity per record and raises on error;
  -- eDataGet reads each mock record.
  planetList <- Sdk.eList ent arg ctrl
  mapM_ (\en -> putStrLn =<< stringify =<< Sdk.eDataGet en) planetList
```

### Use a custom fetch function

Replace the HTTP transport with your own `VFunc` under `system.fetch`:

```haskell
{-# LANGUAGE PatternSynonyms #-}
import qualified SdkClient as Sdk
import VoxgigStruct (Value (..), pattern Str)
import SdkHelpers (jo, jsonThunk)

customClient :: IO Sdk.Client
customClient = do
  let mockFetch = VFunc (\_ _ _ _ -> do
        body <- jo [("id", Str "mock01")]
        jo [("status", VNum 200), ("statusText", Str "OK"), ("json", jsonThunk body)])
  system <- jo [("fetch", mockFetch)]
  opts <- jo [("base", Str "http://localhost:8080"), ("system", system)]
  Sdk.newSdk opts
```

### Run the test suite

The generated suite runs offline, against the mock transport. This SDK
has no live tests.

```bash
cd haskell && make test
```


## Reference

### Client constructors

```haskell
{-# LANGUAGE PatternSynonyms #-}
import qualified SdkClient as Sdk
import VoxgigStruct (Value (..), pattern Str)
import SdkHelpers (jo)

makeClient :: IO Sdk.Client
makeClient = do
  opts <- jo [("base", Str "https://api.example.com")]
  Sdk.newSdk opts
```

`newSdk :: Value -> IO Client` constructs a client from an options map;
`newSdk0 :: IO Client` is the no-argument convenience form.

| Option (map key) | Type | Description |
| --- | --- | --- |
| `client.id` | `String` | The client id an OAuth2 token exchange sends. |
| `client.scope` | `String` | The scope an OAuth2 token exchange asks for. |
| `client.secret` | `String` | The client secret an OAuth2 token exchange sends. |
| `refresh` | `String` | The refresh token an OAuth2 token exchange sends. |
| `base` | `String` | The base URL every request path is joined to. |
| `path.prefix` | `String` | A path added before every request path. |
| `path.suffix` | `String` | A path added after every request path. |
| `headers` | `Value` | Headers sent with every request, keyed by header name. |
| `params` | `Value` | Default values for path and query parameters, keyed by parameter name. A value given on the call or the entity wins, and an operation never receives a parameter it does not declare. |
| `system.fetch` | `Value` | A transport function the client sends every request through, in place of its own. |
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

### Test client

```haskell
client <- Sdk.testSdk testopts sdkopts
```

`testSdk :: Value -> Value -> IO Client` constructs a test-mode client with
mock transport (`testSdk0 :: IO Client` for the no-argument form). Pass
`VNoval` for defaults.

### Client functions

| Function | Signature | Description |
| --- | --- | --- |
| `newSdk` | `Value -> IO Client` | Construct a live client from options. |
| `newSdk0` | `IO Client` | Construct a live client with defaults. |
| `testSdk` | `Value -> Value -> IO Client` | Construct a test-mode client. |
| `prepare` | `Client -> Value -> IO Value` | Build an HTTP request definition without sending. Raises on error. |
| `direct` | `Client -> Value -> IO Value` | Build and send an HTTP request. Returns a result `Value` (branch on `ok`). |
| `moon` | `Client -> Value -> IO Entity` | Create a Moon entity instance. |
| `planet` | `Client -> Value -> IO Entity` | Create a Planet entity instance. |

### Entity interface

All entities share the same record interface (fields of the `Entity` type).

| Field | Signature | Description |
| --- | --- | --- |
| `eLoad` | `Value -> Value -> IO Entity` | Load a single entity by match criteria. Resolves to the entity. Raises on error. |
| `eList` | `Value -> Value -> IO [Entity]` | List entities matching the criteria. Resolves to one entity per record. Raises on error. |
| `eCreate` | `Value -> Value -> IO Entity` | Create a new entity. Resolves to the entity. Raises on error. |
| `eUpdate` | `Value -> Value -> IO Entity` | Update an existing entity. Resolves to the entity. Raises on error. |
| `eRemove` | `Value -> Value -> IO Entity` | Remove an entity. Resolves to the entity, marked as deleted. Raises on error. |
| `eDataGet` | `IO Value` | Get entity data. |
| `eDataSet` | `Value -> IO ()` | Set entity data. |
| `eStream` | `String -> Value -> Value -> IO [Value]` | Run an op as a lazy stream of items. |
| `eMake` | `IO Entity` | Create a new instance with the same options. |
| `eName` | `String` | The entity name. |

### Result shape

Entity operations resolve to the ENTITY, not the raw record — `eList` to
one entity per record — and raise on error. The record is reached through
`eDataGet`, which returns the entity's data container. `eRemove` resolves to
the entity marked as deleted (`eDeleted`); it keeps the data it held. Wrap calls
in `Control.Exception.try` to handle failures.

The `direct` escape hatch never raises — it returns a result `Value`
you branch on via its `ok` field (read with `getp result "ok"`):

| Key | Type | Description |
| --- | --- | --- |
| `ok` | `Bool` | `True` if the HTTP status is 2xx. |
| `status` | `Int` | HTTP status code. |
| `headers` | `Value` | Response headers. |
| `data` | `Value` | Parsed JSON response body. |
| `text` | `String` | Response body as received, before parsing. |

`text` is empty when the response has no body, and absent when the body is
bytes rather than text.
On error, `ok` is `False` and `err` carries the error value.

### Entities

#### Moon

| Field | Description |
| --- | --- |
| `diameter` |  |
| `id` |  |
| `kind` |  |
| `name` |  |
| `planet_id` |  |

Operations: eList, eLoad, eCreate, eUpdate, eRemove.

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

Operations: eList, eLoad, eCreate, eUpdate, eRemove.

API path: `/api/planet`



## Entities


### Moon

Create an instance: `moon <- Sdk.moon sdk VNoval`

#### Operations

| Method | Description |
| --- | --- |
| `eList ent match ctrl` | List entities, optionally matching the given criteria. Resolves to one entity per record. |
| `eLoad ent match ctrl` | Load a single entity by match criteria. Resolves to the entity. |
| `eCreate ent data ctrl` | Create a new entity with the given data. Resolves to the entity. |
| `eUpdate ent data ctrl` | Update an existing entity. Resolves to the entity. |
| `eRemove ent match ctrl` | Remove the matching entity. Resolves to the entity, marked as deleted. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `diameter` | `Double` |  |
| `id` | `String` |  |
| `kind` | `String` |  |
| `name` | `String` |  |
| `planet_id` | `String` |  |

#### Example: Load

```haskell
  ent <- Sdk.moon sdk VNoval
  match <- jo [("id", Str "moon_id"), ("planet_id", Str "planet_id")]
  ctrl <- emptyMap
  moon <- Sdk.eLoad ent match ctrl
  -- The op resolves to the ENTITY; the record is inside it.
  moonData <- Sdk.eDataGet moon
```

#### Example: List

```haskell
  ent <- Sdk.moon sdk VNoval
  match <- emptyMap
  ctrl <- emptyMap
  -- One ENTITY per record.
  moonList <- Sdk.eList ent match ctrl
  moonDatas <- mapM Sdk.eDataGet moonList
```

#### Example: Create

```haskell
  ent <- Sdk.moon sdk VNoval
  d <- jo
    [ ("planet_id", Str "example_planet_id")   -- String
    , ("diameter", VNum 1)   -- Double
    , ("id", Str "example_id")   -- String
    , ("kind", Str "example_kind")   -- String
    , ("name", Str "example_name")   -- String
    ]
  ctrl <- emptyMap
  moon <- Sdk.eCreate ent d ctrl
  moonData <- Sdk.eDataGet moon
```


### Planet

Create an instance: `planet <- Sdk.planet sdk VNoval`

#### Operations

| Method | Description |
| --- | --- |
| `eList ent match ctrl` | List entities, optionally matching the given criteria. Resolves to one entity per record. |
| `eLoad ent match ctrl` | Load a single entity by match criteria. Resolves to the entity. |
| `eCreate ent data ctrl` | Create a new entity with the given data. Resolves to the entity. |
| `eUpdate ent data ctrl` | Update an existing entity. Resolves to the entity. |
| `eRemove ent match ctrl` | Remove the matching entity. Resolves to the entity, marked as deleted. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `diameter` | `Double` |  |
| `forbidReason` | `String` | Why the planet is forbidden, carried from the forbid action's `why`. |
| `forbidState` | `String` | Set by the forbid action, and absent until it first runs. |
| `id` | `String` |  |
| `kind` | `String` |  |
| `name` | `String` |  |
| `terraformState` | `String` | Set by the terraform action, and absent until it first runs. |

#### Example: Load

```haskell
  ent <- Sdk.planet sdk VNoval
  match <- jo [("id", Str "planet_id")]
  ctrl <- emptyMap
  planet <- Sdk.eLoad ent match ctrl
  -- The op resolves to the ENTITY; the record is inside it.
  planetData <- Sdk.eDataGet planet
```

#### Example: List

```haskell
  ent <- Sdk.planet sdk VNoval
  match <- emptyMap
  ctrl <- emptyMap
  -- One ENTITY per record.
  planetList <- Sdk.eList ent match ctrl
  planetDatas <- mapM Sdk.eDataGet planetList
```

#### Example: Create

```haskell
  ent <- Sdk.planet sdk VNoval
  d <- jo
    [ ("diameter", VNum 1)   -- Double
    , ("id", Str "example_id")   -- String
    , ("kind", Str "example_kind")   -- String
    , ("name", Str "example_name")   -- String
    ]
  ctrl <- emptyMap
  planet <- Sdk.eCreate ent d ctrl
  planetData <- Sdk.eDataGet planet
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

Features are initialized in order. Hooks fire in the order features
were added, so later features can override earlier ones.

### Data as struct Values

The Haskell SDK models every API record as the dynamic `Value` type (from
the vendored `VoxgigStruct` module) rather than bespoke Haskell records.
This mirrors the dynamic nature of the API and keeps the SDK flexible: code
that works with `Value` needs no new datatypes when the API schema changes.

Build request maps with `jo [(key, value)]` and read fields back with
`getp value "field"`; scalars are the `VStr` / `VNum` / `VBool`
constructors, and `VNoval` stands for an absent property. A `VStr` holds
`Data.Text`; the `Str` pattern takes and gives a `String`, so the
examples here write `Str "..."` under `PatternSynonyms`, and
`VStr "..."` works as well under `OverloadedStrings`.

### Module structure

```
haskell/
├── src/
│   ├── VoxgigStruct.hs   -- vendored dependency-free struct library (Value)
│   ├── Vregex.hs         -- vendored regex support
│   ├── SdkTypes.hs       -- core types (Client, Entity, Feature)
│   ├── SdkHelpers.hs     -- helper functions (jo, getp, ...)
│   ├── SdkRuntime.hs     -- the generic operation pipeline
│   ├── SdkFeatures.hs    -- built-in features + makeEntity
│   ├── SdkConfig.hs      -- generated API configuration + feature factory
│   └── SdkClient.hs      -- generated public client (newSdk, entity accessors)
├── test/                 -- test suites
├── Makefile              -- stock-GHC build/test (no third-party deps)
└── voxgig-voxgig-solardemo-sdk.cabal      -- package manifest (for Hackage)
```

The public module (`SdkClient`) exports the SDK constructors (`newSdk`,
`testSdk`) and one accessor per entity. Import `VoxgigStruct` for the
`Value` constructors and `SdkHelpers` for `jo` / `getp`.

### Entity state

Entity instances are stateful. After a successful `eList`, the entity
stores the returned data and match criteria internally.

```haskell
  ent <- Sdk.planet sdk VNoval
  arg <- emptyMap
  ctrl <- emptyMap
  _ <- Sdk.eList ent arg ctrl
  -- eDataGet ent now returns the planet data from the last eList
```

Call `eMake` to create a fresh instance with the same configuration
but no stored state.

### Direct vs entity access

The entity interface handles URL construction, parameter placement,
and response parsing automatically. Use it for the operations each
entity declares.

The `direct` method gives full control over the HTTP request. Use it
for non-standard endpoints, bulk operations, or any path not modelled
as an entity. The `prepare` method is useful for debugging — it
shows exactly what `direct` would send.


## Full Reference

See [REFERENCE.md](REFERENCE.md) for complete API reference
documentation including all method signatures, entity field schemas,
and detailed usage examples.
