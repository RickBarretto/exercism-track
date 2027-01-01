defmodule Username do
  @german_to_ascii %{
    ?ä => 'ae', 
    ?ö => 'oe', 
    ?ü => 'ue', 
    ?ß => 'ss'
  }

  def lower?(char), do: char in ?a..?z
  def underscore?(char), do: char == ?_
  def allowed?(char), do: lower?(char) or underscore?(char)

  def to_ascii(chars), do: 
    chars |> Enum.flat_map(&(Map.get(@german_to_ascii, &1, [&1])))

  def sanitize(username) do
    username
      |> to_ascii()
      |> Enum.filter(&allowed?/1)
  end
end
