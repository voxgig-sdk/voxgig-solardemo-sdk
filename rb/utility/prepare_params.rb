# VoxgigSolardemo SDK utility: prepare_params
require_relative 'struct/voxgig_struct'
module VoxgigSolardemoUtilities
  # @param ctx [VoxgigSolardemoContext]
  # @return [Hash]
  PrepareParams = ->(ctx) {
    utility = ctx.utility
    point = ctx.point
    params = []
    if point
      args = VoxgigSolardemoStruct.getprop(point, "args")
      if args.is_a?(Hash)
        p = VoxgigSolardemoStruct.getprop(args, "params")
        params = p if p.is_a?(Array)
      end
    end
    out = {}
    params.each do |pd|
      next unless pd.is_a?(Hash) && pd["name"].is_a?(String) && !pd["name"].empty?
      val = utility.param.call(ctx, pd)
      out[pd["name"]] = val if val
    end
    out
  }
end
