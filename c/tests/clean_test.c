// Generated canary sweep (see TestClean_c): no credential and no body of
// bytes leaves the SDK in any form, and the sweep can see either when clean
// is switched off.

#include "ctest.h"

#include <ctype.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>

// Generated: the credential's wire placement is fixed when the SDK is built.
static const bool AUTH_SUPPRESSED = true;
static const char* AUTH_WHERE = "header";
static const char* AUTH_NAME = "authorization";

// The diagnostic features this SDK ships.
static const char* FEATURES[] = { "debug", "metrics", NULL };

static const char* CANARY_APIKEY = "CANARY-APIKEY-k9x2m7q4p1";
static const char* CANARY_SECRET = "CANARY-SECRET-w3e8r5t2y6";
static const char* CANARY_HEADER = "CANARY-HEADER-z1x4c7v0b3";
static const char* CANARY_VALUE = "CANARY-VALUE-n5m8b2v9c4";

static const char* MASK = "[redacted]";

// The marker a body of bytes carries.
static const char* CONTENT = "CANARY-CONTENT-b7n3v9x1c5";

// The marker a response of bytes carries, as the default transport hands
// such a body on: read into text, and marked unreadable.
static const char* RESPONSE = "CANARY-RESPONSE-k2m8q4w6z0";

// The sweep's own encoders: a leak of an encoded form must not hide behind
// the SDK's encoder.
static char* b64(const char* in) {
  static const char ALPHABET[] =
    "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
  size_t n = strlen(in);
  char* out = (char*)malloc((n + 2) / 3 * 4 + 1);
  size_t o = 0;
  for (size_t i = 0; i < n; i += 3) {
    unsigned int v = (unsigned char)in[i] << 16;
    if (i + 1 < n) v |= (unsigned int)(unsigned char)in[i + 1] << 8;
    if (i + 2 < n) v |= (unsigned int)(unsigned char)in[i + 2];
    out[o++] = ALPHABET[(v >> 18) & 0x3f];
    out[o++] = ALPHABET[(v >> 12) & 0x3f];
    out[o++] = (i + 1 < n) ? ALPHABET[(v >> 6) & 0x3f] : '=';
    out[o++] = (i + 2 < n) ? ALPHABET[v & 0x3f] : '=';
  }
  out[o] = '\0';
  return out;
}

static char* pct(const char* in) {
  size_t n = strlen(in);
  char* out = (char*)malloc(n * 3 + 1);
  size_t o = 0;
  for (size_t i = 0; i < n; i++) {
    unsigned char c = (unsigned char)in[i];
    if (isalnum(c) || strchr("-_.!~*'()", c)) {
      out[o++] = (char)c;
    } else {
      o += (size_t)sprintf(out + o, "%%%02X", c);
    }
  }
  out[o] = '\0';
  return out;
}

// Every other credential record holds a canary of its own, which the client
// registers by the record's secret flag, wherever the model moves it.
#define MAX_RECORDS 16
static const char* RECORD_IDS[MAX_RECORDS];
static char* RECORDS[MAX_RECORDS];
static size_t NRECORDS = 0;

static void build_records(void) {
  voxgig_value* filled = credential(CANARY_APIKEY, CANARY_SECRET, NULL);
  for (size_t i = 0; i < OPTION_COUNT && NRECORDS < MAX_RECORDS; i++) {
    const OptionEntry* e = &OPTION_ENTRIES[i];
    if (!e->active || !e->secret || option_lookup(filled, ct_setting_path(e->id), NULL)) continue;
    char bare[128];
    size_t n = 0;
    for (const char* c = e->id; '\0' != *c && n + 1 < sizeof(bare); c++) {
      if (isalnum((unsigned char)*c)) bare[n++] = *c;
    }
    bare[n] = '\0';
    char* canary = (char*)malloc(n + 40);
    sprintf(canary, "CANARY-RECORD%zu-%s-q7w3e1", NRECORDS, bare);
    RECORD_IDS[NRECORDS] = e->id;
    RECORDS[NRECORDS++] = canary;
  }
}

// The same options with every other credential record's canary.
static voxgig_value* recorded(voxgig_value* opts) {
  for (size_t i = 0; i < NRECORDS; i++) {
    place(opts, ct_setting_path(RECORD_IDS[i]), v_str(RECORDS[i]), false);
  }
  return opts;
}

// Every form a canary can travel in.
static const char* FORMS[13 + 3 * MAX_RECORDS];
static size_t NFORMS = 0;

static void build_forms(void) {
  const char* canaries[4] = { CANARY_APIKEY, CANARY_SECRET, CANARY_HEADER, CANARY_VALUE };
  for (int i = 0; i < 4; i++) {
    FORMS[NFORMS++] = canaries[i];
    FORMS[NFORMS++] = b64(canaries[i]);
    FORMS[NFORMS++] = pct(canaries[i]);
  }
  char pair[256];
  snprintf(pair, sizeof(pair), "%s:%s", CANARY_APIKEY, CANARY_SECRET);
  FORMS[NFORMS++] = b64(pair);
  build_records();
  for (size_t i = 0; i < NRECORDS; i++) {
    FORMS[NFORMS++] = RECORDS[i];
    FORMS[NFORMS++] = b64(RECORDS[i]);
    FORMS[NFORMS++] = pct(RECORDS[i]);
  }
}

// A marker as bytes are copied: a list of byte values, hex, base64.
typedef struct {
  const char* text;
  char values[128];
  char hex[64];
  char hex_upper[64];
  char* b64;
} Marker;

static Marker CONTENT_FORMS;
static Marker RESPONSE_FORMS;

static void build_marker(Marker* m, const char* text) {
  size_t n = strlen(text);
  size_t v = 0;
  m->text = text;
  for (size_t i = 0; i < n; i++) {
    unsigned int c = (unsigned char)text[i];
    v += (size_t)sprintf(m->values + v, i ? ",%u" : "%u", c);
    sprintf(m->hex + 2 * i, "%02x", c);
    sprintf(m->hex_upper + 2 * i, "%02X", c);
  }
  m->b64 = b64(text);
}

static void build_content_forms(void) {
  build_marker(&CONTENT_FORMS, CONTENT);
  build_marker(&RESPONSE_FORMS, RESPONSE);
}

typedef struct {
  const char* name;
  char* text;
} Sink;

static Sink* SINKS = NULL;
static size_t NSINKS = 0;
static size_t CAPSINKS = 0;

static void push(const char* name, char* text) {
  if (NSINKS == CAPSINKS) {
    CAPSINKS = CAPSINKS ? CAPSINKS * 2 : 64;
    SINKS = (Sink*)realloc(SINKS, CAPSINKS * sizeof(Sink));
  }
  SINKS[NSINKS].name = name;
  SINKS[NSINKS].text = text ? text : strdup("");
  NSINKS++;
}

static void push_value(const char* name, voxgig_value* val) {
  push(name, voxgig_jsonify(val, NULL));
  push(name, voxgig_stringify(val, -1));
}

static void push_error(const char* name, PNError* err) {
  push(name, strdup(err->msg ? err->msg : ""));
  push(name, pn_error_str(err));
  push(name, voxgig_jsonify(err->spec, NULL));
  push(name, voxgig_jsonify(err->result, NULL));
}

// The name a capture files its records under.
static void* tag(const char* name) {
  return (void*)name;
}

static voxgig_value* capture_fn(void* ud, voxgig_value* arg) {
  push_value((const char*)ud, arg);
  return v_undef();
}

// Captures the serialised context from inside the pipeline: what a hook
// author would hand to a logger.
typedef struct {
  Feature base;
} CaptureFeature;

