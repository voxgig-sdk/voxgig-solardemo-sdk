// Moon entity client (generated — mirrors the rust Entity fragment).

#include "api.h"

#include <stdlib.h>
#include <string.h>

typedef struct moon_entity {
  Entity base;            // vtable pointer (first member)
  char* name;
  VoxgigSolardemoSDK* client;
  Utility* utility;
  voxgig_value* entopts;
  voxgig_value* data;     // Map
  voxgig_value* mtch;     // Map
  Context* entctx;
  // Set when a remove marks this instance deleted.
  bool deleted;
  // The binary feature's record of this instance, where it is a session.
  BinarySessionState* session;
} moon_entity;

typedef void (*moon_postdone_fn)(moon_entity* self, Context* ctx);

// Forward declarations.
static const EntityVT moon_VT;
static const char* moon_get_name(Entity* e);
static Entity* moon_make(Entity* e);
static voxgig_value* moon_data(Entity* e, voxgig_value* args);
static voxgig_value* moon_matchv(Entity* e, voxgig_value* args);
// Ops resolve to the ENTITY (`list` to a NULL-terminated array of them).
static Entity* moon_load(Entity* e, voxgig_value* reqmatch, voxgig_value* ctrl, PNError** err);
static Entity** moon_list(Entity* e, voxgig_value* reqmatch, voxgig_value* ctrl, PNError** err);
static Entity* moon_create(Entity* e, voxgig_value* reqdata, voxgig_value* ctrl, PNError** err);
static Entity* moon_update(Entity* e, voxgig_value* reqdata, voxgig_value* ctrl, PNError** err);
static Entity* moon_patch(Entity* e, voxgig_value* reqdata, voxgig_value* ctrl, PNError** err);
static Entity* moon_remove(Entity* e, voxgig_value* reqmatch, voxgig_value* ctrl, PNError** err);
static Entity* moon_create_with(Entity* e, voxgig_value* reqdata, const BinaryField* sources,
                                   size_t nsources, voxgig_value* ctrl, PNError** err);
static Entity* moon_update_with(Entity* e, voxgig_value* reqdata, const BinaryField* sources,
                                   size_t nsources, voxgig_value* ctrl, PNError** err);
static Entity* moon_patch_with(Entity* e, voxgig_value* reqdata, const BinaryField* sources,
                                  size_t nsources, voxgig_value* ctrl, PNError** err);
static const BinarySlotDef* moon_binary_slots(Entity* e, size_t* n);
static VoxgigSolardemoSDK* moon_client(Entity* e);
static void moon_mark_deleted(Entity* e);
static bool moon_deleted(Entity* e);

static Context* moon_ent_ctx(moon_entity* self) {
  return self->entctx;
}

// `active` is the one entity option; any other member of the accessor's
// argument starts the match, so an argument holding `planet_id` names the parent.
Entity* moon_entity_new(VoxgigSolardemoSDK* client, voxgig_value* entarg) {
  voxgig_value* entopts = voxgig_new_map();
  voxgig_value* mtch = voxgig_new_map();
  if (voxgig_is_map(entarg)) {
    voxgig_map* m = voxgig_as_map(entarg);
    for (size_t i = 0; i < m->len; i++) {
      const char* key = m->entries[i].key;
      setp(0 == strcmp(key, "active") ? entopts : mtch, key, voxgig_clone(m->entries[i].value));
    }
  }

  bool act;
  if (!get_bool(entopts, "active", &act)) {
    setp(entopts, "active", v_bool(true));
  } else if (act != false) {
    setp(entopts, "active", v_bool(true));
  }

  moon_entity* self = (moon_entity*)calloc(1, sizeof(moon_entity));
  self->base.vt = &moon_VT;
  self->name = strdup("moon");
  self->client = client;
  self->utility = sdk_get_utility(client);
  self->entopts = entopts;
  self->data = voxgig_new_map();
  self->mtch = mtch;
  self->entctx = NULL;

  CtxSpec cs;
  memset(&cs, 0, sizeof(cs));
  cs.entity = (Entity*)self;
  cs.entopts = entopts;
  Context* entctx = make_context_util(cs, sdk_get_root_ctx(client));

  feature_hook_util(entctx, "PostConstructEntity");

  self->entctx = entctx;
  return (Entity*)self;
}

