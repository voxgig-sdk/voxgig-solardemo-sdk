using System.Collections.Concurrent;

using Xunit;

namespace VoxgigSolardemoSdk.Test;

public class ConcurrencyTestModeTest
{
    [Fact]
    public void ConcurrentTestModeRequests()
    {
        var seed = new Dictionary<string, object?>
        {
            ["entity"] = new Dictionary<string, object?>
            {
                ["moon"] = new Dictionary<string, object?> { ["route101"] = new Dictionary<string, object?> { ["id"] = "route101", ["planet_id"] = "route102" } },
            },
        };
        var client = VoxgigSolardemoSDK.TestSDK(seed, null);
        var thrown = new ConcurrentQueue<Exception>();
        var threads = new List<Thread>();
        for (var g = 0; g < 8; g++)
        {
            var thread = new Thread(() =>
            {
                for (var i = 0; i < 25; i++)
                {
                    try
                    {
                        client.Moon().Load(new Dictionary<string, object?> { ["id"] = "route101", ["planet_id"] = "route102" }, null);
                    }
                    catch (Exception e)
                    {
                        thrown.Enqueue(e);
                        return;
                    }
                }
            });
            thread.Start();
            threads.Add(thread);
        }
        threads.ForEach(t => t.Join());
        Assert.True(thrown.IsEmpty, string.Join("\n", thrown));
    }
}
