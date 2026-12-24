# VoxgigSolardemo SDK utility: feature_init
require_relative 'struct/voxgig_struct'
require_relative 'option'
module VoxgigSolardemoUtilities
  # @param ctx [VoxgigSolardemoContext]
  # @param f [VoxgigSolardemoBaseFeature]
  # @return [void]
  FeatureInit = ->(ctx, f) {
    fopts = VoxgigSolardemoUtilities.feature_options(ctx, f.get_name)
    f.init(ctx, fopts) if fopts["active"] == true
  }
end
