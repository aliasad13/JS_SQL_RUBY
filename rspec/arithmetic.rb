class Arithmetic
  def add(a, b)
    a + b
  end

  def sub(a, b)
    a - b
  end

  def multiply(a, b)
    a * b
  end

  def divide(a, b)
    raise ArgumentError if b == 0
    a/b
  end

end