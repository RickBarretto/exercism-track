defmodule HighSchoolSweetheart do
  @doc "Returns the normalized first letter of some name"
  def first_letter(name), do: 
    name |> String.trim
         |> String.first

  @doc "Returns the initial of a name, i.e.: james => J."
  def initial(name), do: 
    name |> first_letter()
         |> String.upcase()
         |> then(& &1 <> ".")

  @doc "Returns the initials of a name, i.e.: Mary Jane => M. J."
  def initials(full_name), do: 
    full_name |> String.split()
              |> Enum.map(&(initial(&1)))
              |> Enum.join(" ")

  @doc "Confess the love of a couple"
  def pair(full_name1, full_name2) do
    left = initials(full_name1)
    right = initials(full_name2)
    """
    ❤-------------------❤
    |  #{left}  +  #{right}  |
    ❤-------------------❤
    """
  end
end
