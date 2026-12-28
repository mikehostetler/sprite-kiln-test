defmodule KilnSample.Usage do
  @moduledoc "Measure concurrent job intervals in seconds."

  @doc "Return the peak number of jobs and total runner seconds. The end time is exclusive."
  @spec measure([{non_neg_integer(), pos_integer()}]) :: %{
          peak: non_neg_integer(),
          seconds: non_neg_integer()
        }
  def measure(intervals) do
    events =
      Enum.flat_map(intervals, fn
        {a, b} when is_integer(a) and is_integer(b) and a >= 0 and b > a -> [{a, 1}, {b, -1}]
        _ -> raise ArgumentError, "invalid interval"
      end)

    {_, peak, total} =
      events
      |> Enum.sort()
      |> Enum.reduce({0, 0, 0}, fn {time, delta}, {n, peak, total} ->
        {n + delta, max(peak, n + delta), total - time * delta}
      end)

    %{peak: peak, seconds: total}
  end
end
