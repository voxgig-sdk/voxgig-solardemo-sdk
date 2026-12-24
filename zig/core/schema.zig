// VoxgigSolardemo SDK: generated schemas. Do not edit.
//
// Built from the model: `main.kit.optspec` and each feature's
// `config.options` for the option spec; the option records for OPTION;
// entity `fields{}.type` for the entity specs.

const h = @import("helpers.zig");
const jsonparse = @import("../utility/jsonparse.zig");
const OptionEntry = @import("../utility/option.zig").OptionEntry;
const Value = h.Value;

const OPTSPEC_DATA: []const u8 = "{\"allow\":{\"method\":[\"`$CHILD`\",\"`$STRING`\"],\"op\":[\"`$CHILD`\",\"`$STRING`\"]},\"auth\":{\"active\":true,\"name\":\"\",\"prefix\":\"\",\"scheme\":\"\"},\"base\":\"http://localhost:8000\",\"clean\":{\"active\":true,\"hint\":\"`$INTEGER`\",\"keys\":[\"`$CHILD`\",\"`$STRING`\"],\"mask\":\"[redacted]\",\"min\":\"`$INTEGER`\",\"values\":[\"`$CHILD`\",\"`$STRING`\"]},\"client\":{\"id\":\"\",\"scope\":\"\",\"secret\":\"\"},\"extend\":[\"`$NOF`\",{\"min\":1},\"`$LIST`\",\"`$NIL`\"],\"headers\":{\"`$CHILD`\":\"`$STRING`\"},\"limit\":{\"buffer\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"]},\"params\":{\"`$CHILD`\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",\"`$NUMBER`\"]},\"path\":{\"prefix\":\"\",\"suffix\":\"\"},\"refresh\":\"\",\"server\":{\"name\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",\"`$NIL`\"],\"variable\":{\"`$CHILD`\":\"\"}},\"system\":{\"fetch\":\"`$ANY`\",\"nonce\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",\"`$NIL`\"],\"now\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"]},\"test\":{\"active\":false},\"tls\":{\"ca\":\"\",\"fingerprint\":\"\"},\"utility\":{},\"feature\":{\"`$CHILD`\":{\"`$OPEN`\":true,\"active\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"]},\"debug\":[\"`$NOF`\",{\"min\":1},{\"active\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"max\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"],\"redact\":[\"`$NOF`\",{\"min\":1},\"`$LIST`\",\"`$NIL`\"],\"trace\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"now\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$NIL`\"],\"sink\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$NIL`\"]},\"`$NIL`\"],\"idempotency\":[\"`$NOF`\",{\"min\":1},{\"active\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"header\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",[\"`$EXACT`\",\"\"],\"`$NIL`\"],\"methods\":[\"`$NOF`\",{\"min\":1},\"`$LIST`\",\"`$NIL`\"],\"ops\":[\"`$NOF`\",{\"min\":1},\"`$LIST`\",\"`$NIL`\"],\"keygen\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$NIL`\"]},\"`$NIL`\"],\"metrics\":[\"`$NOF`\",{\"min\":1},{\"active\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"now\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$NIL`\"],\"sink\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$NIL`\"]},\"`$NIL`\"],\"paging\":[\"`$NOF`\",{\"min\":1},{\"active\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"variable\":[\"`$NOF`\",{\"min\":1},{\"after\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",[\"`$EXACT`\",\"\"],\"`$NIL`\"],\"first\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",[\"`$EXACT`\",\"\"],\"`$NIL`\"]},\"`$NIL`\"],\"param\":[\"`$NOF`\",{\"min\":1},{\"cursor\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",[\"`$EXACT`\",\"\"],\"`$NIL`\"],\"limit\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",[\"`$EXACT`\",\"\"],\"`$NIL`\"],\"page\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",[\"`$EXACT`\",\"\"],\"`$NIL`\"]},\"`$NIL`\"],\"next\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",[\"`$EXACT`\",\"\"],\"`$NIL`\"],\"ops\":[\"`$NOF`\",{\"min\":1},\"`$LIST`\",\"`$NIL`\"],\"start\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"],\"limit\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"]},\"`$NIL`\"],\"ratelimit\":[\"`$NOF`\",{\"min\":1},{\"active\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"rate\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"],\"burst\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"],\"now\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$NIL`\"],\"sleep\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$NIL`\"]},\"`$NIL`\"],\"retry\":[\"`$NOF`\",{\"min\":1},{\"active\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"factor\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"],\"delay\":[\"`$NOF`\",{\"min\":1},{\"max\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"],\"min\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"]},\"`$NIL`\"],\"count\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"],\"statuses\":[\"`$NOF`\",{\"min\":1},\"`$LIST`\",\"`$NIL`\"],\"jitter\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"sleep\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$NIL`\"]},\"`$NIL`\"],\"secrets\":[\"`$NOF`\",{\"min\":1},{\"active\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"cache\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"exchange\":[\"`$NOF`\",{\"min\":1},{\"active\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"grant\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",[\"`$EXACT`\",\"\"],\"`$NIL`\"],\"method\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",[\"`$EXACT`\",\"\"],\"`$NIL`\"],\"path\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",[\"`$EXACT`\",\"\"],\"`$NIL`\"],\"redirect\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",[\"`$EXACT`\",\"\"],\"`$NIL`\"],\"request\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",[\"`$EXACT`\",\"\"],\"`$NIL`\"],\"response\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",[\"`$EXACT`\",\"\"],\"`$NIL`\"],\"retries\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"],\"statuses\":[\"`$NOF`\",{\"min\":1},\"`$LIST`\",\"`$NIL`\"],\"url\":[\"`$NOF`\",{\"min\":1},[\"`$EXACT`\",\"\"],[\"`$LIKE`\",\"^[Hh][Tt][Tt][Pp][Ss]?://[^/?#]\"],\"`$NIL`\",\"`$NIL`\"]},\"`$NIL`\"],\"name\":[\"`$NOF`\",{\"min\":1},\"`$STRING`\",[\"`$EXACT`\",\"\"],\"`$NIL`\"],\"providers\":[\"`$NOF`\",{\"min\":1},\"`$LIST`\",\"`$NIL`\"]},\"`$NIL`\"],\"test\":[\"`$NOF`\",{\"min\":1},{\"active\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"binary\":[\"`$NOF`\",{\"min\":1},\"`$MAP`\",\"`$NIL`\"],\"entity\":[\"`$NOF`\",{\"min\":1},\"`$MAP`\",\"`$NIL`\"],\"net\":[\"`$NOF`\",{\"min\":1},{\"body\":[\"`$NOF`\",{\"min\":1},\"`$MAP`\",\"`$NIL`\"],\"error\":[\"`$NOF`\",{\"min\":1},{\"times\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"]},\"`$NIL`\"],\"fail\":[\"`$NOF`\",{\"min\":1},{\"status\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"],\"times\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"]},\"`$NIL`\"],\"latency\":[\"`$NOF`\",{\"min\":1},{\"max\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"],\"min\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"]},\"`$NIL`\"],\"offline\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"sleep\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$NIL`\"]},\"`$NIL`\"]},\"`$NIL`\"],\"timeout\":[\"`$NOF`\",{\"min\":1},{\"active\":[\"`$NOF`\",{\"min\":1},\"`$BOOLEAN`\",\"`$NIL`\"],\"ms\":[\"`$NOF`\",{\"min\":1},\"`$NUMBER`\",\"`$NIL`\"],\"timer\":[\"`$NOF`\",{\"min\":1},{\"clear\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$NIL`\"],\"set\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$NIL`\"]},\"`$NIL`\"],\"now\":[\"`$NOF`\",{\"min\":1},\"`$FUNCTION`\",\"`$NIL`\"]},\"`$NIL`\"]}}";

