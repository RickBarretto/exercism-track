defmodule LogLevel do
  def to_label(level, legacy?) do    
    cond do
      legacy? and deprecated?(level) -> :unknown
      level == 0 -> :trace
      level == 1 -> :debug
      level == 2 -> :info
      level == 3 -> :warning
      level == 4 -> :error
      level == 5 -> :fatal
      true -> :unknown
    end
  end

  def alert_recipient(level, legacy?) do
    label = to_label(level, legacy?)
    
    cond do
      error?(label) -> :ops
      unkown?(label) and legacy? -> :dev1
      unkown?(label) -> :dev2
      true -> false
    end
  end

  defp deprecated?(level), do: level in [0, 5]
  defp unkown?(label), do: label == :unknown
  defp error?(label), do: label in [:error, :fatal]
  
end
