defmodule FreelancerRates do
  def daily_rate(hourly_rate) do
    8.0 * hourly_rate
  end

  def apply_discount(before_discount, discount) do
    before_discount * (1 - percent(discount))
  end

  def monthly_rate(hourly_rate, discount) do
    days = 22

    hourly_rate
      |> daily_rate()
      |> apply_discount(discount)
      |> then(fn x -> x * days end)
      |> ceil()
  end

  def days_in_budget(budget, hourly_rate, discount) do
    hourly_rate
      |> daily_rate()
      |> apply_discount(discount) 
      |> then(fn rate -> budget / rate end)
      |> Float.floor(1)
  end

  defp percent(value) do
    value / 100
  end
end