static const char* capture_name(Feature* f) { (void)f; return "capture"; }
static bool capture_active(Feature* f) { (void)f; return true; }
static voxgig_value* capture_add_options(Feature* f) { (void)f; return NULL; }
static void capture_init(Feature* f, Context* ctx, voxgig_value* options) {
  (void)f; (void)ctx; (void)options;
}
static void capture_hook(Feature* f, const char* name, Context* ctx) {
  (void)f;
  if (0 == strcmp(name, "PreRequest") || 0 == strcmp(name, "PreResponse") ||
      0 == strcmp(name, "PreUnexpected")) {
    push("ctx", context_str(ctx));
    push_value("ctx", context_to_value(ctx));
  }
}

static const FeatureVT CAPTURE_VT = {
  capture_name, capture_active, capture_add_options, capture_init, capture_hook, NULL,
};

// A feature that fails the operation from inside the pipeline, quoting the
// request it saw. A C hook has no error return, so it fails the result: an
// error make_error receives from a hook, not from the pipeline. For the same
// reason there is no variant failing in PreUnexpected: make_error has built
// and cleaned the error it returns before that hook runs.
static const char* throw_name(Feature* f) { (void)f; return "throwhook"; }
static void throw_hook(Feature* f, const char* name, Context* ctx) {
  (void)f;
  if (0 != strcmp(name, "PreResponse") || !ctx->result) return;
  char* spec = voxgig_jsonify(ctx->spec ? spec_to_value(ctx->spec) : v_undef(), NULL);
  char msg[4096];
  snprintf(msg, sizeof(msg), "hook saw %s", spec ? spec : "");
  ctx->result->err = context_make_error(ctx, "hook", msg);
}

static const FeatureVT THROW_VT = {
  throw_name, capture_active, capture_add_options, capture_init, throw_hook, NULL,
};

// A feature that refuses the operation with the SDK's own error, as rbac
// does, whose code quotes a registered value; it records the error
// PreUnexpected hands a hook.
static const char* deny_name(Feature* f) { (void)f; return "denyhook"; }
static void deny_hook(Feature* f, const char* name, Context* ctx) {
  (void)f;
  if (0 == strcmp(name, "PrePoint")) {
    char code[128];
    snprintf(code, sizeof(code), "denied:%s", CANARY_VALUE);
    ctx_out_set_point_err(ctx, context_make_error(ctx, code, "denied"));
  } else if (0 == strcmp(name, "PreUnexpected") && ctx->ctrl && ctx->ctrl->err) {
    push_error("error", ctx->ctrl->err);
  }
}

static const FeatureVT DENY_VT = {
  deny_name, capture_active, capture_add_options, capture_init, deny_hook, NULL,
};

// A stream that succeeds, so the pipeline's terminal step never runs. A C
// stream producer has no error channel, so no stream fails.
static voxgig_value* streamok_items(void* ud) {
  voxgig_value* data = (voxgig_value*)ud;
  voxgig_value* out = v_list();
  if (voxgig_is_list(data)) {
    voxgig_list* l = voxgig_as_list(data);
    for (size_t i = 0; i < l->len; i++) {
      voxgig_list_push(voxgig_as_list(out), voxgig_retain(l->items[i]));
    }
  } else if (!v_is_noval(data) && !v_is_null(data)) {
    voxgig_list_push(voxgig_as_list(out), voxgig_retain(data));
  }
  return out;
}

static const char* streamok_name(Feature* f) { (void)f; return "streamok"; }
static void streamok_hook(Feature* f, const char* name, Context* ctx) {
  (void)f;
  if (0 != strcmp(name, "PreDone") || !ctx->result) return;
  ctx->result->stream = streamok_items;
  ctx->result->stream_ud = v_share(ctx->result->resdata);
}

static const FeatureVT STREAMOK_VT = {
  streamok_name, capture_active, capture_add_options, capture_init, streamok_hook, NULL,
};

// SC_BYTES plus a status answers with that status and a body of bytes.
enum { SC_OK = 0, SC_NOTFOUND, SC_SERVER, SC_TRANSPORT, SC_NOTJSON, SC_COUNT, SC_BYTES = 1000 };
static const char* SC_NAMES[] = { "ok", "notfound", "server", "transport", "notjson" };

static voxgig_value* response(int status, voxgig_value* data, const char* hk, const char* hv) {
  voxgig_value* headers = cmap(1, "content-type", v_str("application/json"));
  if (hk) setp(headers, hk, v_str(hv));
  return cmap(5,
    "status", v_num((double)status),
    "statusText", v_str(status < 400 ? "OK" : "ERR"),
    "headers", headers,
    "body", v_str(voxgig_jsonify(data, NULL)),
    "json", json_thunk(data));
}

// A response of bytes under the type it declares.
static voxgig_value* bytes_response(int status, const char* type) {
  return cmap(6,
    "status", v_num((double)status),
    "statusText", v_str(status < 400 ? "OK" : "ERR"),
    "headers", cmap(1, "content-type", v_str(type)),
    "body", v_str(RESPONSE),
    "json", json_thunk(v_undef()),
    "unreadable", v_bool(true));
}

static voxgig_value* respond(int sc, const char* url) {
  if (SC_BYTES <= sc) return bytes_response(sc - SC_BYTES, "audio/wav");
  switch (sc) {
    case SC_OK:
      return response(200, cmap(2, "id", v_str("i1"), "name", v_str("n1")),
                      "x-session-token", "RESP-TOKEN-a1b2c3d4e5");
    case SC_NOTFOUND:
      return response(404, cmap(1, "error", v_str("no such record")), NULL, NULL);
    case SC_SERVER:
      return response(500, cmap(1, "error", v_str("boom")), NULL, NULL);
    case SC_TRANSPORT: {
      char msg[2048];
      snprintf(msg, sizeof(msg), "socket hang up (URL was: \"%s\")", url);
      return cmap(1, "__err__", v_str(msg));
    }
    default:
      return cmap(5,
        "status", v_num(200),
        "statusText", v_str("OK"),
        "headers", v_map(),
        "body", v_str("<html>"),
        "json", json_thunk(v_undef()));
  }
}

// The body the transport was last handed: where the bytes are meant to
// arrive, whole.
static voxgig_value* SENT = NULL;

// The transport seam: system.fetch is called with [url, fetchdef].
static voxgig_value* transport_fn(void* ud, voxgig_value* args) {
  int sc = (int)(intptr_t)ud;
  const char* url = "";
  if (voxgig_is_list(args) && 0 < voxgig_as_list(args)->len) {
    voxgig_value* u = voxgig_as_list(args)->items[0];
    if (voxgig_is_string(u)) url = voxgig_as_string(u);
  }
  if (voxgig_is_list(args) && 1 < voxgig_as_list(args)->len) {
    SENT = getp(voxgig_as_list(args)->items[1], "body");
  }
  return respond(sc, url);
}

// The options the set of a default client binds, its credential's first.
static size_t keys(const char* ids[CT_SET_IDS + 1]) {
  return set_ids(set_of(v_map()), ids);
}

// The values a sweep's client registers. Where the client takes no
// credential, nothing else registers the credential canary the scenarios quote.
static voxgig_value* values(void) {
  const char* ids[CT_SET_IDS + 1];
  voxgig_value* out = clist(1, v_str(CANARY_VALUE));
  if (0 == keys(ids)) voxgig_list_push(voxgig_as_list(out), v_str(CANARY_APIKEY));
  return out;
}

