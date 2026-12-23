# VoxgigSolardemo SDK netsim test
#
# Network-behaviour simulation over the offline mock transport (the `test`
# feature's optional `net` block). Driven through direct/2, which needs no
# entity, so it runs for every generated SDK.

defmodule VoxgigSolardemo.NetsimTest do
  use ExUnit.Case

  alias Voxgig.Struct, as: S
  alias VoxgigSolardemo.Helpers, as: H

  test "offline simulation fails the request" do
    sdk = VoxgigSolardemo.test(H.deep(%{"net" => %{"offline" => true}}))
    res = VoxgigSolardemo.direct(sdk, H.deep(%{"path" => "/ping"}))
    assert S.getprop(res, "ok") == false
  end

  test "fail status simulation surfaces the error status" do
    sdk = VoxgigSolardemo.test(H.deep(%{"net" => %{"fail" => %{"times" => 1, "status" => 503}}}))
    res = VoxgigSolardemo.direct(sdk, H.deep(%{"path" => "/ping"}))
    assert S.getprop(res, "ok") == false
    assert S.getprop(res, "status") == 503
  end

  test "error times simulation yields a connection error" do
    sdk = VoxgigSolardemo.test(H.deep(%{"net" => %{"error" => %{"times" => 1}}}))
    res = VoxgigSolardemo.direct(sdk, H.deep(%{"path" => "/ping"}))
    assert S.getprop(res, "ok") == false
    err = S.getprop(res, "err")
    assert err != nil
    assert err.code == "netsim_conn"
  end

  test "latency simulation delays the request" do
    delay = 60
    sdk = VoxgigSolardemo.test(H.deep(%{"net" => %{"latency" => %{"min" => delay, "max" => delay}}}))
    start = System.monotonic_time(:millisecond)
    VoxgigSolardemo.direct(sdk, H.deep(%{"path" => "/ping"}))
    elapsed = System.monotonic_time(:millisecond) - start
    assert elapsed >= delay - 25
  end

  test "injectable sleep keeps latency deterministic" do
    parent = self()

    sdk =
      VoxgigSolardemo.test(H.deep(%{"net" => %{"latency" => %{"min" => 250, "max" => 250}, "sleep" => fn ms -> send(parent, {:slept, ms}) end}}))

    VoxgigSolardemo.direct(sdk, H.deep(%{"path" => "/ping"}))
    assert_receive {:slept, 250}
  end

  test "a plain test sdk still works with no net simulation" do
    sdk = VoxgigSolardemo.test()
    assert sdk != nil
  end

  test "the mock offers no text" do
    for sdk <- [
          VoxgigSolardemo.test(),
          VoxgigSolardemo.test(H.deep(%{"net" => %{"fail" => %{"times" => 1, "status" => 503}}}))
        ] do
      res = VoxgigSolardemo.direct(sdk, H.deep(%{"path" => "/ping"}))
      assert S.getprop(res, "text") == nil
    end
  end
end