const ENTITYSPEC_DATA: []const u8 = "{}";

/// Each option in slot order: the path a caller sets it at, the earlier
/// paths a caller is refused at, and its flags.
pub const OPTION = [_]OptionEntry{
    .{ .id = "allow.method", .slot = 0, .path = "allow.method", .active = true, .earlier = .{ .at = "allow.method", .from = "string", .code = "option_retyped", .text = "is a list now: pass ['GET', 'POST'] in place of 'GET,POST'" }, .default = "[\"GET\",\"PUT\",\"POST\",\"PATCH\",\"DELETE\",\"OPTIONS\"]" },
    .{ .id = "allow.op", .slot = 1, .path = "allow.op", .active = true, .earlier = .{ .at = "allow.op", .from = "string", .code = "option_retyped", .text = "is a list now: pass ['load', 'list'] in place of 'load,list'" }, .default = "[\"create\",\"update\",\"patch\",\"load\",\"list\",\"remove\",\"command\",\"direct\",\"graphql\"]" },
    .{ .id = "apikey", .slot = 2, .path = "apikey", .secret = true, .unused = "this API declares no credential", .default = "\"\"" },
    .{ .id = "auth", .slot = 3, .path = "auth", .active = true, .earlier = .{ .at = "auth", .from = "null", .code = "option_retyped", .text = "is a map now: pass { active: false } in place of null" } },
    .{ .id = "auth.active", .slot = 4, .path = "auth.active", .active = true },
    .{ .id = "auth.basic", .slot = 5, .path = "auth.basic", .retired = "the API definition decides whether a scheme is HTTP Basic", .default = "false" },
    .{ .id = "auth.in", .slot = 6, .path = "auth.in", .retired = "the API definition decides where the credential is sent", .default = "\"\"" },
    .{ .id = "auth.name", .slot = 7, .path = "auth.name", .active = true },
    .{ .id = "auth.prefix", .slot = 8, .path = "auth.prefix", .active = true },
    .{ .id = "auth.scheme", .slot = 9, .path = "auth.scheme", .active = true },
    .{ .id = "base", .slot = 10, .path = "base", .active = true },
    .{ .id = "clean.active", .slot = 11, .path = "clean.active", .active = true },
    .{ .id = "clean.hint", .slot = 12, .path = "clean.hint", .active = true, .earlier = .{ .at = "clean.hint", .from = "string", .code = "option_retyped", .text = "is an integer now: pass 2 in place of '2'" }, .default = "0" },
    .{ .id = "clean.keys", .slot = 13, .path = "clean.keys", .active = true, .earlier = .{ .at = "clean.keys", .from = "string", .code = "option_retyped", .text = "is a list now: pass ['key', 'secret'] in place of 'key,secret'" }, .default = "[\"key\",\"secret\",\"token\",\"refresh\",\"password\",\"passwd\",\"authorization\",\"cookie\",\"credential\",\"signature\"]" },
    .{ .id = "clean.mask", .slot = 14, .path = "clean.mask", .active = true },
    .{ .id = "clean.min", .slot = 15, .path = "clean.min", .active = true, .earlier = .{ .at = "clean.min", .from = "string", .code = "option_retyped", .text = "is an integer now: pass 4 in place of '4'" }, .default = "4" },
    .{ .id = "clean.values", .slot = 16, .path = "clean.values", .active = true, .earlier = .{ .at = "clean.values", .from = "string", .code = "option_retyped", .text = "is a list now: pass ['one', 'two'] in place of 'one,two'" }, .default = "[]" },
    .{ .id = "client.id", .slot = 17, .path = "client.id", .was = &.{"feature.secrets.exchange.clientid"}, .active = true, .secret = true, .feature = "secrets", .key = "exchange.clientid" },
    .{ .id = "client.scope", .slot = 18, .path = "client.scope", .was = &.{"feature.secrets.exchange.scope"}, .active = true, .feature = "secrets", .key = "exchange.scope" },
    .{ .id = "client.secret", .slot = 19, .path = "client.secret", .was = &.{"feature.secrets.exchange.clientsecret"}, .active = true, .secret = true, .feature = "secrets", .key = "exchange.clientsecret" },
    .{ .id = "entity", .slot = 20, .path = "entity", .retired = "no client reads it" },
    .{ .id = "extend", .slot = 21, .path = "extend", .active = true },
    .{ .id = "feature", .slot = 22, .path = "feature", .active = true },
    .{ .id = "feature.debug.active", .slot = 23, .path = "feature.debug.active", .active = true, .feature = "debug", .key = "active" },
    .{ .id = "feature.debug.max", .slot = 24, .path = "feature.debug.max", .active = true, .feature = "debug", .key = "max" },
    .{ .id = "feature.debug.now", .slot = 25, .path = "feature.debug.now", .active = true, .feature = "debug", .key = "now" },
    .{ .id = "feature.debug.redact", .slot = 26, .path = "feature.debug.redact", .active = true, .feature = "debug", .key = "redact" },
    .{ .id = "feature.debug.sink", .slot = 27, .path = "feature.debug.sink", .was = &.{"feature.debug.onEntry"}, .active = true, .feature = "debug", .key = "onEntry" },
    .{ .id = "feature.debug.trace", .slot = 28, .path = "feature.debug.trace", .active = true, .feature = "debug", .key = "trace" },
    .{ .id = "feature.idempotency.active", .slot = 29, .path = "feature.idempotency.active", .active = true, .feature = "idempotency", .key = "active" },
    .{ .id = "feature.idempotency.header", .slot = 30, .path = "feature.idempotency.header", .active = true, .feature = "idempotency", .key = "header" },
    .{ .id = "feature.idempotency.keygen", .slot = 31, .path = "feature.idempotency.keygen", .active = true, .feature = "idempotency", .key = "keygen" },
    .{ .id = "feature.idempotency.methods", .slot = 32, .path = "feature.idempotency.methods", .active = true, .feature = "idempotency", .key = "methods" },
    .{ .id = "feature.idempotency.ops", .slot = 33, .path = "feature.idempotency.ops", .active = true, .feature = "idempotency", .key = "ops" },
    .{ .id = "feature.metrics.active", .slot = 34, .path = "feature.metrics.active", .active = true, .feature = "metrics", .key = "active" },
    .{ .id = "feature.metrics.now", .slot = 35, .path = "feature.metrics.now", .active = true, .feature = "metrics", .key = "now" },
    .{ .id = "feature.metrics.sink", .slot = 36, .path = "feature.metrics.sink", .active = true, .feature = "metrics", .key = "sink" },
    .{ .id = "feature.paging.active", .slot = 37, .path = "feature.paging.active", .active = true, .feature = "paging", .key = "active" },
    .{ .id = "feature.paging.limit", .slot = 38, .path = "feature.paging.limit", .active = true, .feature = "paging", .key = "limit" },
    .{ .id = "feature.paging.next", .slot = 39, .path = "feature.paging.next", .active = true, .feature = "paging", .key = "next" },
    .{ .id = "feature.paging.ops", .slot = 40, .path = "feature.paging.ops", .active = true, .feature = "paging", .key = "ops" },
    .{ .id = "feature.paging.param.cursor", .slot = 41, .path = "feature.paging.param.cursor", .was = &.{"feature.paging.cursorParam"}, .active = true, .feature = "paging", .key = "cursorParam" },
    .{ .id = "feature.paging.param.limit", .slot = 42, .path = "feature.paging.param.limit", .was = &.{"feature.paging.limitParam"}, .active = true, .feature = "paging", .key = "limitParam" },
    .{ .id = "feature.paging.param.page", .slot = 43, .path = "feature.paging.param.page", .was = &.{"feature.paging.pageParam"}, .active = true, .feature = "paging", .key = "pageParam" },
    .{ .id = "feature.paging.start", .slot = 44, .path = "feature.paging.start", .was = &.{"feature.paging.startPage"}, .active = true, .feature = "paging", .key = "startPage" },
    .{ .id = "feature.paging.variable.after", .slot = 45, .path = "feature.paging.variable.after", .was = &.{"feature.paging.afterVar"}, .active = true, .feature = "paging", .key = "afterVar" },
    .{ .id = "feature.paging.variable.first", .slot = 46, .path = "feature.paging.variable.first", .was = &.{"feature.paging.firstVar"}, .active = true, .feature = "paging", .key = "firstVar" },
    .{ .id = "feature.ratelimit.active", .slot = 47, .path = "feature.ratelimit.active", .active = true, .feature = "ratelimit", .key = "active" },
    .{ .id = "feature.ratelimit.burst", .slot = 48, .path = "feature.ratelimit.burst", .active = true, .feature = "ratelimit", .key = "burst" },
    .{ .id = "feature.ratelimit.now", .slot = 49, .path = "feature.ratelimit.now", .active = true, .feature = "ratelimit", .key = "now" },
    .{ .id = "feature.ratelimit.rate", .slot = 50, .path = "feature.ratelimit.rate", .active = true, .feature = "ratelimit", .key = "rate" },
    .{ .id = "feature.ratelimit.sleep", .slot = 51, .path = "feature.ratelimit.sleep", .active = true, .feature = "ratelimit", .key = "sleep" },
    .{ .id = "feature.retry.active", .slot = 52, .path = "feature.retry.active", .active = true, .feature = "retry", .key = "active" },
    .{ .id = "feature.retry.count", .slot = 53, .path = "feature.retry.count", .was = &.{"feature.retry.retries"}, .active = true, .feature = "retry", .key = "retries" },
    .{ .id = "feature.retry.delay.max", .slot = 54, .path = "feature.retry.delay.max", .was = &.{"feature.retry.maxDelay"}, .active = true, .feature = "retry", .key = "maxDelay" },
    .{ .id = "feature.retry.delay.min", .slot = 55, .path = "feature.retry.delay.min", .was = &.{"feature.retry.minDelay"}, .active = true, .feature = "retry", .key = "minDelay" },
    .{ .id = "feature.retry.factor", .slot = 56, .path = "feature.retry.factor", .active = true, .feature = "retry", .key = "factor" },
    .{ .id = "feature.retry.jitter", .slot = 57, .path = "feature.retry.jitter", .active = true, .feature = "retry", .key = "jitter" },
    .{ .id = "feature.retry.sleep", .slot = 58, .path = "feature.retry.sleep", .active = true, .feature = "retry", .key = "sleep" },
    .{ .id = "feature.retry.statuses", .slot = 59, .path = "feature.retry.statuses", .active = true, .feature = "retry", .key = "statuses" },
    .{ .id = "feature.secrets.active", .slot = 60, .path = "feature.secrets.active", .active = true, .feature = "secrets", .key = "active" },
    .{ .id = "feature.secrets.cache", .slot = 61, .path = "feature.secrets.cache", .active = true, .feature = "secrets", .key = "cache" },
    .{ .id = "feature.secrets.exchange.active", .slot = 62, .path = "feature.secrets.exchange.active", .active = true, .feature = "secrets", .key = "exchange.active" },
    .{ .id = "feature.secrets.exchange.grant", .slot = 63, .path = "feature.secrets.exchange.grant", .active = true, .feature = "secrets", .key = "exchange.grant" },
    .{ .id = "feature.secrets.exchange.method", .slot = 64, .path = "feature.secrets.exchange.method", .active = true, .feature = "secrets", .key = "exchange.method" },
    .{ .id = "feature.secrets.exchange.path", .slot = 65, .path = "feature.secrets.exchange.path", .active = true, .feature = "secrets", .key = "exchange.path" },
    .{ .id = "feature.secrets.exchange.redirect", .slot = 66, .path = "feature.secrets.exchange.redirect", .active = true, .feature = "secrets", .key = "exchange.redirect" },
    .{ .id = "feature.secrets.exchange.request", .slot = 67, .path = "feature.secrets.exchange.request", .active = true, .feature = "secrets", .key = "exchange.request" },
    .{ .id = "feature.secrets.exchange.response", .slot = 68, .path = "feature.secrets.exchange.response", .active = true, .feature = "secrets", .key = "exchange.response" },
    .{ .id = "feature.secrets.exchange.retries", .slot = 69, .path = "feature.secrets.exchange.retries", .active = true, .feature = "secrets", .key = "exchange.retries" },
    .{ .id = "feature.secrets.exchange.statuses", .slot = 70, .path = "feature.secrets.exchange.statuses", .active = true, .feature = "secrets", .key = "exchange.statuses" },
    .{ .id = "feature.secrets.exchange.url", .slot = 71, .path = "feature.secrets.exchange.url", .active = true, .feature = "secrets", .key = "exchange.url" },
    .{ .id = "feature.secrets.name", .slot = 72, .path = "feature.secrets.name", .active = true, .feature = "secrets", .key = "name" },
    .{ .id = "feature.secrets.providers", .slot = 73, .path = "feature.secrets.providers", .active = true, .feature = "secrets", .key = "providers" },
    .{ .id = "feature.test.active", .slot = 74, .path = "feature.test.active", .active = true, .feature = "test", .key = "active" },
    .{ .id = "feature.test.binary", .slot = 75, .path = "feature.test.binary", .active = true, .feature = "test", .key = "binary" },
    .{ .id = "feature.test.entity", .slot = 76, .path = "feature.test.entity", .active = true, .feature = "test", .key = "entity" },
    .{ .id = "feature.test.net.body", .slot = 77, .path = "feature.test.net.body", .active = true, .feature = "test", .key = "net.body" },
    .{ .id = "feature.test.net.error.times", .slot = 78, .path = "feature.test.net.error.times", .was = &.{"feature.test.net.errorTimes"}, .active = true, .feature = "test", .key = "net.errorTimes" },
    .{ .id = "feature.test.net.fail.status", .slot = 79, .path = "feature.test.net.fail.status", .was = &.{"feature.test.net.failStatus"}, .active = true, .feature = "test", .key = "net.failStatus" },
    .{ .id = "feature.test.net.fail.times", .slot = 80, .path = "feature.test.net.fail.times", .was = &.{"feature.test.net.failTimes"}, .active = true, .feature = "test", .key = "net.failTimes" },
    .{ .id = "feature.test.net.latency.max", .slot = 81, .path = "feature.test.net.latency.max", .active = true, .feature = "test", .key = "net.latency.max" },
    .{ .id = "feature.test.net.latency.min", .slot = 82, .path = "feature.test.net.latency.min", .active = true, .earlier = .{ .at = "feature.test.net.latency", .from = "number", .code = "option_retyped", .text = "is a map now: pass { min: 20, max: 20 } in place of 20" }, .feature = "test", .key = "net.latency.min" },
    .{ .id = "feature.test.net.offline", .slot = 83, .path = "feature.test.net.offline", .active = true, .feature = "test", .key = "net.offline" },
    .{ .id = "feature.test.net.sleep", .slot = 84, .path = "feature.test.net.sleep", .active = true, .feature = "test", .key = "net.sleep" },
    .{ .id = "feature.timeout.active", .slot = 85, .path = "feature.timeout.active", .active = true, .feature = "timeout", .key = "active" },
    .{ .id = "feature.timeout.ms", .slot = 86, .path = "feature.timeout.ms", .active = true, .feature = "timeout", .key = "ms" },
    .{ .id = "feature.timeout.now", .slot = 87, .path = "feature.timeout.now", .active = true, .feature = "timeout", .key = "now" },
    .{ .id = "feature.timeout.timer.clear", .slot = 88, .path = "feature.timeout.timer.clear", .was = &.{"feature.timeout.clearTimer"}, .active = true, .feature = "timeout", .key = "clearTimer" },
    .{ .id = "feature.timeout.timer.set", .slot = 89, .path = "feature.timeout.timer.set", .was = &.{"feature.timeout.setTimer"}, .active = true, .feature = "timeout", .key = "setTimer" },
    .{ .id = "headers", .slot = 90, .path = "headers", .active = true },
    .{ .id = "key.id", .slot = 91, .path = "key.id", .was = &.{"apikey"}, .secret = true, .unused = "this API declares no credential", .default = "\"\"" },
    .{ .id = "key.secret", .slot = 92, .path = "key.secret", .was = &.{"secret"}, .secret = true, .unused = "this API declares no credential", .default = "\"\"" },
    .{ .id = "limit.buffer", .slot = 93, .path = "limit.buffer", .was = &.{"maxBuffer"}, .active = true },
    .{ .id = "params", .slot = 94, .path = "params", .active = true },
    .{ .id = "password", .slot = 95, .path = "password", .was = &.{"secret"}, .secret = true, .unused = "this API declares no credential", .default = "\"\"" },
    .{ .id = "path.prefix", .slot = 96, .path = "path.prefix", .was = &.{"prefix"}, .active = true },
    .{ .id = "path.suffix", .slot = 97, .path = "path.suffix", .was = &.{"suffix"}, .active = true },
    .{ .id = "refresh", .slot = 98, .path = "refresh", .was = &.{"feature.secrets.exchange.refresh"}, .active = true, .secret = true, .feature = "secrets", .key = "exchange.refresh" },
    .{ .id = "server.name", .slot = 99, .path = "server.name", .active = true, .earlier = .{ .at = "server", .from = "string", .code = "option_moved", .text = "has moved: set server.name instead" } },
    .{ .id = "server.variable", .slot = 100, .path = "server.variable", .active = true, .earlier = .{ .at = "server", .from = "map", .code = "option_moved", .text = "has moved: set server.variable instead" } },
    .{ .id = "system.fetch", .slot = 101, .path = "system.fetch", .active = true },
    .{ .id = "system.nonce", .slot = 102, .path = "system.nonce", .active = true },
    .{ .id = "system.now", .slot = 103, .path = "system.now", .active = true },
    .{ .id = "test.active", .slot = 104, .path = "test.active", .active = true },
    .{ .id = "test.entity", .slot = 105, .path = "test.entity", .retired = "no client reads it, and the test feature reads its own entity option" },
    .{ .id = "tls.ca", .slot = 106, .path = "tls.ca", .active = true },
    .{ .id = "tls.fingerprint", .slot = 107, .path = "tls.fingerprint", .active = true },
    .{ .id = "token", .slot = 108, .path = "token", .was = &.{"apikey"}, .secret = true, .unused = "this API declares no credential", .default = "\"\"" },
    .{ .id = "username", .slot = 109, .path = "username", .was = &.{"apikey"}, .secret = true, .unused = "this API declares no credential", .default = "\"\"" },
    .{ .id = "utility", .slot = 110, .path = "utility", .active = true },
};

