# VoxgigSolardemo SDK concurrency test in test mode.

defmodule VoxgigSolardemo.ConcurrencyTestModeTest do
  use ExUnit.Case

  alias Voxgig.Struct, as: S

  @width 8
  @creates 25

  defp ent(client), do: VoxgigSolardemo.planet(client)

  # Processes create records at once on one test-mode client: the mock reads
  # and writes the records every request of the client shares, and a write
  # that dropped another's would leave the list short.
  test "concurrent requests on one test-mode client keep every record" do
    client = VoxgigSolardemo.test()
    parent = self()

    tasks =
      for p <- 1..@width do
        Task.async(fn ->
          send(parent, {:ready, self()})

          receive do
            :go -> :ok
          end

          for i <- 1..@creates,
              made = VoxgigSolardemo.Entity.Planet.create(ent(client), S.jm(["id", "c#{p}-#{i}"])),
              match?(%VoxgigSolardemo.Error{}, made),
              do: made
        end)
      end

    ready =
      for _ <- tasks do
        receive do
          {:ready, pid} -> pid
        end
      end

    Enum.each(ready, &send(&1, :go))
    failed = Enum.concat(Task.await_many(tasks, :infinity))
    assert [] == failed, "#{length(failed)} creates failed: #{inspect(hd(failed ++ [nil]))}"

    listed = VoxgigSolardemo.Entity.Planet.list(ent(client), S.jm([]))
    assert S.islist(listed), "the list failed: #{inspect(listed)}"
    assert @width * @creates == S.size(listed), "#{S.size(listed)} of #{@width * @creates} created records are listed"
  end
end
