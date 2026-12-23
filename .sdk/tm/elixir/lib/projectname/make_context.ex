# VoxgigSolardemo SDK utility: make_context

defmodule VoxgigSolardemo.MakeContext do
  alias VoxgigSolardemo.{Context, Utility}

  @spec make_context_impl(Utility.vmap() | nil, Utility.vmap() | nil) :: Utility.vmap()
  def make_context_impl(ctxmap, basectx), do: Context.new(ctxmap, basectx)
end
