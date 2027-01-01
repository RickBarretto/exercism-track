defmodule NameBadge do
  defp present?(x), do: x != nil
  
  def print(id, name, department) do
    [if(id != nil, do: "[#{id}]"), name, String.upcase(department || "owner")]
      |> Enum.filter(&present?/1)
      |> Enum.join(" - ")
  end
end
