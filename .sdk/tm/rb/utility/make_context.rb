# VoxgigSolardemo SDK utility: make_context
require_relative '../core/context'
module VoxgigSolardemoUtilities
  # @param ctxmap [Hash]
  # @param basectx [VoxgigSolardemoContext, nil]
  # @return [VoxgigSolardemoContext]
  MakeContext = ->(ctxmap, basectx) {
    VoxgigSolardemoContext.new(ctxmap, basectx)
  }
end
