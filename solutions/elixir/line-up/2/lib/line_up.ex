defmodule LineUp do
  
  defp suffix(number) do
    last2 = rem(number, 100)
    last = rem(number, 10)
    
    cond do
      last2 in 11..13 -> "th"
      last == 1 -> "st"
      last == 2 -> "nd"
      last == 3 -> "rd"
      true -> "th"
    end
  end

  defp ordinal(number), do: "#{number}#{suffix(number)}"

  @doc """
  Formats a full ticket sentence for the given name and number, including
  the person's name, the ordinal form of the number, and fixed descriptive text.
  """
  @spec format(name :: String.t(), number :: pos_integer()) :: String.t()
  def format(name, number) do
    "#{name}, you are the #{ordinal(number)} customer we serve today. Thank you!"
  end
end
