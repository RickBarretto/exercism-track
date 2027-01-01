defmodule CollatzConjecture do
  defguardp even?(x) when rem(x, 2) == 0
  defp inc(x), do: x + 1

  defp calc(1, count), do: count
  defp calc(x, count) when even?(x), do: calc(div(x, 2), inc(count))
  defp calc(x, count), do: calc(inc(x * 3), inc(count))

  @doc """
  calc/1 takes an integer and returns the number of steps required to get the
  number to 1 when following the rules:
    - if number is odd, multiply with 3 and add 1
    - if number is even, divide by 2
  """
  @spec calc(input :: pos_integer()) :: non_neg_integer()  
  def calc(input) when input <= 0, do: raise FunctionClauseError
  def calc(input), do: calc(input, 0)
end
