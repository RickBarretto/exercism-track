defmodule HighScore do

  @initial_score 0
  
  defguardp empty?(map) when map_size(map) == 0
  
  def new(), do: %{}

  def add_player(scores, name, score \\ @initial_score), do: 
    scores |> Map.put_new(name, score)

  def remove_player(scores, name), do:
    scores |> Map.delete(name)

  def reset_score(scores, name), do:
    scores |> Map.put(name, @initial_score)

  def update_score(scores, name, score) when empty?(scores), 
    do: new() |> add_player(name, score)
  def update_score(scores, name, score) do
    {_, map} = Map.get_and_update(scores, name, &({ &1, &1 + score }) )
    map
  end

  def get_players(scores), do:
    scores |> Map.keys()
end
