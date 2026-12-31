defmodule LanguageList do
  def new(), do: []

  def add(list, language), do: [language | list]

  def remove([]), do: []
  def remove([_ | tail]), do: tail

  def first([]), do: []
  def first([head | _]), do: head

  def count([]), do: 0
  def count([_ | tail]), do: 1 + count(tail)

  def functional_list?([]), do: false
  def functional_list?([head | tail]), do: 
    (head == "Elixir") or functional_list?(tail)
  
end
