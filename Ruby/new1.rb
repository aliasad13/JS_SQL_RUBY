def palindrome(string)
  string_array = string.split('')
  reversed_array = []
  index = string_array.length.odd? ? string_array.length - 2 : string_array.length - 1
  while index >= 0
    reversed_array << string_array[index]
    index -= 1
  end
  reversed_array
end

puts palindrome('12').inspect


#an armstrong number is a number whose sum of digits cubed is the number itself

def armstrong_number_check(number) #procedural approach
  number_array = number.to_s.split('')
  sum = 0
  number_array.each do |value|
    sum += value.to_i ** 3
  end
  sum == number
end

def armstrong_number(number) #functional approach
  number_array = number.to_s.split('')
  cubes = number_array.map{|num| num.to_i**3}
  cubes.sum == number
end

puts armstrong_number_check(153)

def fibonacci(limit)
  prev_number = 0
  current_number = 1
  result_array = []
  while prev_number <= limit
    result_array << prev_number
    next_number = prev_number + current_number
    prev_number = current_number
    current_number = next_number
  end
  result_array
end

puts fibonacci(21).inspect

def nth_fibonacci(n)
  array = []
  array[0] = 0
  array[1] = 1
  index = 1
  while index <= n
    array[index] = array[index - 1] + array[index - 2]
    index += 1
  end
  array[n]
end
puts "nth fib: #{nth_fibonacci(7)}"

# =====================================================================
#
# FIBONACCI USING MEMO
def nth_fib(n)
  return 0 if n < 1
  return 1 if n == 2 || n == 3

  return nth_fib(n-1) + nth_fib(n-2)
end

def fibonacci(n)
  fib_array = []
  (1..n).each do |value|
    fib_array << nth_fib(value)
  end
  fib_array
end

# [0, 1, 1, 2, 3, 5, 8, 13, 21, 34, 55, 89, 144, 233, 377]
def fib_find_index_of(number)
  (0..Float::INFINITY).each do |index|
    #if we give 234,

    return index if nth_fib(index) == number # 233 == 234 => false, next => 377 == 234 false
    return false if nth_fib(index) > number  # 233 > 234 => false, 377 > 234 => true
  end
end

puts fib_find_index_of(233)


#  =============================================================
# index of x in fibonnacci
#
def fibonacci_index(number)
  array = []
  array[0] = 0
  array[1] = 1
  i = 2
  while(array[i - 1] <= number)
    array[i] = array[i - 1] + array[i - 2]
    i += 1
  end
  array.index(number)
end


puts fibonacci_index(55).inspect


def factorial(number)
  product = 1
  (1..number).each do |element|
    product *= element
  end
  product
end

puts factorial(4)

# def factorial(n)
#   product = 1
#
#   i = 1
#   while i <= n
#     product = product * i
#
#     i += 1
#   end
#
#   product
# end



#120 is the factorial of which number
#
def reverse_factorial(number)
  product = 1
  (2...number).each do |element|
    product *= element
    return element if product == number
  end
  "no factorial found"
end

puts reverse_factorial(24)

require 'prime'
puts "prime #{Prime.first 9}"

def prime(divisor)
  dividend_array = (2...divisor).to_a
  dividend_array.each do |dividend|
    return false if divisor % dividend == 0
  end
  true
end
puts prime(18)


#find all primes between upper and lower limit
def prime_finding(lower_limit, upper_limit)
  number_array = (lower_limit..upper_limit).to_a
  result_array = []
  number_array.each do |divisor|
    dividend_array = (2...divisor).to_a  #in prime, the dividend is always important, it should never involve that number and 1
    prime = true
    dividend_array.each do |dividend|
      if dividend % dividend == 0
        prime = false; break
      end
    end
    result_array << divisor if prime
  end
  "hello #{result_array} "
end

#next prim

puts prime_finding(2, 15).inspect

def minimum_no_of_coins(amount) #greedy
  currencies = [2000, 500, 200, 100, 50, 20, 10, 5, 2, 1]
  currencies = currencies.reject{|currency | currency > amount}
  denomination_hash = Hash.new(0)
  currencies.each do |currency|
    while amount >= currency
      amount -= currency
      denomination_hash[currency] += 1
    end
  end
  denomination_hash
