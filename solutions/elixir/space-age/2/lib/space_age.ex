defmodule SpaceAge do
  @type planet :: :mercury | :venus | :earth | :mars | :jupiter | :saturn | :uranus | :neptune

  defp factor(:mercury), do: {:ok, 0.2408467}
  defp factor(:venus),   do: {:ok, 0.61519726}
  defp factor(:earth),   do: {:ok, 1.0}
  defp factor(:mars),    do: {:ok, 1.8808158}
  defp factor(:jupiter), do: {:ok, 11.862615}
  defp factor(:saturn),  do: {:ok, 29.447498}
  defp factor(:uranus),  do: {:ok, 84.016846}
  defp factor(:neptune), do: {:ok, 164.79132}
  defp factor(_),        do: {:error, "not a planet"}

  defp in_years(seconds), do: seconds / 31_557_600.0

  @doc """
  Return the number of years a person that has lived for 'seconds' seconds is
  aged on 'planet', or an error if 'planet' is not a planet.
  """
  @spec age_on(planet, pos_integer) :: {:ok, float} | {:error, String.t()}
  def age_on(planet, seconds) do
    case factor(planet) do
      {:ok, factor} -> {:ok, in_years(seconds) / factor}
      err -> err 
    end
  end
end
