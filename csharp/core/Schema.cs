// VoxgigSolardemo SDK - generated schemas. GENERATED from the API model -
// do not edit by hand.
//
// Built from the model: `main.kit.optspec` and each feature's
// `config.options` for Optspec; the option records for Option; entity
// `fields{}.type` for Entityspec.

namespace VoxgigSolardemoSdk;

public static class SdkSchema
{
    // Built ONCE, on first use. The spec is read on every client construction
    // and never mutated, so rebuilding it per call would be pure waste — and
    // a shared dictionary is safe for the same reason the spec is a constant:
    // MakeOptions validates AGAINST it and writes into the options, never
    // into the spec.
    //
    // A static field initializer, so the CLR's type initializer gives the
    // once-only, thread-safe guarantee with no locking on the read path.

    /// <summary>The option spec MakeOptions validates client options against.</summary>
    public static readonly Dictionary<string, object?> Optspec =
        new Dictionary<string, object?>
        {
            ["allow"] = new Dictionary<string, object?>
            {
                ["method"] = new List<object?>
                {
                    "`$CHILD`",
                    "`$STRING`",
                },
                ["op"] = new List<object?>
                {
                    "`$CHILD`",
                    "`$STRING`",
                },
            },
            ["auth"] = new Dictionary<string, object?>
            {
                ["active"] = true,
                ["name"] = "",
                ["prefix"] = "",
                ["scheme"] = "",
            },
            ["base"] = "http://localhost:8000",
            ["clean"] = new Dictionary<string, object?>
            {
                ["active"] = true,
                ["hint"] = "`$INTEGER`",
                ["keys"] = new List<object?>
                {
                    "`$CHILD`",
                    "`$STRING`",
                },
                ["mask"] = "[redacted]",
                ["min"] = "`$INTEGER`",
                ["values"] = new List<object?>
                {
                    "`$CHILD`",
                    "`$STRING`",
                },
            },
            ["client"] = new Dictionary<string, object?>
            {
                ["id"] = "",
                ["scope"] = "",
                ["secret"] = "",
            },
            ["extend"] = new List<object?>
            {
                "`$NOF`",
                new Dictionary<string, object?>
                {
                    ["min"] = 1,
                },
                "`$LIST`",
                "`$NIL`",
            },
            ["headers"] = new Dictionary<string, object?>
            {
                ["`$CHILD`"] = "`$STRING`",
            },
            ["limit"] = new Dictionary<string, object?>
            {
                ["buffer"] = new List<object?>
                {
                    "`$NOF`",
                    new Dictionary<string, object?>
                    {
                        ["min"] = 1,
                    },
                    "`$NUMBER`",
                    "`$NIL`",
                },
            },
            ["params"] = new Dictionary<string, object?>
            {
                ["`$CHILD`"] = new List<object?>
                {
                    "`$NOF`",
                    new Dictionary<string, object?>
                    {
                        ["min"] = 1,
                    },
                    "`$STRING`",
                    "`$NUMBER`",
                },
            },
            ["path"] = new Dictionary<string, object?>
            {
                ["prefix"] = "",
                ["suffix"] = "",
            },
            ["refresh"] = "",
            ["server"] = new Dictionary<string, object?>
            {
                ["name"] = new List<object?>
                {
                    "`$NOF`",
                    new Dictionary<string, object?>
                    {
                        ["min"] = 1,
                    },
                    "`$STRING`",
                    "`$NIL`",
                },
                ["variable"] = new Dictionary<string, object?>
                {
                    ["`$CHILD`"] = "",
                },
            },
            ["system"] = new Dictionary<string, object?>
            {
                ["fetch"] = "`$ANY`",
                ["nonce"] = new List<object?>
                {
                    "`$NOF`",
                    new Dictionary<string, object?>
                    {
                        ["min"] = 1,
                    },
                    "`$STRING`",
                    "`$NIL`",
                },
                ["now"] = new List<object?>
                {
                    "`$NOF`",
                    new Dictionary<string, object?>
                    {
                        ["min"] = 1,
                    },
                    "`$NUMBER`",
                    "`$NIL`",
                },
            },
            ["test"] = new Dictionary<string, object?>
            {
                ["active"] = false,
            },
            ["tls"] = new Dictionary<string, object?>
            {
                ["ca"] = "",
                ["fingerprint"] = "",
            },
            ["utility"] = new Dictionary<string, object?>(),
            ["feature"] = new Dictionary<string, object?>
            {
                ["`$CHILD`"] = new Dictionary<string, object?>
                {
                    ["`$OPEN`"] = true,
                    ["active"] = new List<object?>
                    {
                        "`$NOF`",
                        new Dictionary<string, object?>
                        {
                            ["min"] = 1,
                        },
                        "`$BOOLEAN`",
                        "`$NIL`",
                    },
                },
                ["debug"] = new List<object?>
                {
                    "`$NOF`",
                    new Dictionary<string, object?>
                    {
                        ["min"] = 1,
                    },
                    new Dictionary<string, object?>
                    {
                        ["active"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            "`$BOOLEAN`",
                            "`$NIL`",
                        },
                        ["max"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            "`$NUMBER`",
                            "`$NIL`",
                        },
                        ["redact"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            "`$LIST`",
                            "`$NIL`",
                        },
                        ["trace"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            "`$BOOLEAN`",
                            "`$NIL`",
                        },
                        ["now"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            "`$FUNCTION`",
                            "`$NIL`",
                        },
                        ["sink"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            "`$FUNCTION`",
                            "`$NIL`",
                        },
                    },
                    "`$NIL`",
                },
                ["idempotency"] = new List<object?>
                {
                    "`$NOF`",
                    new Dictionary<string, object?>
                    {
                        ["min"] = 1,
                    },
                    new Dictionary<string, object?>
                    {
                        ["active"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            "`$BOOLEAN`",
                            "`$NIL`",
                        },
                        ["header"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            "`$STRING`",
                            new List<object?>
                            {
                                "`$EXACT`",
                                "",
                            },
                            "`$NIL`",
                        },
                        ["methods"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            "`$LIST`",
                            "`$NIL`",
                        },
                        ["ops"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            "`$LIST`",
                            "`$NIL`",
                        },
                        ["keygen"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            "`$FUNCTION`",
                            "`$NIL`",
                        },
                    },
                    "`$NIL`",
                },
                ["metrics"] = new List<object?>
                {
                    "`$NOF`",
                    new Dictionary<string, object?>
                    {
                        ["min"] = 1,
                    },
                    new Dictionary<string, object?>
                    {
                        ["active"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            "`$BOOLEAN`",
                            "`$NIL`",
                        },
                        ["now"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            "`$FUNCTION`",
                            "`$NIL`",
                        },
                        ["sink"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            "`$FUNCTION`",
                            "`$NIL`",
                        },
                    },
                    "`$NIL`",
                },
                ["paging"] = new List<object?>
                {
                    "`$NOF`",
                    new Dictionary<string, object?>
                    {
                        ["min"] = 1,
                    },
                    new Dictionary<string, object?>
                    {
                        ["active"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            "`$BOOLEAN`",
                            "`$NIL`",
                        },
                        ["variable"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            new Dictionary<string, object?>
                            {
                                ["after"] = new List<object?>
                                {
                                    "`$NOF`",
                                    new Dictionary<string, object?>
                                    {
                                        ["min"] = 1,
                                    },
                                    "`$STRING`",
                                    new List<object?>
                                    {
                                        "`$EXACT`",
                                        "",
                                    },
                                    "`$NIL`",
                                },
                                ["first"] = new List<object?>
                                {
                                    "`$NOF`",
                                    new Dictionary<string, object?>
                                    {
                                        ["min"] = 1,
                                    },
                                    "`$STRING`",
                                    new List<object?>
                                    {
                                        "`$EXACT`",
                                        "",
                                    },
                                    "`$NIL`",
                                },
                            },
                            "`$NIL`",
                        },
                        ["param"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            new Dictionary<string, object?>
                            {
                                ["cursor"] = new List<object?>
                                {
                                    "`$NOF`",
                                    new Dictionary<string, object?>
                                    {
                                        ["min"] = 1,
                                    },
                                    "`$STRING`",
                                    new List<object?>
                                    {
                                        "`$EXACT`",
                                        "",
                                    },
                                    "`$NIL`",
                                },
                                ["limit"] = new List<object?>
                                {
                                    "`$NOF`",
                                    new Dictionary<string, object?>
                                    {
                                        ["min"] = 1,
                                    },
                                    "`$STRING`",
                                    new List<object?>
                                    {
                                        "`$EXACT`",
                                        "",
                                    },
                                    "`$NIL`",
                                },
                                ["page"] = new List<object?>
                                {
                                    "`$NOF`",
                                    new Dictionary<string, object?>
                                    {
                                        ["min"] = 1,
                                    },
                                    "`$STRING`",
                                    new List<object?>
                                    {
                                        "`$EXACT`",
                                        "",
                                    },
                                    "`$NIL`",
                                },
                            },
                            "`$NIL`",
                        },
                        ["next"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            "`$STRING`",
                            new List<object?>
                            {
                                "`$EXACT`",
                                "",
                            },
                            "`$NIL`",
                        },
                        ["start"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            "`$NUMBER`",
                            "`$NIL`",
                        },
                        ["limit"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            "`$NUMBER`",
                            "`$NIL`",
                        },
                        ["ops"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            "`$LIST`",
                            "`$NIL`",
                        },
                    },
                    "`$NIL`",
                },
                ["ratelimit"] = new List<object?>
                {
                    "`$NOF`",
                    new Dictionary<string, object?>
                    {
                        ["min"] = 1,
                    },
                    new Dictionary<string, object?>
                    {
                        ["active"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            "`$BOOLEAN`",
                            "`$NIL`",
                        },
                        ["rate"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            "`$NUMBER`",
                            "`$NIL`",
                        },
                        ["burst"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            "`$NUMBER`",
                            "`$NIL`",
                        },
                        ["now"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            "`$FUNCTION`",
                            "`$NIL`",
                        },
                        ["sleep"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            "`$FUNCTION`",
                            "`$NIL`",
                        },
                    },
                    "`$NIL`",
                },
                ["retry"] = new List<object?>
                {
                    "`$NOF`",
                    new Dictionary<string, object?>
                    {
                        ["min"] = 1,
                    },
                    new Dictionary<string, object?>
                    {
                        ["active"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            "`$BOOLEAN`",
                            "`$NIL`",
                        },
                        ["factor"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            "`$NUMBER`",
                            "`$NIL`",
                        },
                        ["delay"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            new Dictionary<string, object?>
                            {
                                ["max"] = new List<object?>
                                {
                                    "`$NOF`",
                                    new Dictionary<string, object?>
                                    {
                                        ["min"] = 1,
                                    },
                                    "`$NUMBER`",
                                    "`$NIL`",
                                },
                                ["min"] = new List<object?>
                                {
                                    "`$NOF`",
                                    new Dictionary<string, object?>
                                    {
                                        ["min"] = 1,
                                    },
                                    "`$NUMBER`",
                                    "`$NIL`",
                                },
                            },
                            "`$NIL`",
                        },
                        ["count"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            "`$NUMBER`",
                            "`$NIL`",
                        },
                        ["statuses"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            "`$LIST`",
                            "`$NIL`",
                        },
                        ["jitter"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            "`$BOOLEAN`",
                            "`$NIL`",
                        },
                        ["sleep"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            "`$FUNCTION`",
                            "`$NIL`",
                        },
                    },
                    "`$NIL`",
                },
                ["secrets"] = new List<object?>
                {
                    "`$NOF`",
                    new Dictionary<string, object?>
                    {
                        ["min"] = 1,
                    },
                    new Dictionary<string, object?>
                    {
                        ["active"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            "`$BOOLEAN`",
                            "`$NIL`",
                        },
                        ["cache"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            "`$BOOLEAN`",
                            "`$NIL`",
                        },
                        ["exchange"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            new Dictionary<string, object?>
                            {
                                ["active"] = new List<object?>
                                {
                                    "`$NOF`",
                                    new Dictionary<string, object?>
                                    {
                                        ["min"] = 1,
                                    },
                                    "`$BOOLEAN`",
                                    "`$NIL`",
                                },
                                ["grant"] = new List<object?>
                                {
                                    "`$NOF`",
                                    new Dictionary<string, object?>
                                    {
                                        ["min"] = 1,
                                    },
                                    "`$STRING`",
                                    new List<object?>
                                    {
                                        "`$EXACT`",
                                        "",
                                    },
                                    "`$NIL`",
                                },
                                ["method"] = new List<object?>
                                {
                                    "`$NOF`",
                                    new Dictionary<string, object?>
                                    {
                                        ["min"] = 1,
                                    },
                                    "`$STRING`",
                                    new List<object?>
                                    {
                                        "`$EXACT`",
                                        "",
                                    },
                                    "`$NIL`",
                                },
                                ["path"] = new List<object?>
                                {
                                    "`$NOF`",
                                    new Dictionary<string, object?>
                                    {
                                        ["min"] = 1,
                                    },
                                    "`$STRING`",
                                    new List<object?>
                                    {
                                        "`$EXACT`",
                                        "",
                                    },
                                    "`$NIL`",
                                },
                                ["redirect"] = new List<object?>
                                {
                                    "`$NOF`",
                                    new Dictionary<string, object?>
                                    {
                                        ["min"] = 1,
                                    },
                                    "`$STRING`",
                                    new List<object?>
                                    {
                                        "`$EXACT`",
                                        "",
                                    },
                                    "`$NIL`",
                                },
                                ["request"] = new List<object?>
                                {
                                    "`$NOF`",
                                    new Dictionary<string, object?>
                                    {
                                        ["min"] = 1,
                                    },
                                    "`$STRING`",
                                    new List<object?>
                                    {
                                        "`$EXACT`",
                                        "",
                                    },
                                    "`$NIL`",
                                },
                                ["response"] = new List<object?>
                                {
                                    "`$NOF`",
                                    new Dictionary<string, object?>
                                    {
                                        ["min"] = 1,
                                    },
                                    "`$STRING`",
                                    new List<object?>
                                    {
                                        "`$EXACT`",
                                        "",
                                    },
                                    "`$NIL`",
                                },
                                ["retries"] = new List<object?>
                                {
                                    "`$NOF`",
                                    new Dictionary<string, object?>
                                    {
                                        ["min"] = 1,
                                    },
                                    "`$NUMBER`",
                                    "`$NIL`",
                                },
                                ["statuses"] = new List<object?>
                                {
                                    "`$NOF`",
                                    new Dictionary<string, object?>
                                    {
                                        ["min"] = 1,
                                    },
                                    "`$LIST`",
                                    "`$NIL`",
                                },
                                ["url"] = new List<object?>
                                {
                                    "`$NOF`",
                                    new Dictionary<string, object?>
                                    {
                                        ["min"] = 1,
                                    },
                                    new List<object?>
                                    {
                                        "`$EXACT`",
                                        "",
                                    },
                                    new List<object?>
                                    {
                                        "`$LIKE`",
                                        "^[Hh][Tt][Tt][Pp][Ss]?://[^/?#]",
                                    },
                                    "`$NIL`",
                                    "`$NIL`",
                                },
                            },
                            "`$NIL`",
                        },
                        ["name"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            "`$STRING`",
                            new List<object?>
                            {
                                "`$EXACT`",
                                "",
                            },
                            "`$NIL`",
                        },
                        ["providers"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            "`$LIST`",
                            "`$NIL`",
                        },
                    },
                    "`$NIL`",
                },
                ["test"] = new List<object?>
                {
                    "`$NOF`",
                    new Dictionary<string, object?>
                    {
                        ["min"] = 1,
                    },
                    new Dictionary<string, object?>
                    {
                        ["active"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            "`$BOOLEAN`",
                            "`$NIL`",
                        },
                        ["binary"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            "`$MAP`",
                            "`$NIL`",
                        },
                        ["entity"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            "`$MAP`",
                            "`$NIL`",
                        },
                        ["net"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            new Dictionary<string, object?>
                            {
                                ["body"] = new List<object?>
                                {
                                    "`$NOF`",
                                    new Dictionary<string, object?>
                                    {
                                        ["min"] = 1,
                                    },
                                    "`$MAP`",
                                    "`$NIL`",
                                },
                                ["error"] = new List<object?>
                                {
                                    "`$NOF`",
                                    new Dictionary<string, object?>
                                    {
                                        ["min"] = 1,
                                    },
                                    new Dictionary<string, object?>
                                    {
                                        ["times"] = new List<object?>
                                        {
                                            "`$NOF`",
                                            new Dictionary<string, object?>
                                            {
                                                ["min"] = 1,
                                            },
                                            "`$NUMBER`",
                                            "`$NIL`",
                                        },
                                    },
                                    "`$NIL`",
                                },
                                ["fail"] = new List<object?>
                                {
                                    "`$NOF`",
                                    new Dictionary<string, object?>
                                    {
                                        ["min"] = 1,
                                    },
                                    new Dictionary<string, object?>
                                    {
                                        ["status"] = new List<object?>
                                        {
                                            "`$NOF`",
                                            new Dictionary<string, object?>
                                            {
                                                ["min"] = 1,
                                            },
                                            "`$NUMBER`",
                                            "`$NIL`",
                                        },
                                        ["times"] = new List<object?>
                                        {
                                            "`$NOF`",
                                            new Dictionary<string, object?>
                                            {
                                                ["min"] = 1,
                                            },
                                            "`$NUMBER`",
                                            "`$NIL`",
                                        },
                                    },
                                    "`$NIL`",
                                },
                                ["latency"] = new List<object?>
                                {
                                    "`$NOF`",
                                    new Dictionary<string, object?>
                                    {
                                        ["min"] = 1,
                                    },
                                    new Dictionary<string, object?>
                                    {
                                        ["max"] = new List<object?>
                                        {
                                            "`$NOF`",
                                            new Dictionary<string, object?>
                                            {
                                                ["min"] = 1,
                                            },
                                            "`$NUMBER`",
                                            "`$NIL`",
                                        },
                                        ["min"] = new List<object?>
                                        {
                                            "`$NOF`",
                                            new Dictionary<string, object?>
                                            {
                                                ["min"] = 1,
                                            },
                                            "`$NUMBER`",
                                            "`$NIL`",
                                        },
                                    },
                                    "`$NIL`",
                                },
                                ["offline"] = new List<object?>
                                {
                                    "`$NOF`",
                                    new Dictionary<string, object?>
                                    {
                                        ["min"] = 1,
                                    },
                                    "`$BOOLEAN`",
                                    "`$NIL`",
                                },
                                ["sleep"] = new List<object?>
                                {
                                    "`$NOF`",
                                    new Dictionary<string, object?>
                                    {
                                        ["min"] = 1,
                                    },
                                    "`$FUNCTION`",
                                    "`$NIL`",
                                },
                            },
                            "`$NIL`",
                        },
                    },
                    "`$NIL`",
                },
                ["timeout"] = new List<object?>
                {
                    "`$NOF`",
                    new Dictionary<string, object?>
                    {
                        ["min"] = 1,
                    },
                    new Dictionary<string, object?>
                    {
                        ["active"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            "`$BOOLEAN`",
                            "`$NIL`",
                        },
                        ["ms"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            "`$NUMBER`",
                            "`$NIL`",
                        },
                        ["timer"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            new Dictionary<string, object?>
                            {
                                ["clear"] = new List<object?>
                                {
                                    "`$NOF`",
                                    new Dictionary<string, object?>
                                    {
                                        ["min"] = 1,
                                    },
                                    "`$FUNCTION`",
                                    "`$NIL`",
                                },
                                ["set"] = new List<object?>
                                {
                                    "`$NOF`",
                                    new Dictionary<string, object?>
                                    {
                                        ["min"] = 1,
                                    },
                                    "`$FUNCTION`",
                                    "`$NIL`",
                                },
                            },
                            "`$NIL`",
                        },
                        ["now"] = new List<object?>
                        {
                            "`$NOF`",
                            new Dictionary<string, object?>
                            {
                                ["min"] = 1,
                            },
                            "`$FUNCTION`",
                            "`$NIL`",
                        },
                    },
                    "`$NIL`",
                },
            },
        };

