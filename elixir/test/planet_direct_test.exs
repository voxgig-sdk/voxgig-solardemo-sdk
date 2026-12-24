# Planet direct test (offline, mock system.fetch)

defmodule VoxgigSolardemo.PlanetDirectTest do
  use ExUnit.Case

  alias Voxgig.Struct, as: S
  alias VoxgigSolardemo.Helpers, as: H

  # A recording live-mode SDK whose transport returns `canned`, read from `body`.
  defp mk(canned, body) do
    parent = self()

    fetch = fn url, _fetchdef ->
      send(parent, {:called, url})
      {S.jm(["status", 200, "statusText", "OK", "headers", S.jm([]), "json", fn -> canned end, "body", body]), nil}
    end

    VoxgigSolardemo.new(VoxgigSolardemo.Omni.at_path(S.jm(["auth", VoxgigSolardemo.Omni.auth_off(), "base", "http://localhost:8080", "system", S.jm(["fetch", fetch])])))
  end

  test "should direct list planet" do
    canned = S.jt([S.jm(["id", "direct01"]), S.jm(["id", "direct02"])])
    body = ~s([{"id":"direct01"},{"id":"direct02"}])
    sdk = mk(canned, body)
    res = VoxgigSolardemo.direct(sdk, H.deep(%{"path" => "/planet", "method" => "GET", "params" => %{}}))
    assert S.getprop(res, "ok") == true
    assert H.to_int(S.getprop(res, "status")) == 200
    assert S.islist(S.getprop(res, "data"))
    assert S.size(S.getprop(res, "data")) == 2
    assert S.getprop(res, "text") == body
    assert_received {:called, _url}
  end

  test "should direct load planet" do
    canned = S.jm(["id", "direct01"])
    body = ~s({"id":"direct01"})
    sdk = mk(canned, body)
    res = VoxgigSolardemo.direct(sdk, H.deep(%{"path" => "/planet/direct01", "method" => "GET", "params" => %{}}))
    assert S.getprop(res, "ok") == true
    assert H.to_int(S.getprop(res, "status")) == 200
    data = S.getprop(res, "data")
    assert S.ismap(data)
    assert S.getprop(data, "id") == "direct01"
    assert S.getprop(res, "text") == body
    assert_received {:called, _url}
  end
end