// The credential canaries at the options the first set binds, the second
// only where asked, and the rest.
static voxgig_value* canaried(bool second, voxgig_value* rest) {
  voxgig_value* opts = credential(CANARY_APIKEY, second ? CANARY_SECRET : NULL, NULL);
  voxgig_map* m = voxgig_is_map(rest) ? voxgig_as_map(rest) : NULL;
  for (size_t i = 0; NULL != m && i < m->len; i++) place(opts, m->entries[i].key, m->entries[i].value, false);
  return opts;
}

// Offline, as every generated suite is: test mode resolves a required server
// variable to test-<name>, and with the test feature off the scenario's own
// transport answers. A construction that fails aborts, which no harness can
// catch, so the option is the guard.
static voxgig_value* offline(voxgig_value* opts) {
  if (voxgig_is_map(getpath2(shared_config(), "feature", "test")) &&
      !option_lookup(opts, "feature.test.active", NULL)) {
    place(opts, "feature.test.active", v_bool(false), false);
  }
  setp(opts, "test", cmap(1, "active", v_bool(true)));
  return at_path(opts);
}

// A set that only signs places no credential in the request: its signature
// is written on the transport's own copy, which no diagnostic reads.
static bool signing(void) {
  VoxgigSolardemoSDK* sdk = voxgigsolardemo_sdk_new(offline(canaried(true, NULL)), NULL);
  voxgig_value* opts = at_home(sdk_options(sdk));
  voxgig_value* name = getpath2(opts, "auth", "scheme");
  voxgig_list* all = ct_sets();
  for (size_t i = 0; NULL != all && i < all->len; i++) {
    if (!voxgig_is_string(name) || !v_str_eq(getp(all->items[i], "name"), voxgig_as_string(name))) continue;
    voxgig_list* held = ct_set_schemes(all->items[i]);
    bool signs = NULL != held;
    for (size_t j = 0; signs && j < held->len; j++) signs = v_str_eq(getp(held->items[j], "kind"), "hmac");
    return signs;
  }
  return false;
}

// The diagnostic features, each with a capturing sink.
static voxgig_value* diagnostics(void) {
  voxgig_value* feature = v_map();
  for (size_t i = 0; FEATURES[i]; i++) {
    const char* name = FEATURES[i];
    voxgig_value* fopts = cmap(1, "active", v_bool(true));
    if (0 == strcmp(name, "log")) setp(fopts, "logger", vfn(capture_fn, tag("log")));
    else if (0 == strcmp(name, "debug")) {
      setp(fopts, "sink", vfn(capture_fn, tag("debug")));
      setp(fopts, "trace", v_bool(true));
    }
    else if (0 == strcmp(name, "audit")) setp(fopts, "sink", vfn(capture_fn, tag("audit")));
    else if (0 == strcmp(name, "telemetry")) setp(fopts, "exporter", vfn(capture_fn, tag("telemetry")));
    else if (0 == strcmp(name, "cost")) setp(fopts, "sink", vfn(capture_fn, tag("cost")));
    setp(feature, name, fopts);
  }
  return feature;
}

static voxgig_value* clean_block(voxgig_value* cleanopts) {
  voxgig_value* clean = cmap(1, "values", values());
  if (voxgig_is_map(cleanopts)) {
    voxgig_map* m = voxgig_as_map(cleanopts);
    for (size_t i = 0; i < m->len; i++) {
      setp(clean, m->entries[i].key, voxgig_retain(m->entries[i].value));
    }
  }
  return clean;
}

static void extend(VoxgigSolardemoSDK* sdk, Feature* extra) {
  // C options are pure data, so the extension feature is added after
  // construction (the `extend` option of the ts client).
  CaptureFeature* cf = (CaptureFeature*)calloc(1, sizeof(CaptureFeature));
  cf->base.vt = &CAPTURE_VT;
  sdk_features_push(sdk, (Feature*)cf);
  if (extra) sdk_features_push(sdk, extra);
}

static VoxgigSolardemoSDK* make_sdk_with(int sc, voxgig_value* cleanopts, Feature* extra,
    voxgig_value* auth) {
  voxgig_value* feature = diagnostics();
  voxgig_value* clean = clean_block(cleanopts);

  voxgig_value* opts = recorded(canaried(true, cmap(4,
    "headers", cmap(1, "X-Custom-Token", v_str(CANARY_HEADER)),
    "clean", clean,
    "feature", feature,
    "system", cmap(1, "fetch", vfn(transport_fn, (void*)(intptr_t)sc)))));
  if (auth) setp(opts, "auth", auth);
  VoxgigSolardemoSDK* sdk = voxgigsolardemo_sdk_new(offline(opts), NULL);
  extend(sdk, extra);
  return sdk;
}

static VoxgigSolardemoSDK* make_sdk(int sc, voxgig_value* cleanopts, Feature* extra) {
  return make_sdk_with(sc, cleanopts, extra, NULL);
}

// What the operation returned, and the match its entity then holds.
typedef PNError* (*Drive)(VoxgigSolardemoSDK* sdk, voxgig_value* mtch, voxgig_value* ctrl, voxgig_value** out,
    voxgig_value** match);
typedef voxgig_value* (*Streamer)(VoxgigSolardemoSDK* sdk, voxgig_value* mtch, voxgig_value* callopts, PNError** err);

static PNError* drive_moon_list(VoxgigSolardemoSDK* sdk, voxgig_value* mtch, voxgig_value* ctrl, voxgig_value** out,
    voxgig_value** match) {
  PNError* err = NULL;
  Entity* e = voxgigsolardemo_moon(sdk, NULL);
  Entity** items = e->vt->list(e, mtch, ctrl, &err);
  if (match) *match = e->vt->matchv(e, NULL);
  if (err) return err;
  voxgig_value* list = v_list();
  for (size_t i = 0; items && items[i]; i++) {
    voxgig_list_push(voxgig_as_list(list), items[i]->vt->data(items[i], NULL));
  }
  *out = list;
  return NULL;
}

static PNError* drive_moon_load(VoxgigSolardemoSDK* sdk, voxgig_value* mtch, voxgig_value* ctrl, voxgig_value** out,
    voxgig_value** match) {
  PNError* err = NULL;
  Entity* e = voxgigsolardemo_moon(sdk, NULL);
  Entity* r = e->vt->load(e, mtch, ctrl, &err);
  if (match) *match = e->vt->matchv(e, NULL);
  if (err) return err;
  *out = r ? r->vt->data(r, NULL) : v_undef();
  return NULL;
}

static PNError* drive_moon_create(VoxgigSolardemoSDK* sdk, voxgig_value* mtch, voxgig_value* ctrl, voxgig_value** out,
    voxgig_value** match) {
  PNError* err = NULL;
  Entity* e = voxgigsolardemo_moon(sdk, NULL);
  Entity* r = e->vt->create(e, mtch, ctrl, &err);
  if (match) *match = e->vt->matchv(e, NULL);
  if (err) return err;
  *out = r ? r->vt->data(r, NULL) : v_undef();
  return NULL;
}

static PNError* drive_moon_update(VoxgigSolardemoSDK* sdk, voxgig_value* mtch, voxgig_value* ctrl, voxgig_value** out,
    voxgig_value** match) {
  PNError* err = NULL;
  Entity* e = voxgigsolardemo_moon(sdk, NULL);
  Entity* r = e->vt->update(e, mtch, ctrl, &err);
  if (match) *match = e->vt->matchv(e, NULL);
  if (err) return err;
  *out = r ? r->vt->data(r, NULL) : v_undef();
  return NULL;
}

