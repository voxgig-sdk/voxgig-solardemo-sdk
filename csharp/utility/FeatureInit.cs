// VoxgigSolardemo SDK utility: featureInit.

using VoxgigSolardemoSdk.Feature;

namespace VoxgigSolardemoSdk.Util;

public static partial class SdkUtility
{
    internal static void FeatureInitUtil(Context ctx, BaseFeature f)
    {
        var fopts = SdkOption.FeatureOptions(ctx, f.GetName());
        if (fopts.TryGetValue("active", out var active) && active is bool ab && ab)
        {
            f.Init(ctx, fopts);
        }
    }
}
