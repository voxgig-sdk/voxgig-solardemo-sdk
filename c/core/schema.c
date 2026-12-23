// VoxgigSolardemo SDK: generated schemas. Do not edit.
//
// Built from the model: `main.kit.optspec` and each feature's
// `config.options` for the option spec; the option records for the option
// table; entity `fields{}.type` for the entity specs.

#include "api.h"

static const char OPTSPEC_DATA[] =
  "{\"allow\":{\"method\":[\"`$CHILD`\",\"`$STRING`\"],\"op\":[\"`$CHILD`\",\"`$STRING`\"]},\"auth\":{\"active\":true,\"name\":\"\",\"prefix\":\"\",\"scheme\":\"\"},\"base\":\"http://localhost:8000\",\"clean\":{\"active\":true,\"hint\":\"`$INTEGER`\",\"keys\":[\"`$CHILD`\",\"`$STRING`\"],\"mask\":\"[redacted]\",\"min\":\"`$INTEGER`\",\"values\":[\"`$CHILD`\",\"`$STRING`\"]},\"client\":{\"id\":\"\",\"scope\":\"\",\"secret\":\"\"},\"extend\":[\"`$NOF`\",{\"min\":1},\"`$LIST`\",\"`$NIL`\"],\"headers\":{\"`$CHILD`\":\"`$STRING`\"},\"limit\":{\"buffer\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"]},\"params\":{\"`$CHILD`\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",\"`$NUMBER`\"]},\"path\":{\"prefix\":\"\",\"suffix\":\"\"},\"refresh\":\"\",\"server\":{\"name\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",\"`$NIL`\"],\"variable\":{\"`$CHILD`\":\"\"}},\"system\":{\"fetch\":\"`$ANY`\",\"nonce\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",\"`$NIL`\"],\"now\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"]},\"test\":{\"active\":false},\"tls\":{\"ca\":\"\",\"fingerprint\":\"\"},\"utility\":{},\"feature\":{\"`$CHILD`\":{\"`$OPEN`\":true,\"active\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"]},\"debug\":[\"`$NOF`\",{\"min\":1},{\"active\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"max\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"],\"redact\":[\"`$NOF`\",{\"min\":1},\"`$LIST`\",\"`$NIL`\"],\"trace\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"now\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$NIL`\"],\"sink\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$NIL`\"]},\"`$NIL`\"],\"idempotency\":[\"`$NOF`\",{\"min\":1},{\"active\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"header\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",[\"`$EXACT`\",\"\"],\"`$NIL`\"],\"methods\":[\"`$NOF`\",{\"min\":1},\"`$LIST`\",\"`$NIL`\"],\"ops\":[\"`$NOF`\",{\"min\":1},\"`$LIST`\",\"`$NIL`\"],\"keygen\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$NIL`\"]},\"`$NIL`\"],\"metrics\":[\"`$NOF`\",{\"min\":1},{\"active\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"now\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$NIL`\"],\"sink\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$NIL`\"]},\"`$NIL`\"],\"paging\":[\"`$NOF`\",{\"min\":1},{\"active\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"variable\":[\"`$NOF`\",{\"min\":1},{\"after\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",[\"`$EXACT`"
  "\",\"\"],\"`$NIL`\"],\"first\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",[\"`$EXACT`\",\"\"],\"`$NIL`\"]},\"`$NIL`\"],\"param\":[\"`$NOF`\",{\"min\":1},{\"cursor\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",[\"`$EXACT`\",\"\"],\"`$NIL`\"],\"limit\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",[\"`$EXACT`\",\"\"],\"`$NIL`\"],\"page\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",[\"`$EXACT`\",\"\"],\"`$NIL`\"]},\"`$NIL`\"],\"next\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",[\"`$EXACT`\",\"\"],\"`$NIL`\"],\"start\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"],\"limit\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"],\"ops\":[\"`$NOF`\",{\"min\":1},\"`$LIST`\",\"`$NIL`\"]},\"`$NIL`\"],\"ratelimit\":[\"`$NOF`\",{\"min\":1},{\"active\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"rate\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"],\"burst\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"],\"now\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$NIL`\"],\"sleep\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$NIL`\"]},\"`$NIL`\"],\"retry\":[\"`$NOF`\",{\"min\":1},{\"active\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"factor\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"],\"delay\":[\"`$NOF`\",{\"min\":1},{\"max\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"],\"min\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"]},\"`$NIL`\"],\"count\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"],\"statuses\":[\"`$NOF`\",{\"min\":1},\"`$LIST`\",\"`$NIL`\"],\"jitter\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"sleep\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$NIL`\"]},\"`$NIL`\"],\"secrets\":[\"`$NOF`\",{\"min\":1},{\"active\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"cache\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"exchange\":[\"`$NOF`\",{\"min\":1},{\"active\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"grant\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",[\"`$EXACT`\",\"\"],\"`$NIL`\"],\"method\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",[\"`$EXACT`\",\"\"],\"`$NIL`\"],\"path\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",[\"`$EXACT`\",\"\"],\"`$NIL`\"],\"redirect\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",[\"`$EXACT`\",\"\"],\"`$NIL`\"],\"request\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",[\"`$EXACT`\",\"\"],\"`$NIL`\"],\"response\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",[\"`$EXACT`\",\"\"],\"`$NIL`\"],\"retries\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`"
  "$NIL`\"],\"statuses\":[\"`$NOF`\",{\"min\":1},\"`$LIST`\",\"`$NIL`\"],\"url\":[\"`$NOF`\",{\"min\":1},[\"`$EXACT`\",\"\"],[\"`$LIKE`\",\"^[Hh][Tt][Tt][Pp][Ss]?://[^/?#]\"],\"`$NIL`\",\"`$NIL`\"]},\"`$NIL`\"],\"name\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",[\"`$EXACT`\",\"\"],\"`$NIL`\"],\"providers\":[\"`$NOF`\",{\"min\":1},\"`$LIST`\",\"`$NIL`\"]},\"`$NIL`\"],\"test\":[\"`$NOF`\",{\"min\":1},{\"active\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"binary\":[\"`$NOF`\",{\"min\":1},\"`$MAP`\",\"`$NIL`\"],\"entity\":[\"`$NOF`\",{\"min\":1},\"`$MAP`\",\"`$NIL`\"],\"net\":[\"`$NOF`\",{\"min\":1},{\"body\":[\"`$NOF`\",{\"min\":1},\"`$MAP`\",\"`$NIL`\"],\"error\":[\"`$NOF`\",{\"min\":1},{\"times\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"]},\"`$NIL`\"],\"fail\":[\"`$NOF`\",{\"min\":1},{\"status\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"],\"times\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"]},\"`$NIL`\"],\"latency\":[\"`$NOF`\",{\"min\":1},{\"max\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"],\"min\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"]},\"`$NIL`\"],\"offline\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"sleep\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$NIL`\"]},\"`$NIL`\"]},\"`$NIL`\"],\"timeout\":[\"`$NOF`\",{\"min\":1},{\"active\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"ms\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"],\"timer\":[\"`$NOF`\",{\"min\":1},{\"clear\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$NIL`\"],\"set\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$NIL`\"]},\"`$NIL`\"],\"now\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$NIL`\"]},\"`$NIL`\"]}}";