end

puts minimum_no_of_coins(194)


def pattern
  i = 5
  while(i >= 0)
    j = 1
    while(j <= i)

      if j == i
        k = j
        while(k <= 5)
          print (k + 96).chr
          k+=1
        end
      else
        print " "
      end
      j += 1
    end
    puts
    i -= 1
  end
end
pattern

# def sum(array, number)
#   result_array = []
#   array.each do |primary_element|
#     array.each do |secondary_element|
#       if primary_element + secondary_element == number
#         result_array << [primary_element, secondary_element]
#       end
#     end
#   end
#   result_array
# end

# create a 2d array of all elements and combinations that gives sum = number

#brute force
# why is it brute force
# becs the code generates all possible combinations of elements for each subset size from 2 up to the length of the array.
# For each subset size, it generates all possible combinations, which becomes computationally expensive, especially for large arrays.
# O(2^n )

def subset_sum(array, number) #brute force
  result_array = []
  (2..array.length).each do |combo_size|
    array.combination(combo_size).each do |combo|
      result_array << combo if combo.sum == number
    end
  end
  result_array
end


puts "sum________ #{subset_sum([5, 6, 7, 13, 12, 8, 19, 20, 9], 20).inspect}"


#given an array of  -ve and +ve numbers, divide them so that its in order -ve, 0, +ve without changing the order
# use select{|a| a < 0}.



#bubble sort: sort and array without using .sort.
# in bubble sort we take each element and compare it with the near by element. we repeat this process until its completely sorted

#here first loop will reorder near by elements, the subsequent loops will repeat the process until no element is swapped


# # patterns
#

i = 5
while i >= 1
  j = 5
  while j >= i
    print j
    j -= 1
  end
  puts
  i -= 1
end

i = 2
while i <= 5
  j = 5
  while j >= i
    print j
    j -= 1
  end
  puts
  i += 1
end




#     1
#    21
#   321
#  4321
# 54321
#  4321
#   321
#    21
#     1

i = 1
while i <= 5
  j = 5
  while j >= i
    if j == i
      k = j
      while k >= 1
        print k
        k -= 1
      end
    else
      print  " "
    end
    j -= 1
  end
  puts
  i += 1
end

i = 4
while i >= 1
  j = 5
  while j >= i
    if j == i
      k = j
      while k >= 1
        print k
        k -= 1
      end
    else
      print " "
    end
    j -= 1
  end
  puts
  i -= 1
end

puts


#You have been given an integer array/list 'ARR' of size 'N'.
# Your task is to return the total number of those subsequences of the array in which all the elements are equal.
#
# Input: arr = [1, 2, 2, 2, 3, 3]
# 1 appears 1 time.
# 2 appears 3 times.
# 3 appears 2 times.
#
# If an element appears
# 𝑓
# f times in the array, the number of non-empty subsequences that can be formed with only that element is
# 2^f - 1 (f is the number of times an element repeats)
#
# for 1: 2^1 - 1 = 1  [1]
# for 2: 2^3 - 1 = 7  [2], [2], [2, 2]
# for 3: 2^2 - 1 = 3  [3], [3], [3], [3, 3], [3, 3], [3, 3], [3, 3, 3]

def sequence_counter(array)
  counter_hash = Hash.new(0)
  array.each do |value|
    counter_hash[value] += 1
  end
  sum = 0
  counter_hash.each_value do |value|
    sum += 2**value - 1
  end
  sum
end

array = [1, 2, 2, 2, 3, 3]
puts "sequence_counter: #{sequence_counter(array).inspect}"

# given an array A of N integers, returns the smallest positive integer (greater than 0) that does not occur in A.
#
#   For example, given A = [1, 3, 6, 4, 1, 2], the function should return 5.
#
#   Given A = [1, 2, 3], the function should return 4.
#
#   Given A = [−1, −3], the function should return 1.

def solution_b(array)
  positive_array = array.select{|element| element > 0}
  smallest_missing = 1
  while positive_array.include?(smallest_missing)  #in this approach, we first take 1 and check if its missing, if its found we move to 2, if its found we move to 3,... if not found, we output that number
    smallest_missing += 1
  end
  smallest_missing
end

puts solution_b([1, 3, 6, 4, 1, 2]).inspect




