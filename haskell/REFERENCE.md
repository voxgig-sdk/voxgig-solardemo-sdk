# VoxgigSolardemo Haskell SDK Reference

Complete API reference for the VoxgigSolardemo Haskell SDK.


## Client

### Constructors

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

Construct a live SDK client.

**Functions:**

| Function | Signature | Description |
| --- | --- | --- |
| `newSdk` | `Value -> IO Client` | Construct a client from an options map. |
| `newSdk0` | `IO Client` | Construct a client with defaults. |

**Options (map keys):**

| Key | Type | Description |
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


### Test constructors

```haskell
client <- Sdk.testSdk0
```

`testSdk :: Value -> Value -> IO Client` constructs a test client with mock
features active (`testSdk0 :: IO Client` for the no-argument form). Pass
`VNoval` for defaults.


### Entity accessors

#### `moon :: Client -> Value -> IO Entity`

Construct a `Moon` entity bound to the client. Pass `VNoval` for no initial options.

#### `planet :: Client -> Value -> IO Entity`

Construct a `Planet` entity bound to the client. Pass `VNoval` for no initial options.

### HTTP escape hatches

#### `direct :: Client -> Value -> IO Value` (module `SdkFeatures`)

Make a direct HTTP request to any API endpoint. Returns a result `Value` with
`ok`, `status`, `headers`, `data`, and `text` (or `err` on failure). This
escape hatch never raises — branch on `getp result "ok"`.

**Argument (map keys):**

| Key | Type | Description |
| --- | --- | --- |
| `path` | `String` | URL path with optional `{param}` placeholders. |
| `method` | `String` | HTTP method (default: `"GET"`). |
| `params` | `Value` | Path parameter values. |
| `query` | `Value` | Query string parameters. |
| `headers` | `Value` | Request headers (merged with defaults). |
| `body` | `Value` | Request body (maps are JSON-serialized). |

#### `prepare :: Client -> Value -> IO Value` (module `SdkFeatures`)

Prepare a fetch definition without sending. Returns the `fetchdef` and raises on error.


---

## Moon

```haskell
  ent <- Sdk.moon sdk VNoval
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `diameter` | `Double` | Yes |  |
| `id` | `String` | Yes |  |
| `kind` | `String` | Yes |  |
| `name` | `String` | Yes |  |
| `planet_id` | `String` | Yes |  |

### Operations

#### `eList ent match ctrl :: IO [Entity]`

List entities matching the given criteria. The match must include `planet_id`. Resolves to one entity per record and raises on error.

```haskell
  ent <- Sdk.moon sdk VNoval
  match <- emptyMap
  ctrl <- emptyMap
  results <- Sdk.eList ent match ctrl   -- one ENTITY per record
  datas <- mapM Sdk.eDataGet results
```

#### `eLoad ent match ctrl :: IO Entity`

Load a single entity matching the given criteria. Resolves to the entity, whose record `eDataGet` reads, and raises on error.

```haskell
  ent <- Sdk.moon sdk VNoval
  match <- jo [("id", Str "moon_id"), ("planet_id", Str "planet_id")]
  ctrl <- emptyMap
  result <- Sdk.eLoad ent match ctrl
```

#### `eCreate ent data ctrl :: IO Entity`

Create a new entity with the given data. Resolves to the created entity and raises on error.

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
  result <- Sdk.eCreate ent d ctrl   -- the ENTITY
  d2 <- Sdk.eDataGet result
```

#### `eUpdate ent data ctrl :: IO Entity`

Update an existing entity. The data must include the entity `id`. Resolves to the updated entity and raises on error.

```haskell
  ent <- Sdk.moon sdk VNoval
  d <- jo
    [ ("id", Str "moon_id")
    , ("planet_id", Str "planet_id")
    ]  -- fields to update
  ctrl <- emptyMap
  result <- Sdk.eUpdate ent d ctrl   -- the ENTITY
  d2 <- Sdk.eDataGet result
```

#### `eRemove ent match ctrl :: IO Entity`

Remove the entity matching the given criteria. Resolves to the entity, marked as deleted (`eDeleted`); it keeps the data it held. Raises on error.