// A failed step leaves through make_error, then PreDone, which it skipped.
static voxgig_value* moon_failed(Context* ctx, PNError* e, PNError** err) {
  voxgig_value* out = make_error_util(ctx, e, err);
  feature_hook_util(ctx, "PreDone");
  return out;
}

// Pipeline: make_point -> make_spec -> make_request -> make_response ->
// make_result -> post_done -> done. Feature hooks fire between stages.
static voxgig_value* moon_run_op(moon_entity* self, Context* ctx,
                                    moon_postdone_fn post_done, PNError** err) {
  Utility* utility = self->utility;
  (void)utility;
  PNError* e = NULL;

  feature_hook_util(ctx, "PrePoint");
  voxgig_value* point = make_point_util(ctx, &e);
  if (e) return moon_failed(ctx, e, err);
  ctx_out_set_point_val(ctx, point);

  feature_hook_util(ctx, "PreSpec");
  Spec* spec = make_spec_util(ctx, &e);
  if (e) return moon_failed(ctx, e, err);
  ctx->out_spec = spec;

  feature_hook_util(ctx, "PreRequest");
  Response* resp = make_request_util(ctx, &e);
  if (e) return moon_failed(ctx, e, err);
  ctx->out_request = resp;

  feature_hook_util(ctx, "PreResponse");
  Response* resp2 = make_response_util(ctx, &e);
  if (e) return moon_failed(ctx, e, err);
  ctx->out_response = resp2;

  feature_hook_util(ctx, "PreResult");
  SdkResult* result = make_result_util(ctx, &e);
  if (e) return moon_failed(ctx, e, err);
  ctx->out_result = result;

  feature_hook_util(ctx, "PreDone");
  post_done(self, ctx);

  return done_util(ctx, err);
}

// The items of what done or make_error hands back: NULL with *err set, or
// under `throw: false` the data there is, as a List.
static voxgig_value* moon_stream_items(voxgig_value* data, PNError** err) {
  if (*err) return NULL;
  voxgig_value* out = voxgig_new_list();
  if (voxgig_is_list(data)) {
    voxgig_list* l = voxgig_as_list(data);
    for (size_t i = 0; i < l->len; i++) {
      voxgig_list_push(voxgig_as_list(out), voxgig_retain(l->items[i]));
    }
  } else if (data && !v_is_noval(data) && !v_is_null(data)) {
    voxgig_list_push(voxgig_as_list(out), voxgig_retain(data));
  }
  return out;
}

