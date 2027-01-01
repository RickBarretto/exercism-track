defmodule BinarySearch do

  defp middle(xs), do: div(length(xs), 2)
  
  @doc """
    Searches for a key in the tuple using the binary search algorithm.
    It returns :not_found if the key is not in the tuple.
    Otherwise returns {:ok, index}.

    ## Examples

      iex> BinarySearch.search({}, 2)
      :not_found

      iex> BinarySearch.search({1, 3, 5}, 2)
      :not_found

      iex> BinarySearch.search({1, 3, 5}, 5)
      {:ok, 2}

  """

  @spec search(list, integer) :: {:ok, integer} | :not_found
  def search([], _), do: :not_found
  def search([x], target), do: (if x == target, do: {:ok, 0}, else: :not_found)
  def search(xs, target) when is_list(xs) do
    index = middle(xs)
    {left, [pivot | right]} = Enum.split(xs, index)

    cond do
      pivot == target -> {:ok, index}
      target < pivot -> search(left, target)
      target > pivot -> case search(right, target) do
        {:ok, i} -> {:ok, index + 1 + i}
        _ -> :not_found
      end
    end
  end

  @spec search(tuple, integer) :: {:ok, integer} | :not_found
  def search({}, _), do: :not_found
  def search(xs, target) do
    xs |> Tuple.to_list()
       |> search(target)
  end

end