```haskell
  ent <- Sdk.moon sdk VNoval
  match <- jo [("id", Str "moon_id"), ("planet_id", Str "planet_id")]
  ctrl <- emptyMap
  result <- Sdk.eRemove ent match ctrl
```

### Common Fields

#### `eDataGet :: IO Value`

Get the entity data.

#### `eDataSet :: Value -> IO ()`

Set the entity data.

#### `eStream :: String -> Value -> Value -> IO [Value]`

Run an operation as a lazy stream of result items.

#### `eMake :: IO Entity`

Create a new `Moon` entity with the same options.

#### `eName :: String`

The entity name.


---

## Planet

```haskell
  ent <- Sdk.planet sdk VNoval
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `diameter` | `Double` | Yes |  |
| `forbidReason` | `String` | No | Why the planet is forbidden, carried from the forbid action's `why`. |
| `forbidState` | `String` | No | Set by the forbid action, and absent until it first runs. |
| `id` | `String` | Yes |  |
| `kind` | `String` | Yes |  |
| `name` | `String` | Yes |  |
| `terraformState` | `String` | No | Set by the terraform action, and absent until it first runs. |

### Operations

#### `eList ent match ctrl :: IO [Entity]`

List entities matching the given criteria. The match is optional — pass an empty map to list all records. Resolves to one entity per record and raises on error.

```haskell
  ent <- Sdk.planet sdk VNoval
  match <- emptyMap
  ctrl <- emptyMap
  results <- Sdk.eList ent match ctrl   -- one ENTITY per record
  datas <- mapM Sdk.eDataGet results
```

#### `eLoad ent match ctrl :: IO Entity`

Load a single entity matching the given criteria. Resolves to the entity, whose record `eDataGet` reads, and raises on error.

```haskell
  ent <- Sdk.planet sdk VNoval
  match <- jo [("id", Str "planet_id")]
  ctrl <- emptyMap
  result <- Sdk.eLoad ent match ctrl
```

#### `eCreate ent data ctrl :: IO Entity`

Create a new entity with the given data. Resolves to the created entity and raises on error.

```haskell
  ent <- Sdk.planet sdk VNoval
  d <- jo
    [ ("diameter", VNum 1)   -- Double
    , ("id", Str "example_id")   -- String
    , ("kind", Str "example_kind")   -- String
    , ("name", Str "example_name")   -- String
    ]
  ctrl <- emptyMap
  result <- Sdk.eCreate ent d ctrl   -- the ENTITY
  d2 <- Sdk.eDataGet result
```

#### `eUpdate ent data ctrl :: IO Entity`

Update an existing entity. The data must include the entity `id`. Resolves to the updated entity and raises on error.

```haskell
  ent <- Sdk.planet sdk VNoval
  d <- jo
    [ ("id", Str "planet_id")
    ]  -- fields to update
  ctrl <- emptyMap
  result <- Sdk.eUpdate ent d ctrl   -- the ENTITY
  d2 <- Sdk.eDataGet result
```

#### `eRemove ent match ctrl :: IO Entity`

Remove the entity matching the given criteria. Resolves to the entity, marked as deleted (`eDeleted`); it keeps the data it held. Raises on error.

```haskell
  ent <- Sdk.planet sdk VNoval
  match <- jo [("id", Str "planet_id")]
  ctrl <- emptyMap
  result <- Sdk.eRemove ent match ctrl
```

### Common Fields

#### `eDataGet :: IO Value`

Get the entity data.

#### `eDataSet :: Value -> IO ()`

Set the entity data.

#### `eStream :: String -> Value -> Value -> IO [Value]`

Run an operation as a lazy stream of result items.

#### `eMake :: IO Entity`

Create a new `Planet` entity with the same options.

#### `eName :: String`

The entity name.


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

```haskell
  active <- jo [("active", VBool True)]
  featureCfg <- jo
    [ ("debug", active)
    , ("idempotency", active)
    , ("metrics", active)
    , ("paging", active)
    , ("ratelimit", active)
    , ("retry", active)
    , ("secrets", active)
    , ("test", active)
    , ("timeout", active)
    ]
  opts <- jo [("feature", featureCfg)]
  client <- Sdk.newSdk opts
```