// Streaming operation. Runs `action` through the full pipeline and returns a
// List of the result items, so the `streaming` feature's incremental output,
// when that feature is active, is reachable from a generated entity (a
// normal op call materialises the whole result). This runtime is synchronous
// and C has no lazy iterators, so the returned value is a List cursor the
// caller walks (voxgig_as_list). `callopts` parameterises the call:
//   - inbound (download): the items/chunks the streaming feature produces when
//     active, else the materialised items;
//   - `ctrl` (pipeline control) threads pipeline options.
voxgig_value* moon_stream(Entity* e, const char* action, voxgig_value* args,
                             voxgig_value* callopts, PNError** err) {
  moon_entity* self = (moon_entity*)e;
  *err = NULL;

  voxgig_value* stream_opts = voxgig_is_map(callopts) ? callopts : voxgig_new_map();

  // A copy: the caller's ctrl gains no key, and explain stays its own record.
  voxgig_value* ctrl = voxgig_new_map();
  voxgig_value* given = to_map(getp(stream_opts, "ctrl"));
  if (voxgig_is_map(given)) {
    voxgig_map* gm = voxgig_as_map(given);
    for (size_t i = 0; i < gm->len; i++) {
      setp(ctrl, gm->entries[i].key, voxgig_retain(gm->entries[i].value));
    }
  }
  setp(ctrl, "stream", v_share(stream_opts));

  voxgig_value* reqmatch = to_map(args);
  if (!voxgig_is_map(reqmatch)) reqmatch = voxgig_new_map();

  CtxSpec cs;
  memset(&cs, 0, sizeof(cs));
  cs.opname = action;
  cs.ctrl = ctrl;
  cs.mtch = self->mtch;
  cs.data = self->data;
  cs.reqmatch = reqmatch;
  Context* ctx = make_context_util(cs, moon_ent_ctx(self));

  PNError* pe = NULL;

  feature_hook_util(ctx, "PrePoint");
  voxgig_value* point = make_point_util(ctx, &pe);
  if (pe) return moon_stream_items(moon_failed(ctx, pe, err), err);
  ctx_out_set_point_val(ctx, point);

  feature_hook_util(ctx, "PreSpec");
  Spec* spec = make_spec_util(ctx, &pe);
  if (pe) return moon_stream_items(moon_failed(ctx, pe, err), err);
  ctx->out_spec = spec;

  feature_hook_util(ctx, "PreRequest");
  Response* resp = make_request_util(ctx, &pe);
  if (pe) return moon_stream_items(moon_failed(ctx, pe, err), err);
  ctx->out_request = resp;

  feature_hook_util(ctx, "PreResponse");
  Response* resp2 = make_response_util(ctx, &pe);
  if (pe) return moon_stream_items(moon_failed(ctx, pe, err), err);
  ctx->out_response = resp2;

  feature_hook_util(ctx, "PreResult");
  SdkResult* result = make_result_util(ctx, &pe);
  if (pe) return moon_stream_items(moon_failed(ctx, pe, err), err);
  ctx->out_result = result;

  feature_hook_util(ctx, "PreDone");

  // Inbound: prefer the streaming feature's incremental producer; else fall
  // back to the materialised items so `stream` always yields.
  SdkResult* res = ctx->result;
  if (res && res->stream) {
    // done() does not run on this path, so its record is cleaned here.
    clean_explain_util(ctx);
    return res->stream(res->stream_ud);
  }

  return moon_stream_items(done_util(ctx, err), err);
}

static VoxgigSolardemoSDK* moon_client(Entity* e) {
  return ((moon_entity*)e)->client;
}

static const char* moon_get_name(Entity* e) {
  return ((moon_entity*)e)->name;
}

static Entity* moon_make(Entity* e) {
  moon_entity* self = (moon_entity*)e;
  voxgig_value* opts = voxgig_new_map();
  if (voxgig_is_map(self->entopts)) {
    voxgig_map* m = voxgig_as_map(self->entopts);
    for (size_t i = 0; i < m->len; i++) {
      setp(opts, m->entries[i].key, voxgig_retain(m->entries[i].value));
    }
  }
  return moon_entity_new(self->client, opts);
}

static voxgig_value* moon_data(Entity* e, voxgig_value* args) {
  moon_entity* self = (moon_entity*)e;
  if (args && !v_is_noval(args) && !v_is_null(args)) {
    self->data = voxgig_clone(args);
    feature_hook_util(moon_ent_ctx(self), "SetData");
  }
  feature_hook_util(moon_ent_ctx(self), "GetData");
  return voxgig_clone(self->data);
}

static voxgig_value* moon_matchv(Entity* e, voxgig_value* args) {
  moon_entity* self = (moon_entity*)e;
  if (args && !v_is_noval(args) && !v_is_null(args)) {
    voxgig_value* cloned = to_map(voxgig_clone(args));
    self->mtch = voxgig_is_map(cloned) ? cloned : voxgig_new_map();
    feature_hook_util(moon_ent_ctx(self), "SetMatch");
  }
  feature_hook_util(moon_ent_ctx(self), "GetMatch");
  return voxgig_clone(self->mtch);
}


static void moon_load_postdone(moon_entity* self, Context* ctx) {
  SdkResult* result = ctx->result;
  if (result) {
    voxgig_value* resmatch = result->resmatch;
    voxgig_value* resdata = result->resdata;
    if (voxgig_is_map(resmatch)) self->mtch = resmatch;
    if (!v_is_noval(resdata) && !v_is_null(resdata)) {
      voxgig_value* m = to_map(voxgig_clone(resdata));
      self->data = voxgig_is_map(m) ? m : voxgig_new_map();
    }
  }
}

