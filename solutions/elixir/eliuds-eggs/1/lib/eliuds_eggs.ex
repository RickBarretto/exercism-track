defmodule EliudsEggs do

  defp kernighan(0), do: 0
  defp kernighan(1), do: 1
  defp kernighan(x), do: 1 + kernighan(Bitwise.band(x, x - 1))

  @doc """
  Given the number, count the number of eggs.
  """  
  @spec egg_count(integer) :: non_neg_integer
  def egg_count(number), do: kernighan(number)
end