    /// <summary>
    /// Each option by id: its slot in the table make-options builds, the path
    /// a caller sets it at, the earlier paths and form a caller is refused at, and its flags.
    /// </summary>
    public static readonly Dictionary<string, OptionEntry> Option = new()
    {
        ["allow.method"] = new OptionEntry { Slot = 0, Path = "allow.method", Active = true, Earlier = new OptionEarlier { At = "allow.method", From = "string", Code = "option_retyped", Text = "is a list now: pass ['GET', 'POST'] in place of 'GET,POST'" }, Default = new List<object?>
            {
                "GET",
                "PUT",
                "POST",
                "PATCH",
                "DELETE",
                "OPTIONS",
            } },
        ["allow.op"] = new OptionEntry { Slot = 1, Path = "allow.op", Active = true, Earlier = new OptionEarlier { At = "allow.op", From = "string", Code = "option_retyped", Text = "is a list now: pass ['load', 'list'] in place of 'load,list'" }, Default = new List<object?>
            {
                "create",
                "update",
                "patch",
                "load",
                "list",
                "remove",
                "command",
                "direct",
                "graphql",
            } },
        ["apikey"] = new OptionEntry { Slot = 2, Path = "apikey", Active = false, Secret = true, Default = "", Unused = "this API declares no credential" },
        ["auth"] = new OptionEntry { Slot = 3, Path = "auth", Active = true, Earlier = new OptionEarlier { At = "auth", From = "null", Code = "option_retyped", Text = "is a map now: pass { active: false } in place of null" } },
        ["auth.active"] = new OptionEntry { Slot = 4, Path = "auth.active", Active = true },
        ["auth.basic"] = new OptionEntry { Slot = 5, Path = "auth.basic", Active = false, Retired = "the API definition decides whether a scheme is HTTP Basic", Default = false },
        ["auth.in"] = new OptionEntry { Slot = 6, Path = "auth.in", Active = false, Retired = "the API definition decides where the credential is sent", Default = "" },
        ["auth.name"] = new OptionEntry { Slot = 7, Path = "auth.name", Active = true },
        ["auth.prefix"] = new OptionEntry { Slot = 8, Path = "auth.prefix", Active = true },
        ["auth.scheme"] = new OptionEntry { Slot = 9, Path = "auth.scheme", Active = true },
        ["base"] = new OptionEntry { Slot = 10, Path = "base", Active = true },
        ["clean.active"] = new OptionEntry { Slot = 11, Path = "clean.active", Active = true },
        ["clean.hint"] = new OptionEntry { Slot = 12, Path = "clean.hint", Active = true, Earlier = new OptionEarlier { At = "clean.hint", From = "string", Code = "option_retyped", Text = "is an integer now: pass 2 in place of '2'" }, Default = 0 },
        ["clean.keys"] = new OptionEntry { Slot = 13, Path = "clean.keys", Active = true, Earlier = new OptionEarlier { At = "clean.keys", From = "string", Code = "option_retyped", Text = "is a list now: pass ['key', 'secret'] in place of 'key,secret'" }, Default = new List<object?>
            {
                "key",
                "secret",
                "token",
                "refresh",
                "password",
                "passwd",
                "authorization",
                "cookie",
                "credential",
                "signature",
            } },
        ["clean.mask"] = new OptionEntry { Slot = 14, Path = "clean.mask", Active = true },
        ["clean.min"] = new OptionEntry { Slot = 15, Path = "clean.min", Active = true, Earlier = new OptionEarlier { At = "clean.min", From = "string", Code = "option_retyped", Text = "is an integer now: pass 4 in place of '4'" }, Default = 4 },
        ["clean.values"] = new OptionEntry { Slot = 16, Path = "clean.values", Active = true, Earlier = new OptionEarlier { At = "clean.values", From = "string", Code = "option_retyped", Text = "is a list now: pass ['one', 'two'] in place of 'one,two'" }, Default = new List<object?>() },
        ["client.id"] = new OptionEntry { Slot = 17, Path = "client.id", Was = new[] { "feature.secrets.exchange.clientid" }, Active = true, Secret = true, Feature = "secrets", Key = "exchange.clientid" },
        ["client.scope"] = new OptionEntry { Slot = 18, Path = "client.scope", Was = new[] { "feature.secrets.exchange.scope" }, Active = true, Feature = "secrets", Key = "exchange.scope" },
        ["client.secret"] = new OptionEntry { Slot = 19, Path = "client.secret", Was = new[] { "feature.secrets.exchange.clientsecret" }, Active = true, Secret = true, Feature = "secrets", Key = "exchange.clientsecret" },
        ["entity"] = new OptionEntry { Slot = 20, Path = "entity", Active = false, Retired = "no client reads it" },
        ["extend"] = new OptionEntry { Slot = 21, Path = "extend", Active = true },
        ["feature"] = new OptionEntry { Slot = 22, Path = "feature", Active = true },
        ["feature.debug.active"] = new OptionEntry { Slot = 23, Path = "feature.debug.active", Active = true, Feature = "debug", Key = "active" },
        ["feature.debug.max"] = new OptionEntry { Slot = 24, Path = "feature.debug.max", Active = true, Feature = "debug", Key = "max" },
        ["feature.debug.now"] = new OptionEntry { Slot = 25, Path = "feature.debug.now", Active = true, Feature = "debug", Key = "now" },
        ["feature.debug.redact"] = new OptionEntry { Slot = 26, Path = "feature.debug.redact", Active = true, Feature = "debug", Key = "redact" },
        ["feature.debug.sink"] = new OptionEntry { Slot = 27, Path = "feature.debug.sink", Was = new[] { "feature.debug.onEntry" }, Active = true, Feature = "debug", Key = "onEntry" },
        ["feature.debug.trace"] = new OptionEntry { Slot = 28, Path = "feature.debug.trace", Active = true, Feature = "debug", Key = "trace" },
        ["feature.idempotency.active"] = new OptionEntry { Slot = 29, Path = "feature.idempotency.active", Active = true, Feature = "idempotency", Key = "active" },
        ["feature.idempotency.header"] = new OptionEntry { Slot = 30, Path = "feature.idempotency.header", Active = true, Feature = "idempotency", Key = "header" },
        ["feature.idempotency.keygen"] = new OptionEntry { Slot = 31, Path = "feature.idempotency.keygen", Active = true, Feature = "idempotency", Key = "keygen" },
        ["feature.idempotency.methods"] = new OptionEntry { Slot = 32, Path = "feature.idempotency.methods", Active = true, Feature = "idempotency", Key = "methods" },
        ["feature.idempotency.ops"] = new OptionEntry { Slot = 33, Path = "feature.idempotency.ops", Active = true, Feature = "idempotency", Key = "ops" },
        ["feature.metrics.active"] = new OptionEntry { Slot = 34, Path = "feature.metrics.active", Active = true, Feature = "metrics", Key = "active" },
        ["feature.metrics.now"] = new OptionEntry { Slot = 35, Path = "feature.metrics.now", Active = true, Feature = "metrics", Key = "now" },
        ["feature.metrics.sink"] = new OptionEntry { Slot = 36, Path = "feature.metrics.sink", Active = true, Feature = "metrics", Key = "sink" },
        ["feature.paging.active"] = new OptionEntry { Slot = 37, Path = "feature.paging.active", Active = true, Feature = "paging", Key = "active" },
        ["feature.paging.limit"] = new OptionEntry { Slot = 38, Path = "feature.paging.limit", Active = true, Feature = "paging", Key = "limit" },
        ["feature.paging.next"] = new OptionEntry { Slot = 39, Path = "feature.paging.next", Active = true, Feature = "paging", Key = "next" },
        ["feature.paging.ops"] = new OptionEntry { Slot = 40, Path = "feature.paging.ops", Active = true, Feature = "paging", Key = "ops" },
        ["feature.paging.param.cursor"] = new OptionEntry { Slot = 41, Path = "feature.paging.param.cursor", Was = new[] { "feature.paging.cursorParam" }, Active = true, Feature = "paging", Key = "cursorParam" },
        ["feature.paging.param.limit"] = new OptionEntry { Slot = 42, Path = "feature.paging.param.limit", Was = new[] { "feature.paging.limitParam" }, Active = true, Feature = "paging", Key = "limitParam" },
        ["feature.paging.param.page"] = new OptionEntry { Slot = 43, Path = "feature.paging.param.page", Was = new[] { "feature.paging.pageParam" }, Active = true, Feature = "paging", Key = "pageParam" },
        ["feature.paging.start"] = new OptionEntry { Slot = 44, Path = "feature.paging.start", Was = new[] { "feature.paging.startPage" }, Active = true, Feature = "paging", Key = "startPage" },
        ["feature.paging.variable.after"] = new OptionEntry { Slot = 45, Path = "feature.paging.variable.after", Was = new[] { "feature.paging.afterVar" }, Active = true, Feature = "paging", Key = "afterVar" },
        ["feature.paging.variable.first"] = new OptionEntry { Slot = 46, Path = "feature.paging.variable.first", Was = new[] { "feature.paging.firstVar" }, Active = true, Feature = "paging", Key = "firstVar" },
        ["feature.ratelimit.active"] = new OptionEntry { Slot = 47, Path = "feature.ratelimit.active", Active = true, Feature = "ratelimit", Key = "active" },
        ["feature.ratelimit.burst"] = new OptionEntry { Slot = 48, Path = "feature.ratelimit.burst", Active = true, Feature = "ratelimit", Key = "burst" },
        ["feature.ratelimit.now"] = new OptionEntry { Slot = 49, Path = "feature.ratelimit.now", Active = true, Feature = "ratelimit", Key = "now" },
        ["feature.ratelimit.rate"] = new OptionEntry { Slot = 50, Path = "feature.ratelimit.rate", Active = true, Feature = "ratelimit", Key = "rate" },
        ["feature.ratelimit.sleep"] = new OptionEntry { Slot = 51, Path = "feature.ratelimit.sleep", Active = true, Feature = "ratelimit", Key = "sleep" },
        ["feature.retry.active"] = new OptionEntry { Slot = 52, Path = "feature.retry.active", Active = true, Feature = "retry", Key = "active" },
        ["feature.retry.count"] = new OptionEntry { Slot = 53, Path = "feature.retry.count", Was = new[] { "feature.retry.retries" }, Active = true, Feature = "retry", Key = "retries" },
        ["feature.retry.delay.max"] = new OptionEntry { Slot = 54, Path = "feature.retry.delay.max", Was = new[] { "feature.retry.maxDelay" }, Active = true, Feature = "retry", Key = "maxDelay" },
        ["feature.retry.delay.min"] = new OptionEntry { Slot = 55, Path = "feature.retry.delay.min", Was = new[] { "feature.retry.minDelay" }, Active = true, Feature = "retry", Key = "minDelay" },
        ["feature.retry.factor"] = new OptionEntry { Slot = 56, Path = "feature.retry.factor", Active = true, Feature = "retry", Key = "factor" },
        ["feature.retry.jitter"] = new OptionEntry { Slot = 57, Path = "feature.retry.jitter", Active = true, Feature = "retry", Key = "jitter" },
        ["feature.retry.sleep"] = new OptionEntry { Slot = 58, Path = "feature.retry.sleep", Active = true, Feature = "retry", Key = "sleep" },
        ["feature.retry.statuses"] = new OptionEntry { Slot = 59, Path = "feature.retry.statuses", Active = true, Feature = "retry", Key = "statuses" },
        ["feature.secrets.active"] = new OptionEntry { Slot = 60, Path = "feature.secrets.active", Active = true, Feature = "secrets", Key = "active" },
        ["feature.secrets.cache"] = new OptionEntry { Slot = 61, Path = "feature.secrets.cache", Active = true, Feature = "secrets", Key = "cache" },
        ["feature.secrets.exchange.active"] = new OptionEntry { Slot = 62, Path = "feature.secrets.exchange.active", Active = true, Feature = "secrets", Key = "exchange.active" },
        ["feature.secrets.exchange.grant"] = new OptionEntry { Slot = 63, Path = "feature.secrets.exchange.grant", Active = true, Feature = "secrets", Key = "exchange.grant" },
        ["feature.secrets.exchange.method"] = new OptionEntry { Slot = 64, Path = "feature.secrets.exchange.method", Active = true, Feature = "secrets", Key = "exchange.method" },
        ["feature.secrets.exchange.path"] = new OptionEntry { Slot = 65, Path = "feature.secrets.exchange.path", Active = true, Feature = "secrets", Key = "exchange.path" },
        ["feature.secrets.exchange.redirect"] = new OptionEntry { Slot = 66, Path = "feature.secrets.exchange.redirect", Active = true, Feature = "secrets", Key = "exchange.redirect" },
        ["feature.secrets.exchange.request"] = new OptionEntry { Slot = 67, Path = "feature.secrets.exchange.request", Active = true, Feature = "secrets", Key = "exchange.request" },
        ["feature.secrets.exchange.response"] = new OptionEntry { Slot = 68, Path = "feature.secrets.exchange.response", Active = true, Feature = "secrets", Key = "exchange.response" },
        ["feature.secrets.exchange.retries"] = new OptionEntry { Slot = 69, Path = "feature.secrets.exchange.retries", Active = true, Feature = "secrets", Key = "exchange.retries" },
        ["feature.secrets.exchange.statuses"] = new OptionEntry { Slot = 70, Path = "feature.secrets.exchange.statuses", Active = true, Feature = "secrets", Key = "exchange.statuses" },
        ["feature.secrets.exchange.url"] = new OptionEntry { Slot = 71, Path = "feature.secrets.exchange.url", Active = true, Feature = "secrets", Key = "exchange.url" },
        ["feature.secrets.name"] = new OptionEntry { Slot = 72, Path = "feature.secrets.name", Active = true, Feature = "secrets", Key = "name" },
        ["feature.secrets.providers"] = new OptionEntry { Slot = 73, Path = "feature.secrets.providers", Active = true, Feature = "secrets", Key = "providers" },
        ["feature.test.active"] = new OptionEntry { Slot = 74, Path = "feature.test.active", Active = true, Feature = "test", Key = "active" },
        ["feature.test.binary"] = new OptionEntry { Slot = 75, Path = "feature.test.binary", Active = true, Feature = "test", Key = "binary" },
        ["feature.test.entity"] = new OptionEntry { Slot = 76, Path = "feature.test.entity", Active = true, Feature = "test", Key = "entity" },
        ["feature.test.net.body"] = new OptionEntry { Slot = 77, Path = "feature.test.net.body", Active = true, Feature = "test", Key = "net.body" },
        ["feature.test.net.error.times"] = new OptionEntry { Slot = 78, Path = "feature.test.net.error.times", Was = new[] { "feature.test.net.errorTimes" }, Active = true, Feature = "test", Key = "net.errorTimes" },
        ["feature.test.net.fail.status"] = new OptionEntry { Slot = 79, Path = "feature.test.net.fail.status", Was = new[] { "feature.test.net.failStatus" }, Active = true, Feature = "test", Key = "net.failStatus" },
        ["feature.test.net.fail.times"] = new OptionEntry { Slot = 80, Path = "feature.test.net.fail.times", Was = new[] { "feature.test.net.failTimes" }, Active = true, Feature = "test", Key = "net.failTimes" },
        ["feature.test.net.latency.max"] = new OptionEntry { Slot = 81, Path = "feature.test.net.latency.max", Active = true, Feature = "test", Key = "net.latency.max" },
        ["feature.test.net.latency.min"] = new OptionEntry { Slot = 82, Path = "feature.test.net.latency.min", Active = true, Earlier = new OptionEarlier { At = "feature.test.net.latency", From = "number", Code = "option_retyped", Text = "is a map now: pass { min: 20, max: 20 } in place of 20" }, Feature = "test", Key = "net.latency.min" },
        ["feature.test.net.offline"] = new OptionEntry { Slot = 83, Path = "feature.test.net.offline", Active = true, Feature = "test", Key = "net.offline" },
        ["feature.test.net.sleep"] = new OptionEntry { Slot = 84, Path = "feature.test.net.sleep", Active = true, Feature = "test", Key = "net.sleep" },
        ["feature.timeout.active"] = new OptionEntry { Slot = 85, Path = "feature.timeout.active", Active = true, Feature = "timeout", Key = "active" },
        ["feature.timeout.ms"] = new OptionEntry { Slot = 86, Path = "feature.timeout.ms", Active = true, Feature = "timeout", Key = "ms" },
        ["feature.timeout.now"] = new OptionEntry { Slot = 87, Path = "feature.timeout.now", Active = true, Feature = "timeout", Key = "now" },
        ["feature.timeout.timer.clear"] = new OptionEntry { Slot = 88, Path = "feature.timeout.timer.clear", Was = new[] { "feature.timeout.clearTimer" }, Active = true, Feature = "timeout", Key = "clearTimer" },
        ["feature.timeout.timer.set"] = new OptionEntry { Slot = 89, Path = "feature.timeout.timer.set", Was = new[] { "feature.timeout.setTimer" }, Active = true, Feature = "timeout", Key = "setTimer" },
        ["headers"] = new OptionEntry { Slot = 90, Path = "headers", Active = true },
        ["key.id"] = new OptionEntry { Slot = 91, Path = "key.id", Was = new[] { "apikey" }, Active = false, Secret = true, Default = "", Unused = "this API declares no credential" },
        ["key.secret"] = new OptionEntry { Slot = 92, Path = "key.secret", Was = new[] { "secret" }, Active = false, Secret = true, Default = "", Unused = "this API declares no credential" },
        ["limit.buffer"] = new OptionEntry { Slot = 93, Path = "limit.buffer", Was = new[] { "maxBuffer" }, Active = true },
        ["params"] = new OptionEntry { Slot = 94, Path = "params", Active = true },
        ["password"] = new OptionEntry { Slot = 95, Path = "password", Was = new[] { "secret" }, Active = false, Secret = true, Default = "", Unused = "this API declares no credential" },
        ["path.prefix"] = new OptionEntry { Slot = 96, Path = "path.prefix", Was = new[] { "prefix" }, Active = true },
        ["path.suffix"] = new OptionEntry { Slot = 97, Path = "path.suffix", Was = new[] { "suffix" }, Active = true },
        ["refresh"] = new OptionEntry { Slot = 98, Path = "refresh", Was = new[] { "feature.secrets.exchange.refresh" }, Active = true, Secret = true, Feature = "secrets", Key = "exchange.refresh" },
        ["server.name"] = new OptionEntry { Slot = 99, Path = "server.name", Active = true, Earlier = new OptionEarlier { At = "server", From = "string", Code = "option_moved", Text = "has moved: set server.name instead" } },
        ["server.variable"] = new OptionEntry { Slot = 100, Path = "server.variable", Active = true, Earlier = new OptionEarlier { At = "server", From = "map", Code = "option_moved", Text = "has moved: set server.variable instead" } },
        ["system.fetch"] = new OptionEntry { Slot = 101, Path = "system.fetch", Active = true },
        ["system.nonce"] = new OptionEntry { Slot = 102, Path = "system.nonce", Active = true },
        ["system.now"] = new OptionEntry { Slot = 103, Path = "system.now", Active = true },
        ["test.active"] = new OptionEntry { Slot = 104, Path = "test.active", Active = true },
        ["test.entity"] = new OptionEntry { Slot = 105, Path = "test.entity", Active = false, Retired = "no client reads it, and the test feature reads its own entity option" },
        ["tls.ca"] = new OptionEntry { Slot = 106, Path = "tls.ca", Active = true },
        ["tls.fingerprint"] = new OptionEntry { Slot = 107, Path = "tls.fingerprint", Active = true },
        ["token"] = new OptionEntry { Slot = 108, Path = "token", Was = new[] { "apikey" }, Active = false, Secret = true, Default = "", Unused = "this API declares no credential" },
        ["username"] = new OptionEntry { Slot = 109, Path = "username", Was = new[] { "apikey" }, Active = false, Secret = true, Default = "", Unused = "this API declares no credential" },
        ["utility"] = new OptionEntry { Slot = 110, Path = "utility", Active = true },
    };

    /// <summary>Per-entity data and request specs, keyed by entity name.</summary>
    public static readonly Dictionary<string, object?> Entityspec =
        new Dictionary<string, object?>();
}
