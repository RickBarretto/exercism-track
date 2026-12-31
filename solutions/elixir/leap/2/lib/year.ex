defmodule Year do

  @doc "Returns whether 'year' is divisible by some value."
  @spec divisible?(non_neg_integer, non_neg_integer) :: boolean
  defguardp divisible?(year, value) when rem(year, value) == 0

  @doc "Returns whether passed 'year' is considered a century year."
  @spec century?(non_neg_integer) :: boolean
  defguardp century?(year) when divisible?(year, 100)
  
  @doc """
  Returns whether 'year' is a leap year.

  A leap year occurs:

  on every year that is evenly divisible by 4
    except every year that is evenly divisible by 100
      unless the year is also evenly divisible by 400
  """
  @spec leap_year?(non_neg_integer) :: boolean
  def leap_year?(year) when century?(year), do: divisible?(year, 400)
  def leap_year?(year), do: divisible?(year, 4)

end
