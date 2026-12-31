defmodule KitchenCalculator do
  def get_volume({_, value}), do: value

  def to_milliliter({:milliliter, value}), do: to_milliliter(value, 1)
  def to_milliliter({:cup, value}), do: to_milliliter(value, 240)
  def to_milliliter({:fluid_ounce, value}), do: to_milliliter(value, 30)
  def to_milliliter({:teaspoon, value}), do: to_milliliter(value, 5)
  def to_milliliter({:tablespoon, value}), do: to_milliliter(value, 15)
  def to_milliliter(amount, factor), do: {:milliliter, amount * factor}

  def from_milliliter(volume, :milliliter), do: from_milliliter(volume, 1, :milliliter)
  def from_milliliter(volume, :cup), do: from_milliliter(volume, 240, :cup)
  def from_milliliter(volume, :fluid_ounce), do: from_milliliter(volume, 30, :fluid_ounce)
  def from_milliliter(volume, :teaspoon), do: from_milliliter(volume, 5, :teaspoon)
  def from_milliliter(volume, :tablespoon), do: from_milliliter(volume, 15, :tablespoon)
  def from_milliliter({_, amount}, factor, to), do: {to, amount / factor}

  def convert(volume, unit), do: 
    volume |> to_milliliter() |> from_milliliter(unit)
end
