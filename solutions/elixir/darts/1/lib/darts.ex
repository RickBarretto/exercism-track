defmodule Darts do
  @innerRadius 1
  @middleRadius 5
  @outterRadius 10
  
  @type position :: {number, number}
  
  @doc """
  Calculate the score of a single dart hitting a target
  """
  @spec score(position) :: integer
  def score({x, y}) do
    distance = hypt({x, y})
    cond do
      distance <= @innerRadius -> 10
      distance <= @middleRadius -> 5
      distance <= @outterRadius -> 1
      true -> 0
    end
  end

  defp hypt({x, y}) do
    :math.sqrt(x ** 2 + y ** 2)
  end
  
end
