// VoxgigSolardemo SDK: generated schemas. Do not edit.
//
// Built from the model: `main.kit.optspec` and each feature's
// `config.options` for the option spec; the option records for OPTION;
// entity `fields{}.type` for the entity specs.

use crate::utility::jsonparse::json_parse;
use crate::utility::option::{OptionEarlier, OptionEntry};
use crate::utility::voxgigstruct::Value;

const OPTSPEC_DATA: &str = r#"{"allow":{"method":["`$CHILD`","`$STRING`"],"op":["`$CHILD`","`$STRING`"]},"auth":{"active":true,"name":"","prefix":"","scheme":""},"base":"http://localhost:8000","clean":{"active":true,"hint":"`$INTEGER`","keys":["`$CHILD`","`$STRING`"],"mask":"[redacted]","min":"`$INTEGER`","values":["`$CHILD`","`$STRING`"]},"client":{"id":"","scope":"","secret":""},"extend":["`$NOF`",{"min":1},"`$LIST`","`$NIL`"],"headers":{"`$CHILD`":"`$STRING`"},"limit":{"buffer":["`$NOF`",{"min":1},"`$NUMBER`","`$NIL`"]},"params":{"`$CHILD`":["`$NOF`",{"min":1},"`$STRING`","`$NUMBER`"]},"path":{"prefix":"","suffix":""},"refresh":"","server":{"name":["`$NOF`",{"min":1},"`$STRING`","`$NIL`"],"variable":{"`$CHILD`":""}},"system":{"fetch":"`$ANY`","nonce":["`$NOF`",{"min":1},"`$STRING`","`$NIL`"],"now":["`$NOF`",{"min":1},"`$NUMBER`","`$NIL`"]},"test":{"active":false},"tls":{"ca":"","fingerprint":""},"utility":{},"feature":{"`$CHILD`":{"`$OPEN`":true,"active":["`$NOF`",{"min":1},"`$BOOLEAN`","`$NIL`"]},"debug":["`$NOF`",{"min":1},{"active":["`$NOF`",{"min":1},"`$BOOLEAN`","`$NIL`"],"max":["`$NOF`",{"min":1},"`$NUMBER`","`$NIL`"],"redact":["`$NOF`",{"min":1},"`$LIST`","`$NIL`"],"trace":["`$NOF`",{"min":1},"`$BOOLEAN`","`$NIL`"],"now":["`$NOF`",{"min":1},"`$FUNCTION`","`$NIL`"],"sink":["`$NOF`",{"min":1},"`$FUNCTION`","`$NIL`"]},"`$NIL`"],"idempotency":["`$NOF`",{"min":1},{"active":["`$NOF`",{"min":1},"`$BOOLEAN`","`$NIL`"],"header":["`$NOF`",{"min":1},"`$STRING`",["`$EXACT`",""],"`$NIL`"],"methods":["`$NOF`",{"min":1},"`$LIST`","`$NIL`"],"ops":["`$NOF`",{"min":1},"`$LIST`","`$NIL`"],"keygen":["`$NOF`",{"min":1},"`$FUNCTION`","`$NIL`"]},"`$NIL`"],"metrics":["`$NOF`",{"min":1},{"active":["`$NOF`",{"min":1},"`$BOOLEAN`","`$NIL`"],"now":["`$NOF`",{"min":1},"`$FUNCTION`","`$NIL`"],"sink":["`$NOF`",{"min":1},"`$FUNCTION`","`$NIL`"]},"`$NIL`"],"paging":["`$NOF`",{"min":1},{"active":["`$NOF`",{"min":1},"`$BOOLEAN`","`$NIL`"],"variable":["`$NOF`",{"min":1},{"after":["`$NOF`",{"min":1},"`$STRING`",["`$EXACT`",""],"`$NIL`"],"first":["`$NOF`",{"min":1},"`$STRING`",["`$EXACT`",""],"`$NIL`"]},"`$NIL`"],"param":["`$NOF`",{"min":1},{"cursor":["`$NOF`",{"min":1},"`$STRING`",["`$EXACT`",""],"`$NIL`"],"limit":["`$NOF`",{"min":1},"`$STRING`",["`$EXACT`",""],"`$NIL`"],"page":["`$NOF`",{"min":1},"`$STRING`",["`$EXACT`",""],"`$NIL`"]},"`$NIL`"],"next":["`$NOF`",{"min":1},"`$STRING`",["`$EXACT`",""],"`$NIL`"],"ops":["`$NOF`",{"min":1},"`$LIST`","`$NIL`"],"start":["`$NOF`",{"min":1},"`$NUMBER`","`$NIL`"],"limit":["`$NOF`",{"min":1},"`$NUMBER`","`$NIL`"]},"`$NIL`"],"ratelimit":["`$NOF`",{"min":1},{"active":["`$NOF`",{"min":1},"`$BOOLEAN`","`$NIL`"],"rate":["`$NOF`",{"min":1},"`$NUMBER`","`$NIL`"],"burst":["`$NOF`",{"min":1},"`$NUMBER`","`$NIL`"],"now":["`$NOF`",{"min":1},"`$FUNCTION`","`$NIL`"],"sleep":["`$NOF`",{"min":1},"`$FUNCTION`","`$NIL`"]},"`$NIL`"],"retry":["`$NOF`",{"min":1},{"active":["`$NOF`",{"min":1},"`$BOOLEAN`","`$NIL`"],"factor":["`$NOF`",{"min":1},"`$NUMBER`","`$NIL`"],"delay":["`$NOF`",{"min":1},{"max":["`$NOF`",{"min":1},"`$NUMBER`","`$NIL`"],"min":["`$NOF`",{"min":1},"`$NUMBER`","`$NIL`"]},"`$NIL`"],"count":["`$NOF`",{"min":1},"`$NUMBER`","`$NIL`"],"statuses":["`$NOF`",{"min":1},"`$LIST`","`$NIL`"],"jitter":["`$NOF`",{"min":1},"`$BOOLEAN`","`$NIL`"],"sleep":["`$NOF`",{"min":1},"`$FUNCTION`","`$NIL`"]},"`$NIL`"],"secrets":["`$NOF`",{"min":1},{"active":["`$NOF`",{"min":1},"`$BOOLEAN`","`$NIL`"],"cache":["`$NOF`",{"min":1},"`$BOOLEAN`","`$NIL`"],"exchange":["`$NOF`",{"min":1},{"active":["`$NOF`",{"min":1},"`$BOOLEAN`","`$NIL`"],"grant":["`$NOF`",{"min":1},"`$STRING`",["`$EXACT`",""],"`$NIL`"],"method":["`$NOF`",{"min":1},"`$STRING`",["`$EXACT`",""],"`$NIL`"],"path":["`$NOF`",{"min":1},"`$STRING`",["`$EXACT`",""],"`$NIL`"],"redirect":["`$NOF`",{"min":1},"`$STRING`",["`$EXACT`",""],"`$NIL`"],"request":["`$NOF`",{"min":1},"`$STRING`",["`$EXACT`",""],"`$NIL`"],"response":["`$NOF`",{"min":1},"`$STRING`",["`$EXACT`",""],"`$NIL`"],"retries":["`$NOF`",{"min":1},"`$NUMBER`","`$NIL`"],"statuses":["`$NOF`",{"min":1},"`$LIST`","`$NIL`"],"url":["`$NOF`",{"min":1},["`$EXACT`",""],["`$LIKE`","^[Hh][Tt][Tt][Pp][Ss]?://[^/?#]"],"`$NIL`","`$NIL`"]},"`$NIL`"],"name":["`$NOF`",{"min":1},"`$STRING`",["`$EXACT`",""],"`$NIL`"],"providers":["`$NOF`",{"min":1},"`$LIST`","`$NIL`"]},"`$NIL`"],"test":["`$NOF`",{"min":1},{"active":["`$NOF`",{"min":1},"`$BOOLEAN`","`$NIL`"],"binary":["`$NOF`",{"min":1},"`$MAP`","`$NIL`"],"entity":["`$NOF`",{"min":1},"`$MAP`","`$NIL`"],"net":["`$NOF`",{"min":1},{"body":["`$NOF`",{"min":1},"`$MAP`","`$NIL`"],"error":["`$NOF`",{"min":1},{"times":["`$NOF`",{"min":1},"`$NUMBER`","`$NIL`"]},"`$NIL`"],"fail":["`$NOF`",{"min":1},{"status":["`$NOF`",{"min":1},"`$NUMBER`","`$NIL`"],"times":["`$NOF`",{"min":1},"`$NUMBER`","`$NIL`"]},"`$NIL`"],"latency":["`$NOF`",{"min":1},{"max":["`$NOF`",{"min":1},"`$NUMBER`","`$NIL`"],"min":["`$NOF`",{"min":1},"`$NUMBER`","`$NIL`"]},"`$NIL`"],"offline":["`$NOF`",{"min":1},"`$BOOLEAN`","`$NIL`"],"sleep":["`$NOF`",{"min":1},"`$FUNCTION`","`$NIL`"]},"`$NIL`"]},"`$NIL`"],"timeout":["`$NOF`",{"min":1},{"active":["`$NOF`",{"min":1},"`$BOOLEAN`","`$NIL`"],"ms":["`$NOF`",{"min":1},"`$NUMBER`","`$NIL`"],"timer":["`$NOF`",{"min":1},{"clear":["`$NOF`",{"min":1},"`$FUNCTION`","`$NIL`"],"set":["`$NOF`",{"min":1},"`$FUNCTION`","`$NIL`"]},"`$NIL`"],"now":["`$NOF`",{"min":1},"`$FUNCTION`","`$NIL`"]},"`$NIL`"]}}"#;

