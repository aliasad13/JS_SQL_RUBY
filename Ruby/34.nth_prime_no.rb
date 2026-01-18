def is_prime?(number)
  return false if number <= 1
  return true if number == 2
  return false if number.even?

  (2...number).each do |dividend|
    return false if number % dividend == 0
  end
  true
end

def nth_prime(n)
  index = 1
  number = 1
  while index <= n
    number += 1
    index += 1 if is_prime?(number)
  end
  number
end

puts nth_prime(1)

