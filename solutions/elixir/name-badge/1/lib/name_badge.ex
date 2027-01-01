defmodule NameBadge do
  def print(id, name, department) do
    badge = if department == nil, do: "owner", else: department
    
    if id == nil, 
    do: "#{name} - #{String.upcase(badge)}",
    else: "[#{id}] - #{name} - #{String.upcase(badge)}"
  end
end