static Entity* moon_load(Entity* e, voxgig_value* reqmatch, voxgig_value* ctrl, PNError** err) {
  moon_entity* self = (moon_entity*)e;
  CtxSpec cs;
  memset(&cs, 0, sizeof(cs));
  cs.opname = "load";
  cs.ctrl = ctrl;
  cs.mtch = self->mtch;
  cs.data = self->data;
  cs.reqmatch = reqmatch;
  Context* ctx = make_context_util(cs, moon_ent_ctx(self));
  moon_run_op(self, ctx, moon_load_postdone, err);
  if (*err) return NULL;

  // The operation resolves to THIS entity: run_op has just absorbed the
  // result into it, and the caller reaches the record through vt->data.

  return e;
}



static void moon_list_postdone(moon_entity* self, Context* ctx) {
  SdkResult* result = ctx->result;
  if (result) {
    voxgig_value* resmatch = result->resmatch;
    if (voxgig_is_map(resmatch)) self->mtch = resmatch;
  }
}

static Entity** moon_list(Entity* e, voxgig_value* reqmatch, voxgig_value* ctrl, PNError** err) {
  moon_entity* self = (moon_entity*)e;
  CtxSpec cs;
  memset(&cs, 0, sizeof(cs));
  cs.opname = "list";
  cs.ctrl = ctrl;
  cs.mtch = self->mtch;
  cs.data = self->data;
  cs.reqmatch = reqmatch;
  Context* ctx = make_context_util(cs, moon_ent_ctx(self));
  voxgig_value* out = moon_run_op(self, ctx, moon_list_postdone, err);
  if (*err) return NULL;

  // `list` resolves to one ENTITY per record. make_result cannot build them
  // here - it works in voxgig_value, which has no slot for an entity - so the
  // op does, mirroring what the dynamic targets get from make_result. The
  // array is NULL-terminated.
  size_t n = voxgig_is_list(out) ? voxgig_as_list(out)->len : 0;
  Entity** items = (Entity**)calloc(n + 1, sizeof(Entity*));
  for (size_t i = 0; i < n; i++) {
    voxgig_value* entry = voxgig_as_list(out)->items[i];
    Entity* ent = e->vt->make(e);
    ent->vt->data(ent, entry);
    items[i] = ent;
  }
  items[n] = NULL;

  return items;
}



static void moon_create_postdone(moon_entity* self, Context* ctx) {
  SdkResult* result = ctx->result;
  if (result) {
    voxgig_value* resdata = result->resdata;
    if (!v_is_noval(resdata) && !v_is_null(resdata)) {
      voxgig_value* m = to_map(voxgig_clone(resdata));
      self->data = voxgig_is_map(m) ? m : voxgig_new_map();
    }
  }
}

static Entity* moon_create_with(Entity* e, voxgig_value* reqdata, const BinaryField* sources,
                                 size_t nsources, voxgig_value* ctrl, PNError** err) {
  moon_entity* self = (moon_entity*)e;
  CtxSpec cs;
  memset(&cs, 0, sizeof(cs));
  cs.opname = "create";
  cs.ctrl = ctrl;
  cs.mtch = self->mtch;
  cs.data = self->data;
  cs.reqdata = reqdata;
  cs.sources = sources;
  cs.nsources = nsources;
  Context* ctx = make_context_util(cs, moon_ent_ctx(self));
  moon_run_op(self, ctx, moon_create_postdone, err);
  if (*err) return NULL;

  // The operation resolves to THIS entity: run_op has just absorbed the
  // result into it, and the caller reaches the record through vt->data.

  return e;
}

static Entity* moon_create(Entity* e, voxgig_value* reqdata, voxgig_value* ctrl, PNError** err) {
  return moon_create_with(e, reqdata, NULL, 0, ctrl, err);
}



static void moon_update_postdone(moon_entity* self, Context* ctx) {
  SdkResult* result = ctx->result;
  if (result) {
    voxgig_value* resmatch = result->resmatch;
    voxgig_value* resdata = result->resdata;
    if (voxgig_is_map(resmatch)) self->mtch = resmatch;
    if (!v_is_noval(resdata) && !v_is_null(resdata)) {
      voxgig_value* m = to_map(voxgig_clone(resdata));
      self->data = voxgig_is_map(m) ? m : voxgig_new_map();
    }
  }
}