static PNError* drive_moon_remove(VoxgigSolardemoSDK* sdk, voxgig_value* mtch, voxgig_value* ctrl, voxgig_value** out,
    voxgig_value** match) {
  PNError* err = NULL;
  Entity* e = voxgigsolardemo_moon(sdk, NULL);
  Entity* r = e->vt->remove(e, mtch, ctrl, &err);
  if (match) *match = e->vt->matchv(e, NULL);
  if (err) return err;
  *out = r ? r->vt->data(r, NULL) : v_undef();
  return NULL;
}

static PNError* drive_planet_list(VoxgigSolardemoSDK* sdk, voxgig_value* mtch, voxgig_value* ctrl, voxgig_value** out,
    voxgig_value** match) {
  PNError* err = NULL;
  Entity* e = voxgigsolardemo_planet(sdk, NULL);
  Entity** items = e->vt->list(e, mtch, ctrl, &err);
  if (match) *match = e->vt->matchv(e, NULL);
  if (err) return err;
  voxgig_value* list = v_list();
  for (size_t i = 0; items && items[i]; i++) {
    voxgig_list_push(voxgig_as_list(list), items[i]->vt->data(items[i], NULL));
  }
  *out = list;
  return NULL;
}

static PNError* drive_planet_load(VoxgigSolardemoSDK* sdk, voxgig_value* mtch, voxgig_value* ctrl, voxgig_value** out,
    voxgig_value** match) {
  PNError* err = NULL;
  Entity* e = voxgigsolardemo_planet(sdk, NULL);
  Entity* r = e->vt->load(e, mtch, ctrl, &err);
  if (match) *match = e->vt->matchv(e, NULL);
  if (err) return err;
  *out = r ? r->vt->data(r, NULL) : v_undef();
  return NULL;
}

static PNError* drive_planet_create(VoxgigSolardemoSDK* sdk, voxgig_value* mtch, voxgig_value* ctrl, voxgig_value** out,
    voxgig_value** match) {
  PNError* err = NULL;
  Entity* e = voxgigsolardemo_planet(sdk, NULL);
  Entity* r = e->vt->create(e, mtch, ctrl, &err);
  if (match) *match = e->vt->matchv(e, NULL);
  if (err) return err;
  *out = r ? r->vt->data(r, NULL) : v_undef();
  return NULL;
}

static PNError* drive_planet_update(VoxgigSolardemoSDK* sdk, voxgig_value* mtch, voxgig_value* ctrl, voxgig_value** out,
    voxgig_value** match) {
  PNError* err = NULL;
  Entity* e = voxgigsolardemo_planet(sdk, NULL);
  Entity* r = e->vt->update(e, mtch, ctrl, &err);
  if (match) *match = e->vt->matchv(e, NULL);
  if (err) return err;
  *out = r ? r->vt->data(r, NULL) : v_undef();
  return NULL;
}

static PNError* drive_planet_remove(VoxgigSolardemoSDK* sdk, voxgig_value* mtch, voxgig_value* ctrl, voxgig_value** out,
    voxgig_value** match) {
  PNError* err = NULL;
  Entity* e = voxgigsolardemo_planet(sdk, NULL);
  Entity* r = e->vt->remove(e, mtch, ctrl, &err);
  if (match) *match = e->vt->matchv(e, NULL);
  if (err) return err;
  *out = r ? r->vt->data(r, NULL) : v_undef();
  return NULL;
}

static voxgig_value* drive_moon_list_stream(VoxgigSolardemoSDK* sdk, voxgig_value* mtch, voxgig_value* callopts, PNError** err) {
  return moon_stream(voxgigsolardemo_moon(sdk, NULL), "list", mtch, callopts, err);
}

static voxgig_value* drive_moon_load_stream(VoxgigSolardemoSDK* sdk, voxgig_value* mtch, voxgig_value* callopts, PNError** err) {
  return moon_stream(voxgigsolardemo_moon(sdk, NULL), "load", mtch, callopts, err);
}

static voxgig_value* drive_moon_create_stream(VoxgigSolardemoSDK* sdk, voxgig_value* mtch, voxgig_value* callopts, PNError** err) {
  return moon_stream(voxgigsolardemo_moon(sdk, NULL), "create", mtch, callopts, err);
}

static voxgig_value* drive_moon_update_stream(VoxgigSolardemoSDK* sdk, voxgig_value* mtch, voxgig_value* callopts, PNError** err) {
  return moon_stream(voxgigsolardemo_moon(sdk, NULL), "update", mtch, callopts, err);
}

static voxgig_value* drive_moon_remove_stream(VoxgigSolardemoSDK* sdk, voxgig_value* mtch, voxgig_value* callopts, PNError** err) {
  return moon_stream(voxgigsolardemo_moon(sdk, NULL), "remove", mtch, callopts, err);
}

static voxgig_value* drive_planet_list_stream(VoxgigSolardemoSDK* sdk, voxgig_value* mtch, voxgig_value* callopts, PNError** err) {
  return planet_stream(voxgigsolardemo_planet(sdk, NULL), "list", mtch, callopts, err);
}

static voxgig_value* drive_planet_load_stream(VoxgigSolardemoSDK* sdk, voxgig_value* mtch, voxgig_value* callopts, PNError** err) {
  return planet_stream(voxgigsolardemo_planet(sdk, NULL), "load", mtch, callopts, err);
}

static voxgig_value* drive_planet_create_stream(VoxgigSolardemoSDK* sdk, voxgig_value* mtch, voxgig_value* callopts, PNError** err) {
  return planet_stream(voxgigsolardemo_planet(sdk, NULL), "create", mtch, callopts, err);
}

static voxgig_value* drive_planet_update_stream(VoxgigSolardemoSDK* sdk, voxgig_value* mtch, voxgig_value* callopts, PNError** err) {
  return planet_stream(voxgigsolardemo_planet(sdk, NULL), "update", mtch, callopts, err);
}

static voxgig_value* drive_planet_remove_stream(VoxgigSolardemoSDK* sdk, voxgig_value* mtch, voxgig_value* callopts, PNError** err) {
  return planet_stream(voxgigsolardemo_planet(sdk, NULL), "remove", mtch, callopts, err);
}

// Generated: every CRUD operation of every active entity, list and load
// first (they need no body), with the path parameters its points declare.
static const struct { const char* name; Drive fn; Streamer stream; const char* params[16]; } CANDIDATES[] = {
  { "moon.list", drive_moon_list, drive_moon_list_stream, { "planet_id", NULL } },
  { "moon.load", drive_moon_load, drive_moon_load_stream, { "id", "planet_id", NULL } },
  { "moon.create", drive_moon_create, drive_moon_create_stream, { "planet_id", NULL } },
  { "moon.update", drive_moon_update, drive_moon_update_stream, { "id", "planet_id", NULL } },
  { "moon.remove", drive_moon_remove, drive_moon_remove_stream, { "id", "planet_id", NULL } },
  { "planet.list", drive_planet_list, drive_planet_list_stream, { NULL } },
  { "planet.load", drive_planet_load, drive_planet_load_stream, { "id", NULL } },
  { "planet.create", drive_planet_create, drive_planet_create_stream, { "id", NULL } },
  { "planet.update", drive_planet_update, drive_planet_update_stream, { "id", NULL } },
  { "planet.remove", drive_planet_remove, drive_planet_remove_stream, { "id", NULL } },
  { NULL, NULL, NULL, { NULL } },
};

typedef struct {
  Drive fn;
  Streamer stream;
  voxgig_value* mtch;
} Target;

