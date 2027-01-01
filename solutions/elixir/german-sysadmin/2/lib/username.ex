defmodule Username do

  def lower?(char), do: char in ?a..?z
  def underscore?(char), do: char == ?_
  def allowed?(char), do: lower?(char) or underscore?(char)

  def to_ascii(chars), do: 
    chars 
    |> Enum.flat_map(&(case &1 do
        ?ä -> 'ae'
        ?ö -> 'oe' 
        ?ü -> 'ue' 
        ?ß -> 'ss'
        _  -> [&1] 
      end))

  def sanitize(username) do
    username
      |> to_ascii()
      |> Enum.filter(&allowed?/1)
  end
end
