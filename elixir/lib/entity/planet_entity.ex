# VoxgigSolardemo SDK Planet entity
#
# Per-entity module. Generic construction/data/match operations delegate to
# EntityBase; each active op (load/list/create/update/patch/remove) builds a ctx
# and drives it through VoxgigSolardemo.Pipeline.run_op.

defmodule VoxgigSolardemo.Entity.Planet do
  alias Voxgig.Struct, as: S
  alias VoxgigSolardemo.Helpers, as: H
  alias VoxgigSolardemo.{EntityBase, Context, Pipeline}

  def new(client, entopts \\ nil) do
    EntityBase.construct(__MODULE__, client, "planet", entopts)
  end

  def get_name(ent), do: EntityBase.get_name(ent)
  def make(ent), do: EntityBase.make(ent)
  def data_set(ent, args \\ nil), do: EntityBase.data_set(ent, args)
  def data_get(ent), do: EntityBase.data_get(ent)
  def match_set(ent, args \\ nil), do: EntityBase.match_set(ent, args)
  def match_get(ent), do: EntityBase.match_get(ent)

  

  

  # Streaming operation (see EntityBase.stream): runs `action` through the
  # pipeline and returns a lazy Stream over result items.
  def stream(ent, action, args \\ nil, callopts \\ nil),
    do: EntityBase.stream(ent, action, args, callopts)

  
  # Returns the planet entity, whose data_get/1 reads its record
  # (VoxgigSolardemo.Types.planet/0), on success; pipeline errors surface as
  # the error value built by Utility.make_error (shape is
  # utility-configurable), hence term().
  @spec load(map(), VoxgigSolardemo.Types.planet_load_match() | nil, map() | nil) :: term()
  def load(ent, reqmatch \\ nil, ctrl \\ nil) do
    Pipeline.scoped(fn ->
      reqmatch = if reqmatch == nil, do: S.jm([]), else: reqmatch

      ctx =
        Context.new(
          S.jm([
            "opname", "load",
            "ctrl", ctrl,
            "match", S.getprop(ent, "_match"),
            "data", S.getprop(ent, "_data"),
            "reqmatch", reqmatch
          ]),
          S.getprop(ent, "_entctx")
        )

      post_done = fn ->
        result = S.getprop(ctx, "result")

        if result != nil do
          rm = S.getprop(result, "resmatch")
          if rm != nil, do: S.setprop(ent, "_match", rm)
          rd = S.getprop(result, "resdata")
          if rd != nil, do: S.setprop(ent, "_data", H.or_(H.to_map(S.clone(rd)), S.jm([])))
        end
      end

      out = Pipeline.run_op(ctx, post_done)
      EntityBase.op_return(ent, ctx, out)
    end)
  end



  
  # Returns a list of planet entities, one per record, whose data_get/1
  # reads each record (VoxgigSolardemo.Types.planet/0), on success; pipeline
  # errors surface as the error value built by Utility.make_error (shape is
  # utility-configurable), hence term().
  @spec list(map(), VoxgigSolardemo.Types.planet_list_match() | nil, map() | nil) :: term()
  def list(ent, reqmatch \\ nil, ctrl \\ nil) do
    Pipeline.scoped(fn ->
      reqmatch = if reqmatch == nil, do: S.jm([]), else: reqmatch

      ctx =
        Context.new(
          S.jm([
            "opname", "list",
            "ctrl", ctrl,
            "match", S.getprop(ent, "_match"),
            "data", S.getprop(ent, "_data"),
            "reqmatch", reqmatch
          ]),
          S.getprop(ent, "_entctx")
        )

      post_done = fn ->
        result = S.getprop(ctx, "result")

        if result != nil do
          rm = S.getprop(result, "resmatch")
          if rm != nil, do: S.setprop(ent, "_match", rm)
        end
      end

      # `list` resolves to one ENTITY per record — make_result builds them.
      Pipeline.run_op(ctx, post_done)
    end)
  end



  
  # Returns the created planet entity, whose data_get/1 reads its record
  # (VoxgigSolardemo.Types.planet/0), on success; pipeline errors surface as
  # the error value built by Utility.make_error (shape is
  # utility-configurable), hence term().
  @spec create(map(), VoxgigSolardemo.Types.planet_create_data() | nil, map() | nil) :: term()
  def create(ent, reqdata, ctrl \\ nil) do
    Pipeline.scoped(fn ->
      ctx =
        Context.new(
          S.jm([
            "opname", "create",
            "ctrl", ctrl,
            "match", S.getprop(ent, "_match"),
            "data", S.getprop(ent, "_data"),
            "reqdata", reqdata
          ]),
          S.getprop(ent, "_entctx")
        )

      post_done = fn ->
        result = S.getprop(ctx, "result")

        if result != nil do
          rd = S.getprop(result, "resdata")
          if rd != nil, do: S.setprop(ent, "_data", H.or_(H.to_map(S.clone(rd)), S.jm([])))
        end
      end

      out = Pipeline.run_op(ctx, post_done)
      EntityBase.op_return(ent, ctx, out)
    end)
  end



  
  # Returns the updated planet entity, whose data_get/1 reads its record
  # (VoxgigSolardemo.Types.planet/0), on success; pipeline errors surface as
  # the error value built by Utility.make_error (shape is
  # utility-configurable), hence term().
  @spec update(map(), VoxgigSolardemo.Types.planet_update_data() | nil, map() | nil) :: term()
  def update(ent, reqdata, ctrl \\ nil) do
    Pipeline.scoped(fn ->
      ctx =
        Context.new(
          S.jm([
            "opname", "update",
            "ctrl", ctrl,
            "match", S.getprop(ent, "_match"),
            "data", S.getprop(ent, "_data"),
            "reqdata", reqdata
          ]),
          S.getprop(ent, "_entctx")
        )

      post_done = fn ->
        result = S.getprop(ctx, "result")

        if result != nil do
          rm = S.getprop(result, "resmatch")
          if rm != nil, do: S.setprop(ent, "_match", rm)
          rd = S.getprop(result, "resdata")
          if rd != nil, do: S.setprop(ent, "_data", H.or_(H.to_map(S.clone(rd)), S.jm([])))
        end
      end

      out = Pipeline.run_op(ctx, post_done)
      EntityBase.op_return(ent, ctx, out)
    end)
  end



  

  
  # Returns the removed planet entity, marked as deleted, whose data_get/1
  # reads the record it held (VoxgigSolardemo.Types.planet/0), on success;
  # pipeline errors surface as the error value built by Utility.make_error
  # (shape is utility-configurable), hence term().
  @spec remove(map(), VoxgigSolardemo.Types.planet_remove_match() | nil, map() | nil) :: term()
  def remove(ent, reqmatch \\ nil, ctrl \\ nil) do
    Pipeline.scoped(fn ->
      reqmatch = if reqmatch == nil, do: S.jm([]), else: reqmatch

      ctx =
        Context.new(
          S.jm([
            "opname", "remove",
            "ctrl", ctrl,
            "match", S.getprop(ent, "_match"),
            "data", S.getprop(ent, "_data"),
            "reqmatch", reqmatch
          ]),
          S.getprop(ent, "_entctx")
        )

      post_done = fn ->
        result = S.getprop(ctx, "result")

        if result != nil do
          rm = S.getprop(result, "resmatch")
          if rm != nil, do: S.setprop(ent, "_match", rm)
          rd = S.getprop(result, "resdata")
          if rd != nil, do: S.setprop(ent, "_data", H.or_(H.to_map(S.clone(rd)), S.jm([])))
        end
      end

      out = Pipeline.run_op(ctx, post_done)
      ent = EntityBase.op_return(ent, ctx, out)
      # A removed entity keeps its data but is no longer a live record.
      if ent == out, do: out, else: EntityBase.mark_deleted(ent)
    end)
  end


end