static const char ENTITYSPEC_DATA[] =
  "{}";

static const char* const WAS_17[] = { "feature.secrets.exchange.clientid", NULL };
static const char* const WAS_18[] = { "feature.secrets.exchange.scope", NULL };
static const char* const WAS_19[] = { "feature.secrets.exchange.clientsecret", NULL };
static const char* const WAS_27[] = { "feature.debug.onEntry", NULL };
static const char* const WAS_41[] = { "feature.paging.cursorParam", NULL };
static const char* const WAS_42[] = { "feature.paging.limitParam", NULL };
static const char* const WAS_43[] = { "feature.paging.pageParam", NULL };
static const char* const WAS_44[] = { "feature.paging.startPage", NULL };
static const char* const WAS_45[] = { "feature.paging.afterVar", NULL };
static const char* const WAS_46[] = { "feature.paging.firstVar", NULL };
static const char* const WAS_53[] = { "feature.retry.retries", NULL };
static const char* const WAS_54[] = { "feature.retry.maxDelay", NULL };
static const char* const WAS_55[] = { "feature.retry.minDelay", NULL };
static const char* const WAS_78[] = { "feature.test.net.errorTimes", NULL };
static const char* const WAS_79[] = { "feature.test.net.failStatus", NULL };
static const char* const WAS_80[] = { "feature.test.net.failTimes", NULL };
static const char* const WAS_88[] = { "feature.timeout.clearTimer", NULL };
static const char* const WAS_89[] = { "feature.timeout.setTimer", NULL };
static const char* const WAS_91[] = { "apikey", NULL };
static const char* const WAS_92[] = { "secret", NULL };
static const char* const WAS_93[] = { "maxBuffer", NULL };
static const char* const WAS_95[] = { "secret", NULL };
static const char* const WAS_96[] = { "prefix", NULL };
static const char* const WAS_97[] = { "suffix", NULL };
static const char* const WAS_98[] = { "feature.secrets.exchange.refresh", NULL };
static const char* const WAS_108[] = { "apikey", NULL };
static const char* const WAS_109[] = { "apikey", NULL };
static const OptionEarlier EARLIER_0 = { "allow.method", "string", "option_retyped", "is a list now: pass ['GET', 'POST'] in place of 'GET,POST'" };
static const OptionEarlier EARLIER_1 = { "allow.op", "string", "option_retyped", "is a list now: pass ['load', 'list'] in place of 'load,list'" };
static const OptionEarlier EARLIER_3 = { "auth", "null", "option_retyped", "is a map now: pass { active: false } in place of null" };
static const OptionEarlier EARLIER_12 = { "clean.hint", "string", "option_retyped", "is an integer now: pass 2 in place of '2'" };
static const OptionEarlier EARLIER_13 = { "clean.keys", "string", "option_retyped", "is a list now: pass ['key', 'secret'] in place of 'key,secret'" };
static const OptionEarlier EARLIER_15 = { "clean.min", "string", "option_retyped", "is an integer now: pass 4 in place of '4'" };
static const OptionEarlier EARLIER_16 = { "clean.values", "string", "option_retyped", "is a list now: pass ['one', 'two'] in place of 'one,two'" };
static const OptionEarlier EARLIER_82 = { "feature.test.net.latency", "number", "option_retyped", "is a map now: pass { min: 20, max: 20 } in place of 20" };
static const OptionEarlier EARLIER_99 = { "server", "string", "option_moved", "has moved: set server.name instead" };
static const OptionEarlier EARLIER_100 = { "server", "map", "option_moved", "has moved: set server.variable instead" };