// The first operation that completes against a plain 200: with no
// arguments, else with every path parameter its points declare filled in.
static bool usable_op(Target* target) {
  VoxgigSolardemoSDK* plain = voxgigsolardemo_sdk_new(offline(canaried(false, cmap(1,
    "system", cmap(1, "fetch", vfn(transport_fn, (void*)(intptr_t)SC_OK))))), NULL);
  for (size_t i = 0; CANDIDATES[i].name; i++) {
    voxgig_value* filled = v_map();
    for (size_t p = 0; CANDIDATES[i].params[p]; p++) {
      setp(filled, CANDIDATES[i].params[p], v_str("p1"));
    }
    voxgig_value* tries[2] = { v_map(), filled };
    for (int t = 0; t < 2; t++) {
      voxgig_value* out = NULL;
      PNError* err = CANDIDATES[i].fn(plain, voxgig_clone(tries[t]), NULL, &out, NULL);
      if (!err) {
        target->fn = CANDIDATES[i].fn;
        target->stream = CANDIDATES[i].stream;
        target->mtch = tries[t];
        return true;
      }
    }
  }
  return false;
}

// What a call on the point must carry: its path parameters, and the fields
// its selector requires.
static voxgig_value* call_match(voxgig_value* point) {
  voxgig_value* mtch = v_map();
  voxgig_value* params = getp(getp(point, "args"), "params");
  for (size_t a = 0; v_is_list(params) && a < voxgig_as_list(params)->len; a++) {
    const char* pname = get_str(voxgig_as_list(params)->items[a], "name");
    if (pname) setp(mtch, pname, v_str("p1"));
  }
  voxgig_value* exist = getp(getp(point, "select"), "exist");
  for (size_t a = 0; v_is_list(exist) && a < voxgig_as_list(exist)->len; a++) {
    voxgig_value* f = voxgig_as_list(exist)->items[a];
    if (voxgig_is_string(f) && v_is_noval(getp(mtch, voxgig_as_string(f)))) {
      setp(mtch, voxgig_as_string(f), v_str("p1"));
    }
  }
  return mtch;
}

// The first operation with a point that sends a raw body the model marks
// binary, with every path parameter of that point filled in, and the media
// type the point declares.
static bool binary_op(Target* target, const char** media) {
  VoxgigSolardemoSDK* plain = voxgigsolardemo_sdk_new(offline(canaried(false, NULL)), NULL);
  voxgig_value* entities = getp(sdk_get_root_ctx(plain)->config, "entity");
  for (size_t i = 0; CANDIDATES[i].name; i++) {
    const char* dot = strchr(CANDIDATES[i].name, '.');
    if (!dot) continue;
    char entity[256];
    snprintf(entity, sizeof(entity), "%.*s", (int)(dot - CANDIDATES[i].name), CANDIDATES[i].name);
    voxgig_value* points = getp(getp(getp(getp(entities, entity), "op"), dot + 1), "points");
    if (!v_is_list(points)) continue;
    voxgig_list* pl = voxgig_as_list(points);
    for (size_t p = 0; p < pl->len; p++) {
      voxgig_value* body = getp(pl->items[p], "body");
      bool binary = false;
      if (!v_str_eq(getp(body, "kind"), "raw") || !get_bool(body, "binary", &binary) || !binary) {
        continue;
      }
      voxgig_value* mtch = call_match(pl->items[p]);
      voxgig_value* action = getp(getp(pl->items[p], "select"), "$action");
      if (!v_is_noval(action) && !v_is_null(action)) setp(mtch, "$action", action);
      target->fn = CANDIDATES[i].fn;
      target->stream = CANDIDATES[i].stream;
      target->mtch = mtch;
      *media = get_str(body, "media");
      return true;
    }
  }
  return false;
}

// With a raw body beside the match, when one is given.
static PNError* drive_with(VoxgigSolardemoSDK* sdk, Target* target, voxgig_value* ctrl, voxgig_value* body) {
  // A caller may keep the record it passed rather than read ctrl.explain.
  voxgig_value* held = ctrl ? getp(ctrl, "explain") : NULL;
  voxgig_value* out = NULL;
  voxgig_value* match = NULL;
  voxgig_value* args = voxgig_clone(target->mtch);
  if (body) setp(args, "$body", body);
  PNError* err = target->fn(sdk, args, ctrl, &out, &match);
  if (err) {
    push_error("error", err);
  } else {
    push_value("result", out ? out : v_undef());
  }
  // Raw, as a caller copying the match into another query reads it.
  push_value("match", match ? match : v_undef());
  voxgig_value* explain = ctrl ? getp(ctrl, "explain") : NULL;
  if (v_is_map(explain)) push_value("explain", explain);
  if (v_is_map(held) && held != explain) push_value("explain:held", held);
  return err;
}

static PNError* drive(VoxgigSolardemoSDK* sdk, Target* target, voxgig_value* ctrl) {
  return drive_with(sdk, target, ctrl, NULL);
}

// Header maps keep the caller's spelling; the assertion should not care.
static const char* header(voxgig_value* map, const char* name) {
  if (!voxgig_is_map(map)) return NULL;
  voxgig_map* m = voxgig_as_map(map);
  for (size_t i = 0; i < m->len; i++) {
    if (0 == strcasecmp(m->entries[i].key, name)) {
      voxgig_value* v = m->entries[i].value;
      return voxgig_is_string(v) ? voxgig_as_string(v) : voxgig_stringify(v, -1);
    }
  }
  return NULL;
}

static size_t leaks(const char* text, char* found, size_t cap) {
  size_t n = 0;
  found[0] = '\0';
  for (size_t i = 0; i < NFORMS; i++) {
    if (strstr(text, FORMS[i])) {
      if (n) strncat(found, ", ", cap - strlen(found) - 1);
      strncat(found, FORMS[i], cap - strlen(found) - 1);
      n++;
    }
  }
  return n;
}

static bool ends_with(const char* s, const char* suffix) {
  size_t sl = strlen(s);
  size_t xl = strlen(suffix);
  return sl >= xl && 0 == strcmp(s + sl - xl, suffix);
}

// The forms bytes travel in once copied: the text, and with the whitespace
// of a pretty print dropped, a list of byte values, hex, base64.
static size_t content_leaks(const Marker* m, const char* text, char* found, size_t cap) {
  char* flat = (char*)malloc(strlen(text) + 1);
  size_t o = 0;
  for (const char* p = text; *p; p++) {
    if (!isspace((unsigned char)*p)) flat[o++] = *p;
  }
  flat[o] = '\0';
  const char* names[4] = { "text", "byte values", "hex", "base64" };
  bool hit[4] = {
    NULL != strstr(text, m->text),
    NULL != strstr(flat, m->values),
    NULL != strstr(flat, m->hex) || NULL != strstr(flat, m->hex_upper),
    NULL != strstr(flat, m->b64),
  };
  free(flat);
  size_t n = 0;
  found[0] = '\0';
  for (int i = 0; i < 4; i++) {
    if (!hit[i]) continue;
    if (n) strncat(found, ", ", cap - strlen(found) - 1);
    strncat(found, names[i], cap - strlen(found) - 1);
    n++;
  }
  return n;
}

