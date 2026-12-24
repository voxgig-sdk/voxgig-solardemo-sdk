# VoxgigSolardemo SDK utility: prepare_path
require_relative 'struct/voxgig_struct'
module VoxgigSolardemoUtilities
  # @param ctx [VoxgigSolardemoContext]
  # @return [String]
  PreparePath = ->(ctx) {
    point = ctx.point
    parts = []
    if point
      p = VoxgigSolardemoStruct.getprop(point, "parts")
      parts = p if p.is_a?(Array)
    end
    VoxgigSolardemoStruct.join(parts, "/", true)
  }
end
