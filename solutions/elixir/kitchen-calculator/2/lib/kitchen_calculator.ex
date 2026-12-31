defmodule KitchenCalculator do

  @doc "Convertion factor in mL"
  defp factor(:milliliter), do: 1
  defp factor(:teaspoon), do: 5
  defp factor(:tablespoon), do: 15
  defp factor(:fluid_ounce), do: 30
  defp factor(:cup), do: 240

  @doc "Returns the volume's scalar"
  def get_volume({_, scalar}), do: scalar

  @doc "Converts volume to its mL equivalent"
  def to_milliliter({unit, scalar}), do: 
    {:milliliter, scalar * factor(unit)}

  @doc "Converts from mL to its equivalent"
  def from_milliliter({:milliliter, scalar}, to), do: 
    {to, scalar / factor(to)}

  @doc "Convert from any volume to its equivalent, using mL as reference"  
  def convert(volume, unit), do: 
    volume |> to_milliliter() |> from_milliliter(unit)

end
