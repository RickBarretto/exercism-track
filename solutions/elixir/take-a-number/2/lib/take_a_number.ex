defmodule TakeANumber do
  @initial_state 0
  
  def start do
    spawn(&handle/0)
  end

  defp handle(state \\ @initial_state) do 
    receive do
      {:report_state, from} -> 
        send(from, state)
        handle(state)

      {:take_a_number, from} ->
        state = state + 1
        send(from, state)
        handle(state)
    
      :stop -> :ok

      _ -> handle(state)
    end
  end
end
