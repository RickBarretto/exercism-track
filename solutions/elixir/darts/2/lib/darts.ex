defmodule Darts do
  @inner_radius 1
  @middle_radius 5
  @outter_radius 10
  
  @type position :: {number, number}
  
  @doc """
  Calculate the score of a single dart hitting a target
  """
  @spec score(position) :: integer
  def score({x, y}) do
    distance = hypt({x, y})
    cond do
      distance <= @inner_radius -> 10
      distance <= @middle_radius -> 5
      distance <= @outter_radius -> 1
      true -> 0
    end
  end

  defp hypt({x, y}) do
    :math.sqrt(x ** 2 + y ** 2)
  end
  
end