// The second sweep: a body of bytes through the outcomes that reach the
// transport, every surface searched for the marker, then the control.
static void content_sweep(Target* op, const char* media) {
  size_t first = NSINKS;
  size_t size = strlen(CONTENT);
  voxgig_value* sent = NULL;
  PNError* failed = NULL;
  voxgig_value* explained = NULL;

  for (int sc = 0; sc <= SC_TRANSPORT; sc++) {
    for (int variant = 0; variant < 3; variant++) {
      VoxgigSolardemoSDK* sdk = make_sdk(sc, NULL, NULL);
      voxgig_value* explain = v_map();
      voxgig_value* ctrl = NULL;
      if (1 == variant) ctrl = cmap(1, "explain", explain);
      if (2 == variant) ctrl = cmap(2, "throw", v_bool(false), "explain", explain);
      SENT = NULL;
      PNError* err = drive_with(sdk, op, ctrl, voxgig_new_string_n(CONTENT, size));
      if (SC_NOTFOUND == sc && 0 == variant) {
        failed = err;
        sent = SENT;
      }
      if (SC_OK == sc && 1 == variant) explained = explain;
    }
  }

  size_t nleaks = 0;
  char found[64];
  for (size_t i = first; i < NSINKS; i++) {
    if (content_leaks(&CONTENT_FORMS, SINKS[i].text, found, sizeof(found))) {
      fprintf(stderr, "a body of bytes leaked through: %s [%s]\n", SINKS[i].name, found);
      nleaks++;
    }
  }

  printf("clean: content swept %zu surface(s), %zu leak(s)\n", NSINKS - first, nleaks);
  CHECK(0 == nleaks, "a body of bytes leaked (see above)");

  // The request itself is untouched: what the transport was handed is the body.
  CHECK(voxgig_is_string(sent) && voxgig_string_len(sent) == size &&
        0 == memcmp(voxgig_as_string(sent), CONTENT, size),
        "the transport was handed something other than the body");

  // The positive half: where the body was, what describes it now is.
  voxgig_value* desc = cmap(2, "binary$", v_str("bytes"), "size", v_int((int64_t)size));
  if (media) setp(desc, "type", v_str(media));
  CHECK(failed != NULL, "the 404 scenario must throw");
  CHECK(failed != NULL && v_eq(getp(failed->spec, "body"), desc),
        "the thrown spec describes the body");
  CHECK(explained != NULL && v_eq(getp(getp(explained, "spec"), "body"), desc),
        "the explain record describes the body");

  // The negative control: with clean switched off the bytes MUST show, or
  // the sweep is blind.
  size_t before = NSINKS;
  PNError* rawerr = drive_with(make_sdk(SC_NOTFOUND, cmap(1, "active", v_bool(false)), NULL),
                               op, NULL, voxgig_new_string_n(CONTENT, size));
  CHECK(rawerr != NULL, "the 404 scenario must throw with clean off");
  size_t shown = 0;
  for (size_t i = before; i < NSINKS; i++) {
    if (content_leaks(&CONTENT_FORMS, SINKS[i].text, found, sizeof(found))) shown++;
  }
  CHECK(0 < shown, "with clean off, nothing showed the bytes: the sweep is blind");
}

// Run whether or not the credential sweep found an operation to drive.
static void sweep_content(void) {
  Target binary;
  const char* media = NULL;
  if (binary_op(&binary, &media)) {
    content_sweep(&binary, media);
  } else {
    printf("SKIP: no operation of this SDK sends a binary body; nothing to sweep\n");
  }
}

// What a hook that cleans the response body it holds is handed back.
static voxgig_value* carried(const char* type, bool active) {
  VoxgigSolardemoSDK* sdk = voxgigsolardemo_sdk_new(offline(cmap(1, "clean", cmap(1, "active", v_bool(active)))), NULL);
  CtxSpec cs;
  memset(&cs, 0, sizeof(cs));
  cs.response = response_new(bytes_response(200, type));
  Context* ctx = make_context_util(cs, sdk_get_root_ctx(sdk));
  return getp(clean_util(ctx, cmap(1, "body", v_str(RESPONSE))), "body");
}

// The third sweep: an operation answered with bytes, every surface searched
// for the marker.
static void response_sweep(Target* op) {
  static const int STATUS[3] = { 200, 404, 500 };
  size_t first = NSINKS;
  PNError* failed = NULL;

  for (int s = 0; s < 3; s++) {
    for (int variant = 0; variant < 3; variant++) {
      VoxgigSolardemoSDK* sdk = make_sdk(SC_BYTES + STATUS[s], NULL, NULL);
      voxgig_value* ctrl = NULL;
      if (1 == variant) ctrl = cmap(1, "explain", v_map());
      if (2 == variant) ctrl = cmap(2, "throw", v_bool(false), "explain", v_map());
      PNError* err = drive(sdk, op, ctrl);
      if (0 == s && 0 == variant) failed = err;
    }
  }

  size_t nleaks = 0;
  char found[64];
  for (size_t i = first; i < NSINKS; i++) {
    if (content_leaks(&RESPONSE_FORMS, SINKS[i].text, found, sizeof(found))) {
      fprintf(stderr, "a response of bytes leaked through: %s [%s]\n", SINKS[i].name, found);
      nleaks++;
    }
  }

  printf("clean: response swept %zu surface(s), %zu leak(s)\n", NSINKS - first, nleaks);
  CHECK(0 == nleaks, "a response of bytes leaked (see above)");

  // The failure still names what it could not read.
  CHECK(failed != NULL, "a response of bytes must fail the operation");
  CHECK_STR_EQ(failed ? failed->code : NULL, "response_content_type",
               "a response of bytes fails by its content type");
  CHECK(failed && failed->msg && strstr(failed->msg, "audio/wav"),
        "the error does not name the type");

  // No sweep control: no surface of this SDK carries the response body, even
  // with clean off. The rule is held for a hook that cleans one itself.
  voxgig_value* desc = cmap(2, "binary$", v_str("bytes"), "type", v_str("audio/wav"));
  CHECK(v_eq(carried("audio/wav", true), desc), "a carried response of bytes is described");
  CHECK(v_str_eq(carried("", true), RESPONSE), "a carried response with no type stays");
  CHECK(v_str_eq(carried("application/json", true), RESPONSE),
        "a carried response that is text stays");
  CHECK(v_str_eq(carried("audio/wav", false), RESPONSE),
        "with clean off a carried response of bytes stays");
}

// This SDK ships no binary handle: no slot moves bytes.
static void build_cap_forms(void) {
}

static void capability_sweep(void) {
  printf("clean: capability skipped, this SDK declares no binary slot\n");
  printf("clean: capability swept 0 surface(s), 0 leak(s)\n");
}

