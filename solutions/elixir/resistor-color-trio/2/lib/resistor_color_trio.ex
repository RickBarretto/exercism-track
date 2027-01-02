defmodule ResistorColorTrio do

  @band_value %{
    black: 0,
    brown: 1,
    red: 2,
    orange: 3,
    yellow: 4,
    green: 5,
    blue: 6,
    violet: 7,
    grey: 8,
    white: 9
  }


  @thousand 10**3
  @million 10**6
  @billion 10**9
  
  defp of(color), do: Map.get(@band_value, color)

  defp normalize(value) when value < @thousand, do: {value, :ohms}
  defp normalize(value) when value < @million, do: {value / @thousand, :kiloohms}
  defp normalize(value) when value < @billion, do: {value / @million, :megaohms}
  defp normalize(value), do: {value / @billion, :gigaohms}

  @doc """
  Calculate the resistance value in ohms from resistor colors
  """
  @spec label(colors :: [atom]) :: {number, :ohms | :kiloohms | :megaohms | :gigaohms}
  def label(colors) do
    [tens, ones, magnitude | _] = colors |> Enum.map(&of/1)
    value = ((tens * 10) + ones) * (10**magnitude)
    normalize(value)
  end
end
