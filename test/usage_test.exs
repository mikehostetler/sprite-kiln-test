defmodule KilnSample.UsageTest do
  use ExUnit.Case, async: true
  alias KilnSample.Usage

  test "zero jobs" do
    assert Usage.measure([]) == %{peak: 0, seconds: 0}
  end

  test "jobs can reuse a slot at the end of an interval" do
    assert Usage.measure([{10, 12}, {0, 10}, {0, 10}]) == %{peak: 2, seconds: 22}
  end

  test "reject malformed job intervals" do
    for bad <- [{2, 2}, {3, 1}, {-1, 4}, {"", nil}] do
      assert_raise ArgumentError, fn -> Usage.measure([bad]) end
    end
  end

  test "compare the event sweep to an independent count for each second" do
    :rand.seed(:exsss, {1, 2, 3})

    for _ <- 1..1000 do
      intervals =
        for _ <- 1..:rand.uniform(60),
            start = :rand.uniform(80),
            do: {start, start + :rand.uniform(20)}

      counts = for t <- 0..99, do: Enum.count(intervals, fn {a, b} -> a <= t and t < b end)
      assert Usage.measure(intervals) == %{peak: Enum.max(counts), seconds: Enum.sum(counts)}
    end
  end
end
