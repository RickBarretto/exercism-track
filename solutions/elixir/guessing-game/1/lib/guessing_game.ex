defmodule GuessingGame do
  def compare(secret, :no_guess), do: "Make a guess" 
  def compare(secret, guess) when guess == secret, do: "Correct"
  def compare(secret, guess) when abs(guess - secret) == 1, do: "So close"
  def compare(secret, guess) when guess > secret, do: "Too high"
  def compare(secret, guess) when guess < secret, do: "Too low"
  def compare(secret), do: "Make a guess" 
end