/// The option spec make_options validates client options against.
///
/// Unreachable on error: the constant is generated by a JSON serialiser and
/// never edited by hand. Panicking beats returning an empty spec, which would
/// validate everything and fail far from the cause.
pub fn make_optspec() Value {
    return jsonparse.json_parse(OPTSPEC_DATA) catch
        @panic("VoxgigSolardemo: embedded option spec is not valid JSON");
}

/// Per-entity data and request specs, keyed by entity name.
pub fn make_entityspec() Value {
    return jsonparse.json_parse(ENTITYSPEC_DATA) catch
        @panic("VoxgigSolardemo: embedded entity spec is not valid JSON");
}

// SHARED SPECS, the shape config.shared_config uses and for the same reasons:
// the spec is read on every client construction and never mutated, so a
// per-call parse would be pure waste. Value nodes are arena-allocated and
// reference-stable, so the shared value is genuinely one structure.
//
// The returned Values SHARE their nodes: treat them as read-only.
// make_options validates AGAINST the spec and writes into the options, never
// into the spec.
var shared_optspec_val: ?Value = null;
var shared_entityspec_val: ?Value = null;

/// The process-wide option spec, built once on first use.
pub fn shared_optspec() Value {
    if (shared_optspec_val) |s| return s;
    const s = make_optspec();
    shared_optspec_val = s;
    return s;
}

/// The process-wide entity specs, built once on first use.
pub fn shared_entityspec() Value {
    if (shared_entityspec_val) |s| return s;
    const s = make_entityspec();
    shared_entityspec_val = s;
    return s;
}
