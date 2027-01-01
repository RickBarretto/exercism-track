defmodule WineCellar do
  def explain_colors do
    [
      white: "Fermented without skin contact.",
      red: "Fermented with skin contact using dark-colored grapes.",
      rose: "Fermented with some skin contact, but not enough to qualify as a red wine."
    ]
  end

  defp on(list, nil, _), do: list
  defp on(list, value, then: action), do: action.(list, value)

  def filter(cellar, color, opts \\ []) do
    year = Keyword.get(opts, :year, nil)
    county = Keyword.get(opts, :country, nil)
    
    cellar
    |> Enum.filter(fn {key, _} -> key == color end)
    |> Enum.map(fn {_, content} -> content end)
    |> on(year, then: &filter_by_year/2)
    |> on(county, then: &filter_by_country/2)
  end

  # The functions below should not be modified.

  defp filter_by_year(wines, year)
  defp filter_by_year([], _year), do: []

  defp filter_by_year([{_, year, _} = wine | tail], year) do
    [wine | filter_by_year(tail, year)]
  end

  defp filter_by_year([{_, _, _} | tail], year) do
    filter_by_year(tail, year)
  end

  defp filter_by_country(wines, country)
  defp filter_by_country([], _country), do: []

  defp filter_by_country([{_, _, country} = wine | tail], country) do
    [wine | filter_by_country(tail, country)]
  end

  defp filter_by_country([{_, _, _} | tail], country) do
    filter_by_country(tail, country)
  end
end
