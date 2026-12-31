defmodule RationalNumbers do
  @type rational :: {integer, integer}

  @doc """
  Add two rational numbers
  """
  @spec add(rational, rational) :: rational
  def add({a1, b1}, {a2, b2}), do:
    { a1 * b2 + a2 * b1, b1 * b2 } |> IO.inspect(label: "add") |> reduce

  @doc """
  Subtract two rational numbers
  """
  @spec subtract(rational, rational) :: rational
  def subtract({a1, b1}, {a2, b2}), do:
    { a1 * b2 - a2 * b1, b1 * b2 } |> reduce

  @doc """
  Multiply two rational numbers
  """
  @spec multiply(rational, rational) :: rational
  def multiply({a1, b1}, {a2, b2}), do:
    {a1 * a2, b1 * b2} |> reduce

  @doc """
  Divide two rational numbers
  """
  @spec divide_by(rational, rational) :: rational
  def divide_by({a1, b1}, {a2, b2}) when a2 != 0, do:
    {a1 * b2, b1 * a2} |> reduce

  @doc """
  Absolute value of a rational number
  """
  @spec abs(rational) :: rational
  def abs({num, den}), do:
    {Kernel.abs(num), Kernel.abs(den)} |> reduce

  @doc """
  Exponentiation of a rational number by an integer
  """
  @spec pow_rational(rational, integer) :: rational
  def pow_rational({num, den}, n) when n < 0, do:
    pow_rational({den, num}, -n)
  def pow_rational({num, den}, n), do:
    {num**n, den**n} |> reduce

  @doc """
  Exponentiation of a real number by a rational number
  """
  @spec pow_real(integer, rational) :: float
  def pow_real(x, {num, den}), do:
    x ** (num / den)

  @spec sign(integer) :: integer
  defp sign(0), do: 0
  defp sign(x) when is_integer(x), do: div(x, Kernel.abs(x))
  
  @spec sign(rational) :: integer
  defp sign({0, _}), do: 0
  defp sign({num, den}), do: sign(num) * sign(den)

  @doc """
  Reduce a rational number to its lowest terms
  """
  @spec reduce(rational) :: rational
  def reduce({num, den}) do
    signal = sign({num, den})
    gcd = Integer.gcd(num, den)
    
    {div(Kernel.abs(num), gcd) * signal, div(Kernel.abs(den), gcd)}
  end
end