int main(void) {
  build_forms();
  build_content_forms();
  build_cap_forms();

  Target target;
  if (!usable_op(&target)) {
    printf("SKIP: no operation of this SDK completes against a plain 200; nothing to sweep\n");
    sweep_content();
    capability_sweep();
    TEST_SUMMARY("clean_test");
  }
  Target* op = &target;

  PNError* notfound = NULL;
  voxgig_value* explained = NULL;

  for (int sc = 0; sc < SC_COUNT; sc++) {
    for (int variant = 0; variant < 3; variant++) {
      VoxgigSolardemoSDK* sdk = make_sdk(sc, NULL, NULL);
      voxgig_value* explain = v_map();
      voxgig_value* ctrl = NULL;
      if (1 == variant) ctrl = cmap(1, "explain", explain);
      if (2 == variant) ctrl = cmap(2, "throw", v_bool(false), "explain", explain);
      PNError* err = drive(sdk, op, ctrl);
      if (SC_NOTFOUND == sc && 0 == variant) notfound = err;
      if (SC_OK == sc && 1 == variant) explained = explain;
      (void)SC_NAMES;
    }
  }

  // A name given at run time replaces the declared one: the match leaves
  // out whichever name prepare_auth placed. A set of several schemes takes
  // no name.
  voxgig_list* chosen = ct_set_schemes(set_of(v_map()));
  if (NULL == chosen || chosen->len < 2) {
    drive(make_sdk_with(SC_OK, NULL, NULL, cmap(1, "name", v_str("zzcred"))), op, NULL);
  }

  // A credential mistyped as a map is rejected by validation, whose message
  // quotes the value it rejected; with and without a clean block.
  const char* ids[CT_SET_IDS + 1];
  for (int c = 0; 0 < keys(ids) && c < 2; c++) {
    PNError* rejected = NULL;
    voxgig_value* opts = v_map();
    place(opts, ids[0], cmap(1, "value", v_str(CANARY_APIKEY)), false);
    if (0 == c) place(opts, "clean", cmap(1, "values", clist(1, v_str(CANARY_VALUE))), false);
    VoxgigSolardemoSDK* refused = voxgigsolardemo_sdk_new(offline(opts), &rejected);
    CHECK(NULL == refused && NULL != rejected, "a credential mistyped as a map should be rejected");
    if (rejected) push_error("rejected", rejected);
  }
  VoxgigSolardemoSDK* mistyped = voxgigsolardemo_sdk_new(offline(cmap(1,
    "clean", cmap(1, "values", clist(1, v_str(CANARY_VALUE))))), NULL);

  // An error a feature hook raises, quoting the request, with explain on.
  Feature* thrower = (Feature*)calloc(1, sizeof(CaptureFeature));
  thrower->vt = &THROW_VT;
  PNError* hookerr = drive(make_sdk(SC_OK, NULL, thrower), op, cmap(1, "explain", v_map()));
  CHECK(hookerr != NULL, "the throwing hook should fail the operation");

  // The explain record a stream call is passed is cleaned however the stream
  // ends: from a feature's producer, or materialised by done.
  for (int s = 0; s < 2; s++) {
    const char* name = 0 == s ? "stream-ok" : "stream-plain";
    Feature* extra = NULL;
    if (0 == s) {
      extra = (Feature*)calloc(1, sizeof(CaptureFeature));
      extra->vt = &STREAMOK_VT;
    }
    voxgig_value* explain = v_map();
    PNError* serr = NULL;
    op->stream(make_sdk(SC_OK, NULL, extra), voxgig_clone(op->mtch),
               cmap(1, "ctrl", cmap(1, "explain", explain)), &serr);
    char label[64];
    snprintf(label, sizeof(label), "%s: only a failing stream raises", name);
    CHECK(NULL == serr, label);
    snprintf(label, sizeof(label), "%s: the explain record was not filled", name);
    CHECK(0 < voxgig_as_map(explain)->len, label);
    push_value(0 == s ? "stream-ok:explain" : "stream-plain:explain", explain);
  }

  // A feature's own error keeps its code, which is cleaned like the message:
  // returned, handed to a hook, and cleaned where a step's error skips
  // make_error.
  Feature* denier = (Feature*)calloc(1, sizeof(CaptureFeature));
  denier->vt = &DENY_VT;
  PNError* denied = drive(make_sdk(SC_OK, NULL, denier), op, NULL);
  CHECK(denied != NULL, "the refusing hook should fail the operation");
  char steppedcode[128];
  snprintf(steppedcode, sizeof(steppedcode), "stepped:%s", CANARY_VALUE);
  PNError* stepped = pn_error_new(steppedcode, "stepped");
  clean_error_util(sdk_get_root_ctx(mistyped), stepped);
  push("stepped", pn_error_str(stepped));

  // A client given no clean block at all masks by the schema defaults.
  VoxgigSolardemoSDK* bare = voxgigsolardemo_sdk_new(offline(recorded(canaried(true, cmap(2,
    "headers", cmap(1, "X-Custom-Token", v_str(CANARY_HEADER)),
    "system", cmap(1, "fetch", vfn(transport_fn, (void*)(intptr_t)SC_NOTFOUND)))))), NULL);
  PNError* barerr = drive(bare, op, NULL);
  CHECK(barerr != NULL, "the 404 scenario must throw without a clean block");

  // The raw path returns its failure rather than an error.
  PNError* directerr = NULL;
  voxgig_value* direct = sdk_direct(make_sdk(SC_TRANSPORT, NULL, NULL),
                                    cmap(1, "path", v_str("raw")), &directerr);
  bool directok = true;
  CHECK(NULL == directerr && get_bool(direct, "ok", &directok) && !directok,
        "a transport failure should fail direct()");
  push_value("direct", direct);

  // The clean registry holds every credential in plain form, and is no option.
  {
    voxgig_value* held = at_home(sdk_options(voxgigsolardemo_sdk_new(offline(canaried(false, NULL)), NULL)));
    char* heldjson = voxgig_jsonify(held, NULL);
    voxgig_value* kept = NULL;
    CHECK(0 == keys(ids) || (option_lookup(held, ids[0], &kept) && v_str_eq(kept, CANARY_APIKEY)),
          "sdk_options keeps the caller's credential");
    char* at = strstr(heldjson, CANARY_APIKEY);
    if (at) memmove(at, at + strlen(CANARY_APIKEY), strlen(at + strlen(CANARY_APIKEY)) + 1);
    char heldfound[4096];
    CHECK(0 == leaks(heldjson, heldfound, sizeof(heldfound)),
          "sdk_options carries a credential beyond the option the caller set");
    if (heldfound[0]) fprintf(stderr, "sdk_options: [%s]\n", heldfound);
  }

  size_t nleaks = 0;
  char found[4096];
  for (size_t i = 0; i < NSINKS; i++) {
    if (leaks(SINKS[i].text, found, sizeof(found))) {
      fprintf(stderr, "credential leaked through: %s [%s]\n", SINKS[i].name, found);
      nleaks++;
    }
  }

  printf("clean: swept %zu surface(s), %zu leak(s)\n", NSINKS, nleaks);
  printf("clean: %zu other credential record(s) carried a canary", NRECORDS);
  for (size_t i = 0; i < NRECORDS; i++) {
    char* path = path_of(RECORD_IDS[i]);
    printf("%s%s", 0 == i ? ": " : ", ", path);
    free(path);
  }
  printf("\n");
  CHECK(0 == nleaks, "a credential leaked (see above)");

  // The positive half: the slot the credential travelled in is masked, and
  // an unregistered token in a response header is masked by name.
  CHECK(notfound != NULL, "the 404 scenario must throw");
  if (notfound) {
    CHECK_INT_EQ(to_int(getp(notfound->result, "status")), 404, "the 404 error carries its status");
    voxgig_value* headers = getp(notfound->spec, "headers");
    if (!AUTH_SUPPRESSED && !signing()) {
      if (0 == strcmp(AUTH_WHERE, "query")) {
        CHECK_STR_EQ(header(getp(notfound->spec, "query"), AUTH_NAME), MASK, "the query credential is masked");
      } else if (0 == strcmp(AUTH_WHERE, "cookie")) {
        const char* cookie = header(headers, "cookie");
        CHECK(cookie && strstr(cookie, MASK), "the cookie credential is masked");
      } else {
        const char* cred = header(headers, AUTH_NAME);
        CHECK(cred && ends_with(cred, MASK), "the header credential is masked");
      }
    }
    CHECK_STR_EQ(header(headers, "x-custom-token"), MASK, "a custom token header is masked by name");
  }

  {
    char want[64];
    snprintf(want, sizeof(want), "denied:%s", MASK);
    CHECK_STR_EQ(denied ? denied->code : NULL, want, "a feature's own error code is masked");
    snprintf(want, sizeof(want), "stepped:%s", MASK);
    CHECK_STR_EQ(stepped->code, want, "clean_error masks the code");
  }
  CHECK_STR_EQ(barerr ? header(getp(barerr->spec, "headers"), "x-custom-token") : NULL, MASK,
               "a client with no clean block masks by the schema defaults");

  CHECK(explained != NULL && voxgig_is_map(getp(explained, "result")),
        "the explain record should carry the result");
  if (explained) {
    CHECK_STR_EQ(header(getp(getp(explained, "result"), "headers"), "x-session-token"), MASK,
                 "a response token header is masked by name");
  }

  // The negative control: with clean switched off the canary MUST show, or
  // the sweep is blind.
  size_t before = NSINKS;
  VoxgigSolardemoSDK* raw = make_sdk(SC_NOTFOUND, cmap(1, "active", v_bool(false)), NULL);
  PNError* rawerr = drive(raw, op, NULL);
  CHECK(rawerr != NULL, "the 404 scenario must throw with clean off");
  size_t shown = 0;
  for (size_t i = before; i < NSINKS; i++) {
    if (leaks(SINKS[i].text, found, sizeof(found))) shown++;
  }
  CHECK(0 < shown, "with clean off, nothing showed the canary: the sweep is blind");
  if (rawerr && !AUTH_SUPPRESSED && !signing()) {
    char* text = voxgig_jsonify(rawerr->spec, NULL);
    char pair[256];
    snprintf(pair, sizeof(pair), "%s:%s", CANARY_APIKEY, CANARY_SECRET);
    char* pairb64 = b64(pair);
    bool record = false;
    for (size_t i = 0; i < NRECORDS; i++) record = record || NULL != strstr(text, RECORDS[i]);
    CHECK(strstr(text, CANARY_APIKEY) || record || strstr(text, pairb64),
          "the raw spec should carry the credential when clean is off");
  }

  // Explaining a failure must not cost it its error.
  {
    voxgig_value* out = NULL;
    PNError* explained = op->fn(make_sdk(SC_NOTFOUND, cmap(1, "active", v_bool(false)), NULL),
                                voxgig_clone(op->mtch), cmap(1, "explain", v_map()), &out, NULL);
    CHECK_STR_EQ(explained ? explained->msg : NULL, rawerr ? rawerr->msg : NULL,
                 "with clean off, explain lost the error");
  }

  // A registered value used as a property name is masked; names that mask
  // alike are all kept.
  VoxgigSolardemoSDK* named = voxgigsolardemo_sdk_new(offline(cmap(1,
    "clean", cmap(1, "values", clist(2, v_str("ZZVAL-abc123"), v_str("ZZVAL-xyz789"))))), NULL);
  voxgig_value* renamed = clean_util(sdk_get_root_ctx(named), cmap(3,
    "ZZVAL-abc123", v_num(1), "ZZVAL-xyz789", v_num(2), "plain", v_num(3)));
  voxgig_map* rm = voxgig_as_map(renamed);
  CHECK(3 == rm->len, "every masked name is kept");
  if (3 == rm->len) {
    char alt[64];
    snprintf(alt, sizeof(alt), "%s#1", MASK);
    CHECK_STR_EQ(rm->entries[0].key, MASK, "a registered value used as a name is masked");
    CHECK_STR_EQ(rm->entries[1].key, alt, "a colliding masked name takes a counter");
    CHECK_STR_EQ(rm->entries[2].key, "plain", "an ordinary name is kept");
  }

  // The generated config's own clean block is honoured, and left unchanged.
  {
    voxgig_value* config = cmap(1, "options", at_path(cmap(1, "clean", cmap(2,
      "keys", clist(1, v_str("zzsens")), "values", clist(1, v_str("CONFIG-SEEDED-1"))))));
    CtxSpec cs;
    memset(&cs, 0, sizeof(cs));
    cs.options = at_path(cmap(1, "clean", cmap(1, "values", clist(1, v_str("CALLER-SEEDED-2")))));
    cs.config = config;
    Context* cctx = make_context_util(cs, NULL);
    cctx->options = make_options_util(cctx, NULL);
    char want[128];
    snprintf(want, sizeof(want), "a %s b %s", MASK, MASK);
    CHECK_STR_EQ(clean_str(cctx, "a CONFIG-SEEDED-1 b CALLER-SEEDED-2"), want,
                 "the config's and the caller's values are both masked");
    voxgig_value* out = clean_util(cctx, cmap(2, "my_zzsens", v_str("x"), "other", v_str("y")));
    CHECK_STR_EQ(get_str(out, "my_zzsens"), MASK, "the config's key name is sensitive");
    CHECK_STR_EQ(get_str(out, "other"), "y", "an ordinary name is kept");
    voxgig_value* cfgclean = getp(at_home(getp(config, "options")), "clean");
    CHECK(voxgig_equals(getp(cfgclean, "keys"), clist(1, v_str("zzsens"))), "the config's keys are left alone");
    CHECK(voxgig_equals(getp(cfgclean, "values"), clist(1, v_str("CONFIG-SEEDED-1"))),
          "the config's values are left alone");
  }

  // A clean setting registers nothing as a secret, wherever the model places it.
  {
    CtxSpec cs;
    memset(&cs, 0, sizeof(cs));
    cs.options = at_path(cmap(1, "clean", cmap(1, "keys", clist(2, v_str("key"), v_str("pass")))));
    cs.config = cmap(1, "options", v_map());
    Context* kctx = make_context_util(cs, NULL);
    kctx->options = make_options_util(kctx, NULL);
    CHECK_STR_EQ(clean_str(kctx, "a key pass b"), "a key pass b",
                 "the clean keys are no secret");
    CHECK_STR_EQ(get_str(clean_util(kctx, cmap(1, "pass", v_str("v"))), "pass"), MASK,
                 "a key name the clean keys list is masked");
  }

  // A feature's name is not a field name: a feature called secrets does not
  // make its settings secret, though a sensitive field inside it still is. The
  // test feature's records, keyed by entity name and id, are not read at all,
  // and nor are rbac's rules, keyed by entity and operation names.
  {
    voxgig_value* providers = v_list();
    voxgig_list_push(voxgig_as_list(providers),
                     cmap(2, "name", v_str("static"), "token", v_str("ZZTOKEN-feat456")));
    VoxgigSolardemoSDK* featured = voxgigsolardemo_sdk_new(offline(canaried(false, cmap(1,
      "feature", cmap(3,
        "secrets", cmap(3,
          "active", v_bool(false),
          "name", v_str("ZZNAME-feat123"),
          "providers", providers),
        "rbac", cmap(2,
          "active", v_bool(false),
          "rules", cmap(1, "zztoken.load", v_str("PLAINRULE-k7j5h3g1"))),
        "test", cmap(2,
          "active", v_bool(false),
          "entity", cmap(1, "zztoken", cmap(1, "ZZTOKEN01",
            cmap(1, "note", v_str("PLAINRECORD-t5r3e1w9"))))))))), NULL);
    Context* fctx = sdk_get_root_ctx(featured);
    char want[128];
    snprintf(want, sizeof(want), "ZZNAME-feat123 %s", MASK);
    CHECK_STR_EQ(clean_str(fctx, "ZZNAME-feat123 ZZTOKEN-feat456"), want,
                 "only the sensitive field of a feature is registered");
    CHECK_STR_EQ(clean_str(fctx, "record PLAINRECORD-t5r3e1w9"), "record PLAINRECORD-t5r3e1w9",
                 "a record seeded under an entity block is not registered");
    CHECK_STR_EQ(clean_str(fctx, "rule PLAINRULE-k7j5h3g1"), "rule PLAINRULE-k7j5h3g1",
                 "an rbac rule keyed by entity and operation is not registered");
  }

  // No body of bytes leaves the SDK in any form.
  sweep_content();

  // Nor a response of bytes.
  response_sweep(op);

  // Nor a capability URL a transfer was redirected to.
  capability_sweep();

  TEST_SUMMARY("clean_test");
}