static Entity* moon_update_with(Entity* e, voxgig_value* reqdata, const BinaryField* sources,
                                 size_t nsources, voxgig_value* ctrl, PNError** err) {
  moon_entity* self = (moon_entity*)e;
  CtxSpec cs;
  memset(&cs, 0, sizeof(cs));
  cs.opname = "update";
  cs.ctrl = ctrl;
  cs.mtch = self->mtch;
  cs.data = self->data;
  cs.reqdata = reqdata;
  cs.sources = sources;
  cs.nsources = nsources;
  Context* ctx = make_context_util(cs, moon_ent_ctx(self));
  moon_run_op(self, ctx, moon_update_postdone, err);
  if (*err) return NULL;

  // The operation resolves to THIS entity: run_op has just absorbed the
  // result into it, and the caller reaches the record through vt->data.

  return e;
}

static Entity* moon_update(Entity* e, voxgig_value* reqdata, voxgig_value* ctrl, PNError** err) {
  return moon_update_with(e, reqdata, NULL, 0, ctrl, err);
}


static Entity* moon_patch(Entity* e, voxgig_value* reqarg, voxgig_value* ctrl, PNError** err) {
  (void)e; (void)reqarg; (void)ctrl;
  *err = unsupported_op("patch", "moon");
  return NULL;
}

static Entity* moon_patch_with(Entity* e, voxgig_value* reqarg, const BinaryField* sources,
                                 size_t nsources, voxgig_value* ctrl, PNError** err) {
  (void)sources; (void)nsources;
  return moon_patch(e, reqarg, ctrl, err);
}


static void moon_remove_postdone(moon_entity* self, Context* ctx) {
  SdkResult* result = ctx->result;
  if (result) {
    voxgig_value* resmatch = result->resmatch;
    voxgig_value* resdata = result->resdata;
    if (voxgig_is_map(resmatch)) self->mtch = resmatch;
    if (!v_is_noval(resdata) && !v_is_null(resdata)) {
      voxgig_value* m = to_map(voxgig_clone(resdata));
      self->data = voxgig_is_map(m) ? m : voxgig_new_map();
    }
  }
}

static Entity* moon_remove(Entity* e, voxgig_value* reqmatch, voxgig_value* ctrl, PNError** err) {
  moon_entity* self = (moon_entity*)e;
  CtxSpec cs;
  memset(&cs, 0, sizeof(cs));
  cs.opname = "remove";
  cs.ctrl = ctrl;
  cs.mtch = self->mtch;
  cs.data = self->data;
  cs.reqmatch = reqmatch;
  Context* ctx = make_context_util(cs, moon_ent_ctx(self));
  moon_run_op(self, ctx, moon_remove_postdone, err);
  if (*err) return NULL;

  // The operation resolves to THIS entity: run_op has just absorbed the
  // result into it, and the caller reaches the record through vt->data.

  // A removed entity keeps its data but is no longer a live record.
  self->deleted = true;

  return e;
}



static const BinarySlotDef* moon_binary_slots(Entity* e, size_t* n) {
  (void)e;
  *n = 0;
  return NULL;
}


static BinarySessionState** moon_session_state(Entity* e) {
  return &((moon_entity*)e)->session;
}

// A remove resolves to the entity, marked deleted. The instance KEEPS the
// data it held - a caller can still read what was deleted - but it is no
// longer a live record.
static void moon_mark_deleted(Entity* e) {
  ((moon_entity*)e)->deleted = true;
}

static bool moon_deleted(Entity* e) {
  return ((moon_entity*)e)->deleted;
}

static const EntityVT moon_VT = {
  moon_get_name,
  moon_make,
  moon_data,
  moon_matchv,
  moon_mark_deleted,
  moon_deleted,
  moon_load,
  moon_list,
  moon_create,
  moon_update,
  moon_patch,
  moon_remove,
  moon_create_with,
  moon_update_with,
  moon_patch_with,
  moon_binary_slots,
  moon_client,
  NULL,
  moon_session_state,
};