// Each option, in slot order: its slot in the table make_options builds, the
// path a caller sets it at, the earlier paths and form a caller is refused at,
// its flags, and its default, as JSON.
const OptionEntry OPTION_ENTRIES[] = {
  { .id = "allow.method", .slot = 0, .path = "allow.method", .active = true, .earlier = &EARLIER_0, .dflt = "[\"GET\",\"PUT\",\"POST\",\"PATCH\",\"DELETE\",\"OPTIONS\"]" },
  { .id = "allow.op", .slot = 1, .path = "allow.op", .active = true, .earlier = &EARLIER_1, .dflt = "[\"create\",\"update\",\"patch\",\"load\",\"list\",\"remove\",\"command\",\"direct\",\"graphql\"]" },
  { .id = "apikey", .slot = 2, .path = "apikey", .secret = true, .unused = "this API declares no credential", .dflt = "\"\"" },
  { .id = "auth", .slot = 3, .path = "auth", .active = true, .earlier = &EARLIER_3 },
  { .id = "auth.active", .slot = 4, .path = "auth.active", .active = true },
  { .id = "auth.basic", .slot = 5, .path = "auth.basic", .retired = "the API definition decides whether a scheme is HTTP Basic", .dflt = "false" },
  { .id = "auth.in", .slot = 6, .path = "auth.in", .retired = "the API definition decides where the credential is sent", .dflt = "\"\"" },
  { .id = "auth.name", .slot = 7, .path = "auth.name", .active = true },
  { .id = "auth.prefix", .slot = 8, .path = "auth.prefix", .active = true },
  { .id = "auth.scheme", .slot = 9, .path = "auth.scheme", .active = true },
  { .id = "base", .slot = 10, .path = "base", .active = true },
  { .id = "clean.active", .slot = 11, .path = "clean.active", .active = true },
  { .id = "clean.hint", .slot = 12, .path = "clean.hint", .active = true, .earlier = &EARLIER_12, .dflt = "0" },
  { .id = "clean.keys", .slot = 13, .path = "clean.keys", .active = true, .earlier = &EARLIER_13, .dflt = "[\"key\",\"secret\",\"token\",\"refresh\",\"password\",\"passwd\",\"authorization\",\"cookie\",\"credential\",\"signature\"]" },
  { .id = "clean.mask", .slot = 14, .path = "clean.mask", .active = true },
  { .id = "clean.min", .slot = 15, .path = "clean.min", .active = true, .earlier = &EARLIER_15, .dflt = "4" },
  { .id = "clean.values", .slot = 16, .path = "clean.values", .active = true, .earlier = &EARLIER_16, .dflt = "[]" },
  { .id = "client.id", .slot = 17, .path = "client.id", .was = WAS_17, .active = true, .secret = true, .feature = "secrets", .key = "exchange.clientid" },
  { .id = "client.scope", .slot = 18, .path = "client.scope", .was = WAS_18, .active = true, .feature = "secrets", .key = "exchange.scope" },
  { .id = "client.secret", .slot = 19, .path = "client.secret", .was = WAS_19, .active = true, .secret = true, .feature = "secrets", .key = "exchange.clientsecret" },
  { .id = "entity", .slot = 20, .path = "entity", .retired = "no client reads it" },
  { .id = "extend", .slot = 21, .path = "extend", .active = true },
  { .id = "feature", .slot = 22, .path = "feature", .active = true },
  { .id = "feature.debug.active", .slot = 23, .path = "feature.debug.active", .active = true, .feature = "debug", .key = "active" },
  { .id = "feature.debug.max", .slot = 24, .path = "feature.debug.max", .active = true, .feature = "debug", .key = "max" },
  { .id = "feature.debug.now", .slot = 25, .path = "feature.debug.now", .active = true, .feature = "debug", .key = "now" },
  { .id = "feature.debug.redact", .slot = 26, .path = "feature.debug.redact", .active = true, .feature = "debug", .key = "redact" },
  { .id = "feature.debug.sink", .slot = 27, .path = "feature.debug.sink", .was = WAS_27, .active = true, .feature = "debug", .key = "onEntry" },
  { .id = "feature.debug.trace", .slot = 28, .path = "feature.debug.trace", .active = true, .feature = "debug", .key = "trace" },
  { .id = "feature.idempotency.active", .slot = 29, .path = "feature.idempotency.active", .active = true, .feature = "idempotency", .key = "active" },
  { .id = "feature.idempotency.header", .slot = 30, .path = "feature.idempotency.header", .active = true, .feature = "idempotency", .key = "header" },
  { .id = "feature.idempotency.keygen", .slot = 31, .path = "feature.idempotency.keygen", .active = true, .feature = "idempotency", .key = "keygen" },
  { .id = "feature.idempotency.methods", .slot = 32, .path = "feature.idempotency.methods", .active = true, .feature = "idempotency", .key = "methods" },
  { .id = "feature.idempotency.ops", .slot = 33, .path = "feature.idempotency.ops", .active = true, .feature = "idempotency", .key = "ops" },
  { .id = "feature.metrics.active", .slot = 34, .path = "feature.metrics.active", .active = true, .feature = "metrics", .key = "active" },
  { .id = "feature.metrics.now", .slot = 35, .path = "feature.metrics.now", .active = true, .feature = "metrics", .key = "now" },
  { .id = "feature.metrics.sink", .slot = 36, .path = "feature.metrics.sink", .active = true, .feature = "metrics", .key = "sink" },
  { .id = "feature.paging.active", .slot = 37, .path = "feature.paging.active", .active = true, .feature = "paging", .key = "active" },
  { .id = "feature.paging.limit", .slot = 38, .path = "feature.paging.limit", .active = true, .feature = "paging", .key = "limit" },
  { .id = "feature.paging.next", .slot = 39, .path = "feature.paging.next", .active = true, .feature = "paging", .key = "next" },
  { .id = "feature.paging.ops", .slot = 40, .path = "feature.paging.ops", .active = true, .feature = "paging", .key = "ops" },
  { .id = "feature.paging.param.cursor", .slot = 41, .path = "feature.paging.param.cursor", .was = WAS_41, .active = true, .feature = "paging", .key = "cursorParam" },
  { .id = "feature.paging.param.limit", .slot = 42, .path = "feature.paging.param.limit", .was = WAS_42, .active = true, .feature = "paging", .key = "limitParam" },
  { .id = "feature.paging.param.page", .slot = 43, .path = "feature.paging.param.page", .was = WAS_43, .active = true, .feature = "paging", .key = "pageParam" },
  { .id = "feature.paging.start", .slot = 44, .path = "feature.paging.start", .was = WAS_44, .active = true, .feature = "paging", .key = "startPage" },
  { .id = "feature.paging.variable.after", .slot = 45, .path = "feature.paging.variable.after", .was = WAS_45, .active = true, .feature = "paging", .key = "afterVar" },
  { .id = "feature.paging.variable.first", .slot = 46, .path = "feature.paging.variable.first", .was = WAS_46, .active = true, .feature = "paging", .key = "firstVar" },
  { .id = "feature.ratelimit.active", .slot = 47, .path = "feature.ratelimit.active", .active = true, .feature = "ratelimit", .key = "active" },
  { .id = "feature.ratelimit.burst", .slot = 48, .path = "feature.ratelimit.burst", .active = true, .feature = "ratelimit", .key = "burst" },
  { .id = "feature.ratelimit.now", .slot = 49, .path = "feature.ratelimit.now", .active = true, .feature = "ratelimit", .key = "now" },
  { .id = "feature.ratelimit.rate", .slot = 50, .path = "feature.ratelimit.rate", .active = true, .feature = "ratelimit", .key = "rate" },
  { .id = "feature.ratelimit.sleep", .slot = 51, .path = "feature.ratelimit.sleep", .active = true, .feature = "ratelimit", .key = "sleep" },
  { .id = "feature.retry.active", .slot = 52, .path = "feature.retry.active", .active = true, .feature = "retry", .key = "active" },
  { .id = "feature.retry.count", .slot = 53, .path = "feature.retry.count", .was = WAS_53, .active = true, .feature = "retry", .key = "retries" },
  { .id = "feature.retry.delay.max", .slot = 54, .path = "feature.retry.delay.max", .was = WAS_54, .active = true, .feature = "retry", .key = "maxDelay" },
  { .id = "feature.retry.delay.min", .slot = 55, .path = "feature.retry.delay.min", .was = WAS_55, .active = true, .feature = "retry", .key = "minDelay" },
  { .id = "feature.retry.factor", .slot = 56, .path = "feature.retry.factor", .active = true, .feature = "retry", .key = "factor" },
  { .id = "feature.retry.jitter", .slot = 57, .path = "feature.retry.jitter", .active = true, .feature = "retry", .key = "jitter" },
  { .id = "feature.retry.sleep", .slot = 58, .path = "feature.retry.sleep", .active = true, .feature = "retry", .key = "sleep" },
  { .id = "feature.retry.statuses", .slot = 59, .path = "feature.retry.statuses", .active = true, .feature = "retry", .key = "statuses" },
  { .id = "feature.secrets.active", .slot = 60, .path = "feature.secrets.active", .active = true, .feature = "secrets", .key = "active" },
  { .id = "feature.secrets.cache", .slot = 61, .path = "feature.secrets.cache", .active = true, .feature = "secrets", .key = "cache" },
  { .id = "feature.secrets.exchange.active", .slot = 62, .path = "feature.secrets.exchange.active", .active = true, .feature = "secrets", .key = "exchange.active" },
  { .id = "feature.secrets.exchange.grant", .slot = 63, .path = "feature.secrets.exchange.grant", .active = true, .feature = "secrets", .key = "exchange.grant" },
  { .id = "feature.secrets.exchange.method", .slot = 64, .path = "feature.secrets.exchange.method", .active = true, .feature = "secrets", .key = "exchange.method" },
  { .id = "feature.secrets.exchange.path", .slot = 65, .path = "feature.secrets.exchange.path", .active = true, .feature = "secrets", .key = "exchange.path" },
  { .id = "feature.secrets.exchange.redirect", .slot = 66, .path = "feature.secrets.exchange.redirect", .active = true, .feature = "secrets", .key = "exchange.redirect" },
  { .id = "feature.secrets.exchange.request", .slot = 67, .path = "feature.secrets.exchange.request", .active = true, .feature = "secrets", .key = "exchange.request" },
  { .id = "feature.secrets.exchange.response", .slot = 68, .path = "feature.secrets.exchange.response", .active = true, .feature = "secrets", .key = "exchange.response" },
  { .id = "feature.secrets.exchange.retries", .slot = 69, .path = "feature.secrets.exchange.retries", .active = true, .feature = "secrets", .key = "exchange.retries" },
  { .id = "feature.secrets.exchange.statuses", .slot = 70, .path = "feature.secrets.exchange.statuses", .active = true, .feature = "secrets", .key = "exchange.statuses" },
  { .id = "feature.secrets.exchange.url", .slot = 71, .path = "feature.secrets.exchange.url", .active = true, .feature = "secrets", .key = "exchange.url" },
  { .id = "feature.secrets.name", .slot = 72, .path = "feature.secrets.name", .active = true, .feature = "secrets", .key = "name" },
  { .id = "feature.secrets.providers", .slot = 73, .path = "feature.secrets.providers", .active = true, .feature = "secrets", .key = "providers" },
  { .id = "feature.test.active", .slot = 74, .path = "feature.test.active", .active = true, .feature = "test", .key = "active" },
  { .id = "feature.test.binary", .slot = 75, .path = "feature.test.binary", .active = true, .feature = "test", .key = "binary" },
  { .id = "feature.test.entity", .slot = 76, .path = "feature.test.entity", .active = true, .feature = "test", .key = "entity" },
  { .id = "feature.test.net.body", .slot = 77, .path = "feature.test.net.body", .active = true, .feature = "test", .key = "net.body" },
  { .id = "feature.test.net.error.times", .slot = 78, .path = "feature.test.net.error.times", .was = WAS_78, .active = true, .feature = "test", .key = "net.errorTimes" },
  { .id = "feature.test.net.fail.status", .slot = 79, .path = "feature.test.net.fail.status", .was = WAS_79, .active = true, .feature = "test", .key = "net.failStatus" },
  { .id = "feature.test.net.fail.times", .slot = 80, .path = "feature.test.net.fail.times", .was = WAS_80, .active = true, .feature = "test", .key = "net.failTimes" },
  { .id = "feature.test.net.latency.max", .slot = 81, .path = "feature.test.net.latency.max", .active = true, .feature = "test", .key = "net.latency.max" },
  { .id = "feature.test.net.latency.min", .slot = 82, .path = "feature.test.net.latency.min", .active = true, .earlier = &EARLIER_82, .feature = "test", .key = "net.latency.min" },
  { .id = "feature.test.net.offline", .slot = 83, .path = "feature.test.net.offline", .active = true, .feature = "test", .key = "net.offline" },
  { .id = "feature.test.net.sleep", .slot = 84, .path = "feature.test.net.sleep", .active = true, .feature = "test", .key = "net.sleep" },
  { .id = "feature.timeout.active", .slot = 85, .path = "feature.timeout.active", .active = true, .feature = "timeout", .key = "active" },
  { .id = "feature.timeout.ms", .slot = 86, .path = "feature.timeout.ms", .active = true, .feature = "timeout", .key = "ms" },
  { .id = "feature.timeout.now", .slot = 87, .path = "feature.timeout.now", .active = true, .feature = "timeout", .key = "now" },
  { .id = "feature.timeout.timer.clear", .slot = 88, .path = "feature.timeout.timer.clear", .was = WAS_88, .active = true, .feature = "timeout", .key = "clearTimer" },
  { .id = "feature.timeout.timer.set", .slot = 89, .path = "feature.timeout.timer.set", .was = WAS_89, .active = true, .feature = "timeout", .key = "setTimer" },
  { .id = "headers", .slot = 90, .path = "headers", .active = true },
  { .id = "key.id", .slot = 91, .path = "key.id", .was = WAS_91, .secret = true, .unused = "this API declares no credential", .dflt = "\"\"" },
  { .id = "key.secret", .slot = 92, .path = "key.secret", .was = WAS_92, .secret = true, .unused = "this API declares no credential", .dflt = "\"\"" },
  { .id = "limit.buffer", .slot = 93, .path = "limit.buffer", .was = WAS_93, .active = true },
  { .id = "params", .slot = 94, .path = "params", .active = true },
  { .id = "password", .slot = 95, .path = "password", .was = WAS_95, .secret = true, .unused = "this API declares no credential", .dflt = "\"\"" },
  { .id = "path.prefix", .slot = 96, .path = "path.prefix", .was = WAS_96, .active = true },
  { .id = "path.suffix", .slot = 97, .path = "path.suffix", .was = WAS_97, .active = true },
  { .id = "refresh", .slot = 98, .path = "refresh", .was = WAS_98, .active = true, .secret = true, .feature = "secrets", .key = "exchange.refresh" },
  { .id = "server.name", .slot = 99, .path = "server.name", .active = true, .earlier = &EARLIER_99 },
  { .id = "server.variable", .slot = 100, .path = "server.variable", .active = true, .earlier = &EARLIER_100 },
  { .id = "system.fetch", .slot = 101, .path = "system.fetch", .active = true },
  { .id = "system.nonce", .slot = 102, .path = "system.nonce", .active = true },
  { .id = "system.now", .slot = 103, .path = "system.now", .active = true },
  { .id = "test.active", .slot = 104, .path = "test.active", .active = true },
  { .id = "test.entity", .slot = 105, .path = "test.entity", .retired = "no client reads it, and the test feature reads its own entity option" },
  { .id = "tls.ca", .slot = 106, .path = "tls.ca", .active = true },
  { .id = "tls.fingerprint", .slot = 107, .path = "tls.fingerprint", .active = true },
  { .id = "token", .slot = 108, .path = "token", .was = WAS_108, .secret = true, .unused = "this API declares no credential", .dflt = "\"\"" },
  { .id = "username", .slot = 109, .path = "username", .was = WAS_109, .secret = true, .unused = "this API declares no credential", .dflt = "\"\"" },
  { .id = "utility", .slot = 110, .path = "utility", .active = true },
};

const size_t OPTION_COUNT = sizeof(OPTION_ENTRIES) / sizeof(OPTION_ENTRIES[0]);

voxgig_value* make_optspec(void) {
  return json_parse(OPTSPEC_DATA);
}

voxgig_value* make_entityspec(void) {
  return json_parse(ENTITYSPEC_DATA);
}

// SHARED SPECS, the shape shared_config uses and for the same reasons: the
// spec is read on every client construction and never mutated, so a per-call
// parse would be pure waste. Deliberately never freed: they live for the life
// of the process, like any other program-lifetime singleton.
//
// The returned values are SHARED: treat them as read-only. make_options
// validates AGAINST the spec and writes into the options, never into the spec.
static voxgig_value* shared_optspec_val = NULL;
static voxgig_value* shared_entityspec_val = NULL;

voxgig_value* shared_optspec(void) {
  if (NULL == shared_optspec_val) {
    shared_optspec_val = make_optspec();
  }
  return shared_optspec_val;
}

voxgig_value* shared_entityspec(void) {
  if (NULL == shared_entityspec_val) {
    shared_entityspec_val = make_entityspec();
  }
  return shared_entityspec_val;
}
