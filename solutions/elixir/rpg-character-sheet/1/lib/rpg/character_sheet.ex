defmodule RPG.CharacterSheet do 
  
  defp ask(what), do:
    IO.gets("What is #{what}?\n") |> String.trim()
  
  def welcome() do
    IO.puts "Welcome! Let's fill out your character sheet together."
    :ok
  end

  def ask_name(), do: ask("your character's name")
  def ask_class(), do: ask("your character's class")
  def ask_level(), do: ask("your character's level") |> String.to_integer()

  def run() do 
    IO.puts("Welcome! Let's fill out your character sheet together.")
    result = %{
      name: ask_name(),
      class: ask_class(),
      level: ask_level()
    }

    IO.puts("Your character: #{inspect(result)}")
    result
  end
end