const ENTITYSPEC_DATA: &str = r"{}";

/// Each option in slot order: the path a caller sets it at, the earlier
/// paths and forms a caller is refused at, and its flags.
pub const OPTION: &[OptionEntry] = &[
    OptionEntry { id: r"allow.method", slot: 0, path: r"allow.method", active: true, earlier: Some(OptionEarlier { at: r"allow.method", from: r"string", code: r"option_retyped", text: r"is a list now: pass ['GET', 'POST'] in place of 'GET,POST'" }), default: Some(r#"["GET","PUT","POST","PATCH","DELETE","OPTIONS"]"#), ..OptionEntry::BLANK },
    OptionEntry { id: r"allow.op", slot: 1, path: r"allow.op", active: true, earlier: Some(OptionEarlier { at: r"allow.op", from: r"string", code: r"option_retyped", text: r"is a list now: pass ['load', 'list'] in place of 'load,list'" }), default: Some(r#"["create","update","patch","load","list","remove","command","direct","graphql"]"#), ..OptionEntry::BLANK },
    OptionEntry { id: r"apikey", slot: 2, path: r"apikey", secret: true, unused: Some(r"this API declares no credential"), default: Some(r#""""#), ..OptionEntry::BLANK },
    OptionEntry { id: r"auth", slot: 3, path: r"auth", active: true, earlier: Some(OptionEarlier { at: r"auth", from: r"null", code: r"option_retyped", text: r"is a map now: pass { active: false } in place of null" }), ..OptionEntry::BLANK },
    OptionEntry { id: r"auth.active", slot: 4, path: r"auth.active", active: true, ..OptionEntry::BLANK },
    OptionEntry { id: r"auth.basic", slot: 5, path: r"auth.basic", retired: Some(r"the API definition decides whether a scheme is HTTP Basic"), default: Some(r"false"), ..OptionEntry::BLANK },
    OptionEntry { id: r"auth.in", slot: 6, path: r"auth.in", retired: Some(r"the API definition decides where the credential is sent"), default: Some(r#""""#), ..OptionEntry::BLANK },
    OptionEntry { id: r"auth.name", slot: 7, path: r"auth.name", active: true, ..OptionEntry::BLANK },
    OptionEntry { id: r"auth.prefix", slot: 8, path: r"auth.prefix", active: true, ..OptionEntry::BLANK },
    OptionEntry { id: r"auth.scheme", slot: 9, path: r"auth.scheme", active: true, ..OptionEntry::BLANK },
    OptionEntry { id: r"base", slot: 10, path: r"base", active: true, ..OptionEntry::BLANK },
    OptionEntry { id: r"clean.active", slot: 11, path: r"clean.active", active: true, ..OptionEntry::BLANK },
    OptionEntry { id: r"clean.hint", slot: 12, path: r"clean.hint", active: true, earlier: Some(OptionEarlier { at: r"clean.hint", from: r"string", code: r"option_retyped", text: r"is an integer now: pass 2 in place of '2'" }), default: Some(r"0"), ..OptionEntry::BLANK },
    OptionEntry { id: r"clean.keys", slot: 13, path: r"clean.keys", active: true, earlier: Some(OptionEarlier { at: r"clean.keys", from: r"string", code: r"option_retyped", text: r"is a list now: pass ['key', 'secret'] in place of 'key,secret'" }), default: Some(r#"["key","secret","token","refresh","password","passwd","authorization","cookie","credential","signature"]"#), ..OptionEntry::BLANK },
    OptionEntry { id: r"clean.mask", slot: 14, path: r"clean.mask", active: true, ..OptionEntry::BLANK },
    OptionEntry { id: r"clean.min", slot: 15, path: r"clean.min", active: true, earlier: Some(OptionEarlier { at: r"clean.min", from: r"string", code: r"option_retyped", text: r"is an integer now: pass 4 in place of '4'" }), default: Some(r"4"), ..OptionEntry::BLANK },
    OptionEntry { id: r"clean.values", slot: 16, path: r"clean.values", active: true, earlier: Some(OptionEarlier { at: r"clean.values", from: r"string", code: r"option_retyped", text: r"is a list now: pass ['one', 'two'] in place of 'one,two'" }), default: Some(r"[]"), ..OptionEntry::BLANK },
    OptionEntry { id: r"client.id", slot: 17, path: r"client.id", was: &[r"feature.secrets.exchange.clientid"], active: true, secret: true, feature: Some(r"secrets"), key: Some(r"exchange.clientid"), ..OptionEntry::BLANK },
    OptionEntry { id: r"client.scope", slot: 18, path: r"client.scope", was: &[r"feature.secrets.exchange.scope"], active: true, feature: Some(r"secrets"), key: Some(r"exchange.scope"), ..OptionEntry::BLANK },
    OptionEntry { id: r"client.secret", slot: 19, path: r"client.secret", was: &[r"feature.secrets.exchange.clientsecret"], active: true, secret: true, feature: Some(r"secrets"), key: Some(r"exchange.clientsecret"), ..OptionEntry::BLANK },
    OptionEntry { id: r"entity", slot: 20, path: r"entity", retired: Some(r"no client reads it"), ..OptionEntry::BLANK },
    OptionEntry { id: r"extend", slot: 21, path: r"extend", active: true, ..OptionEntry::BLANK },
    OptionEntry { id: r"feature", slot: 22, path: r"feature", active: true, ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.debug.active", slot: 23, path: r"feature.debug.active", active: true, feature: Some(r"debug"), key: Some(r"active"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.debug.max", slot: 24, path: r"feature.debug.max", active: true, feature: Some(r"debug"), key: Some(r"max"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.debug.now", slot: 25, path: r"feature.debug.now", active: true, feature: Some(r"debug"), key: Some(r"now"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.debug.redact", slot: 26, path: r"feature.debug.redact", active: true, feature: Some(r"debug"), key: Some(r"redact"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.debug.sink", slot: 27, path: r"feature.debug.sink", was: &[r"feature.debug.onEntry"], active: true, feature: Some(r"debug"), key: Some(r"onEntry"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.debug.trace", slot: 28, path: r"feature.debug.trace", active: true, feature: Some(r"debug"), key: Some(r"trace"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.idempotency.active", slot: 29, path: r"feature.idempotency.active", active: true, feature: Some(r"idempotency"), key: Some(r"active"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.idempotency.header", slot: 30, path: r"feature.idempotency.header", active: true, feature: Some(r"idempotency"), key: Some(r"header"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.idempotency.keygen", slot: 31, path: r"feature.idempotency.keygen", active: true, feature: Some(r"idempotency"), key: Some(r"keygen"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.idempotency.methods", slot: 32, path: r"feature.idempotency.methods", active: true, feature: Some(r"idempotency"), key: Some(r"methods"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.idempotency.ops", slot: 33, path: r"feature.idempotency.ops", active: true, feature: Some(r"idempotency"), key: Some(r"ops"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.metrics.active", slot: 34, path: r"feature.metrics.active", active: true, feature: Some(r"metrics"), key: Some(r"active"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.metrics.now", slot: 35, path: r"feature.metrics.now", active: true, feature: Some(r"metrics"), key: Some(r"now"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.metrics.sink", slot: 36, path: r"feature.metrics.sink", active: true, feature: Some(r"metrics"), key: Some(r"sink"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.paging.active", slot: 37, path: r"feature.paging.active", active: true, feature: Some(r"paging"), key: Some(r"active"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.paging.limit", slot: 38, path: r"feature.paging.limit", active: true, feature: Some(r"paging"), key: Some(r"limit"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.paging.next", slot: 39, path: r"feature.paging.next", active: true, feature: Some(r"paging"), key: Some(r"next"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.paging.ops", slot: 40, path: r"feature.paging.ops", active: true, feature: Some(r"paging"), key: Some(r"ops"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.paging.param.cursor", slot: 41, path: r"feature.paging.param.cursor", was: &[r"feature.paging.cursorParam"], active: true, feature: Some(r"paging"), key: Some(r"cursorParam"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.paging.param.limit", slot: 42, path: r"feature.paging.param.limit", was: &[r"feature.paging.limitParam"], active: true, feature: Some(r"paging"), key: Some(r"limitParam"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.paging.param.page", slot: 43, path: r"feature.paging.param.page", was: &[r"feature.paging.pageParam"], active: true, feature: Some(r"paging"), key: Some(r"pageParam"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.paging.start", slot: 44, path: r"feature.paging.start", was: &[r"feature.paging.startPage"], active: true, feature: Some(r"paging"), key: Some(r"startPage"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.paging.variable.after", slot: 45, path: r"feature.paging.variable.after", was: &[r"feature.paging.afterVar"], active: true, feature: Some(r"paging"), key: Some(r"afterVar"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.paging.variable.first", slot: 46, path: r"feature.paging.variable.first", was: &[r"feature.paging.firstVar"], active: true, feature: Some(r"paging"), key: Some(r"firstVar"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.ratelimit.active", slot: 47, path: r"feature.ratelimit.active", active: true, feature: Some(r"ratelimit"), key: Some(r"active"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.ratelimit.burst", slot: 48, path: r"feature.ratelimit.burst", active: true, feature: Some(r"ratelimit"), key: Some(r"burst"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.ratelimit.now", slot: 49, path: r"feature.ratelimit.now", active: true, feature: Some(r"ratelimit"), key: Some(r"now"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.ratelimit.rate", slot: 50, path: r"feature.ratelimit.rate", active: true, feature: Some(r"ratelimit"), key: Some(r"rate"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.ratelimit.sleep", slot: 51, path: r"feature.ratelimit.sleep", active: true, feature: Some(r"ratelimit"), key: Some(r"sleep"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.retry.active", slot: 52, path: r"feature.retry.active", active: true, feature: Some(r"retry"), key: Some(r"active"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.retry.count", slot: 53, path: r"feature.retry.count", was: &[r"feature.retry.retries"], active: true, feature: Some(r"retry"), key: Some(r"retries"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.retry.delay.max", slot: 54, path: r"feature.retry.delay.max", was: &[r"feature.retry.maxDelay"], active: true, feature: Some(r"retry"), key: Some(r"maxDelay"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.retry.delay.min", slot: 55, path: r"feature.retry.delay.min", was: &[r"feature.retry.minDelay"], active: true, feature: Some(r"retry"), key: Some(r"minDelay"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.retry.factor", slot: 56, path: r"feature.retry.factor", active: true, feature: Some(r"retry"), key: Some(r"factor"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.retry.jitter", slot: 57, path: r"feature.retry.jitter", active: true, feature: Some(r"retry"), key: Some(r"jitter"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.retry.sleep", slot: 58, path: r"feature.retry.sleep", active: true, feature: Some(r"retry"), key: Some(r"sleep"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.retry.statuses", slot: 59, path: r"feature.retry.statuses", active: true, feature: Some(r"retry"), key: Some(r"statuses"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.secrets.active", slot: 60, path: r"feature.secrets.active", active: true, feature: Some(r"secrets"), key: Some(r"active"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.secrets.cache", slot: 61, path: r"feature.secrets.cache", active: true, feature: Some(r"secrets"), key: Some(r"cache"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.secrets.exchange.active", slot: 62, path: r"feature.secrets.exchange.active", active: true, feature: Some(r"secrets"), key: Some(r"exchange.active"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.secrets.exchange.grant", slot: 63, path: r"feature.secrets.exchange.grant", active: true, feature: Some(r"secrets"), key: Some(r"exchange.grant"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.secrets.exchange.method", slot: 64, path: r"feature.secrets.exchange.method", active: true, feature: Some(r"secrets"), key: Some(r"exchange.method"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.secrets.exchange.path", slot: 65, path: r"feature.secrets.exchange.path", active: true, feature: Some(r"secrets"), key: Some(r"exchange.path"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.secrets.exchange.redirect", slot: 66, path: r"feature.secrets.exchange.redirect", active: true, feature: Some(r"secrets"), key: Some(r"exchange.redirect"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.secrets.exchange.request", slot: 67, path: r"feature.secrets.exchange.request", active: true, feature: Some(r"secrets"), key: Some(r"exchange.request"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.secrets.exchange.response", slot: 68, path: r"feature.secrets.exchange.response", active: true, feature: Some(r"secrets"), key: Some(r"exchange.response"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.secrets.exchange.retries", slot: 69, path: r"feature.secrets.exchange.retries", active: true, feature: Some(r"secrets"), key: Some(r"exchange.retries"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.secrets.exchange.statuses", slot: 70, path: r"feature.secrets.exchange.statuses", active: true, feature: Some(r"secrets"), key: Some(r"exchange.statuses"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.secrets.exchange.url", slot: 71, path: r"feature.secrets.exchange.url", active: true, feature: Some(r"secrets"), key: Some(r"exchange.url"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.secrets.name", slot: 72, path: r"feature.secrets.name", active: true, feature: Some(r"secrets"), key: Some(r"name"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.secrets.providers", slot: 73, path: r"feature.secrets.providers", active: true, feature: Some(r"secrets"), key: Some(r"providers"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.test.active", slot: 74, path: r"feature.test.active", active: true, feature: Some(r"test"), key: Some(r"active"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.test.binary", slot: 75, path: r"feature.test.binary", active: true, feature: Some(r"test"), key: Some(r"binary"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.test.entity", slot: 76, path: r"feature.test.entity", active: true, feature: Some(r"test"), key: Some(r"entity"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.test.net.body", slot: 77, path: r"feature.test.net.body", active: true, feature: Some(r"test"), key: Some(r"net.body"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.test.net.error.times", slot: 78, path: r"feature.test.net.error.times", was: &[r"feature.test.net.errorTimes"], active: true, feature: Some(r"test"), key: Some(r"net.errorTimes"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.test.net.fail.status", slot: 79, path: r"feature.test.net.fail.status", was: &[r"feature.test.net.failStatus"], active: true, feature: Some(r"test"), key: Some(r"net.failStatus"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.test.net.fail.times", slot: 80, path: r"feature.test.net.fail.times", was: &[r"feature.test.net.failTimes"], active: true, feature: Some(r"test"), key: Some(r"net.failTimes"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.test.net.latency.max", slot: 81, path: r"feature.test.net.latency.max", active: true, feature: Some(r"test"), key: Some(r"net.latency.max"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.test.net.latency.min", slot: 82, path: r"feature.test.net.latency.min", active: true, earlier: Some(OptionEarlier { at: r"feature.test.net.latency", from: r"number", code: r"option_retyped", text: r"is a map now: pass { min: 20, max: 20 } in place of 20" }), feature: Some(r"test"), key: Some(r"net.latency.min"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.test.net.offline", slot: 83, path: r"feature.test.net.offline", active: true, feature: Some(r"test"), key: Some(r"net.offline"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.test.net.sleep", slot: 84, path: r"feature.test.net.sleep", active: true, feature: Some(r"test"), key: Some(r"net.sleep"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.timeout.active", slot: 85, path: r"feature.timeout.active", active: true, feature: Some(r"timeout"), key: Some(r"active"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.timeout.ms", slot: 86, path: r"feature.timeout.ms", active: true, feature: Some(r"timeout"), key: Some(r"ms"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.timeout.now", slot: 87, path: r"feature.timeout.now", active: true, feature: Some(r"timeout"), key: Some(r"now"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.timeout.timer.clear", slot: 88, path: r"feature.timeout.timer.clear", was: &[r"feature.timeout.clearTimer"], active: true, feature: Some(r"timeout"), key: Some(r"clearTimer"), ..OptionEntry::BLANK },
    OptionEntry { id: r"feature.timeout.timer.set", slot: 89, path: r"feature.timeout.timer.set", was: &[r"feature.timeout.setTimer"], active: true, feature: Some(r"timeout"), key: Some(r"setTimer"), ..OptionEntry::BLANK },
    OptionEntry { id: r"headers", slot: 90, path: r"headers", active: true, ..OptionEntry::BLANK },
    OptionEntry { id: r"key.id", slot: 91, path: r"key.id", was: &[r"apikey"], secret: true, unused: Some(r"this API declares no credential"), default: Some(r#""""#), ..OptionEntry::BLANK },
    OptionEntry { id: r"key.secret", slot: 92, path: r"key.secret", was: &[r"secret"], secret: true, unused: Some(r"this API declares no credential"), default: Some(r#""""#), ..OptionEntry::BLANK },
    OptionEntry { id: r"limit.buffer", slot: 93, path: r"limit.buffer", was: &[r"maxBuffer"], active: true, ..OptionEntry::BLANK },
    OptionEntry { id: r"params", slot: 94, path: r"params", active: true, ..OptionEntry::BLANK },
    OptionEntry { id: r"password", slot: 95, path: r"password", was: &[r"secret"], secret: true, unused: Some(r"this API declares no credential"), default: Some(r#""""#), ..OptionEntry::BLANK },
    OptionEntry { id: r"path.prefix", slot: 96, path: r"path.prefix", was: &[r"prefix"], active: true, ..OptionEntry::BLANK },
    OptionEntry { id: r"path.suffix", slot: 97, path: r"path.suffix", was: &[r"suffix"], active: true, ..OptionEntry::BLANK },
    OptionEntry { id: r"refresh", slot: 98, path: r"refresh", was: &[r"feature.secrets.exchange.refresh"], active: true, secret: true, feature: Some(r"secrets"), key: Some(r"exchange.refresh"), ..OptionEntry::BLANK },
    OptionEntry { id: r"server.name", slot: 99, path: r"server.name", active: true, earlier: Some(OptionEarlier { at: r"server", from: r"string", code: r"option_moved", text: r"has moved: set server.name instead" }), ..OptionEntry::BLANK },
    OptionEntry { id: r"server.variable", slot: 100, path: r"server.variable", active: true, earlier: Some(OptionEarlier { at: r"server", from: r"map", code: r"option_moved", text: r"has moved: set server.variable instead" }), ..OptionEntry::BLANK },
    OptionEntry { id: r"system.fetch", slot: 101, path: r"system.fetch", active: true, ..OptionEntry::BLANK },
    OptionEntry { id: r"system.nonce", slot: 102, path: r"system.nonce", active: true, ..OptionEntry::BLANK },
    OptionEntry { id: r"system.now", slot: 103, path: r"system.now", active: true, ..OptionEntry::BLANK },
    OptionEntry { id: r"test.active", slot: 104, path: r"test.active", active: true, ..OptionEntry::BLANK },
    OptionEntry { id: r"test.entity", slot: 105, path: r"test.entity", retired: Some(r"no client reads it, and the test feature reads its own entity option"), ..OptionEntry::BLANK },
    OptionEntry { id: r"tls.ca", slot: 106, path: r"tls.ca", active: true, ..OptionEntry::BLANK },
    OptionEntry { id: r"tls.fingerprint", slot: 107, path: r"tls.fingerprint", active: true, ..OptionEntry::BLANK },
    OptionEntry { id: r"token", slot: 108, path: r"token", was: &[r"apikey"], secret: true, unused: Some(r"this API declares no credential"), default: Some(r#""""#), ..OptionEntry::BLANK },
    OptionEntry { id: r"username", slot: 109, path: r"username", was: &[r"apikey"], secret: true, unused: Some(r"this API declares no credential"), default: Some(r#""""#), ..OptionEntry::BLANK },
    OptionEntry { id: r"utility", slot: 110, path: r"utility", active: true, ..OptionEntry::BLANK },
];

/// The option spec make_options validates client options against.
///
/// Unreachable on error: the constant is generated by a JSON serialiser and
/// never edited by hand. Panicking beats returning an empty spec, which would
/// validate everything and fail far from the cause.
pub fn make_optspec() -> Value {
    json_parse(OPTSPEC_DATA).expect("VoxgigSolardemo: embedded option spec is not valid JSON")
}

/// Per-entity data and request specs, keyed by entity name.
pub fn make_entityspec() -> Value {
    json_parse(ENTITYSPEC_DATA).expect("VoxgigSolardemo: embedded entity spec is not valid JSON")
}

// SHARED SPECS, the shape core::config::shared_config uses and for the same
// reasons: the spec is read on every client construction and never mutated,
// so a per-call parse would be pure waste — and THREAD-LOCAL rather than
// global, because Value is Rc/RefCell-backed and so is neither Send nor Sync.
// The clone is an Rc bump, not a deep copy.
//
// The returned Value SHARES its nodes: treat it as read-only. make_options
// validates AGAINST the spec and writes into the options, never into the spec.
thread_local! {
    static SHARED_OPTSPEC: Value = make_optspec();
    static SHARED_ENTITYSPEC: Value = make_entityspec();
}

/// The per-thread option spec, built once on first use.
pub fn optspec() -> Value {
    SHARED_OPTSPEC.with(|s| s.clone())
}

/// The per-thread entity specs, built once on first use.
pub fn entityspec() -> Value {
    SHARED_ENTITYSPEC.with(|s| s.clone())
}
