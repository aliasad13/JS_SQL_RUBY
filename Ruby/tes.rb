# string = "independence"
# VOWELS = %W(a e i o u)
#
# def vowel_count(string)
#
#   string_array = string.split('')
#   count = 0
#   string_array.each do |str|
#     count += 1 if VOWELS.include?(str)
#   end
#   count
# end
#
# puts vowel_count(string)

def palindrome(string)
  string_array = string.split('')
  reversed_array = []

  index = string_array.length.odd? ? string_array.length - 2 : string_array.length - 1
  while index >= 0
    reversed_array.push(string_array[index])
    index -= 1
  end

  reversed_word = reversed_array.join('')
  string + reversed_word
end

puts "palindrome => #{palindrome('123')}"


def armstrong(number)
  number_array = number.to_s.split('')
  sum = 0
  number_array.each do |number|
    sum += number.to_i ** 3
  end
  sum
end

puts "sum => #{armstrong(153)}"


def fibonacci(n)
  prev_number = 0
  current_number = 0
  next_number = 1
  fib_array = []

  while prev_number < n
    prev_number = current_number
    current_number = next_number
    next_number = prev_number + current_number
    fib_array << prev_number
  end

  fib_array
end

puts fibonacci(7).inspect

def nth_fib1(n)
  return 0 if n < 1
  return 1 if n == 2 || n == 3

  return nth_fib1(n-1) + nth_fib1(n-2)
end

def fibonacci1(n)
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


def factorial(number)
  product = 1
  (1..number).each do |number|
    product = number * product
  end
  product
end

puts "factorial => #{factorial(4)}"

def reverse_factorial(number)
  product = 1
  (1..number).each do |value|
    product = product * value
    return value if product == number
    return false if product > number
  end
end

puts "reverse_factorial => #{reverse_factorial(720)}"

# MonkeyPatch using refinement and class eval to do numeric problems
#
# module NumericRefinement
#   refine Numeric do
#
#     def is_it_prime?
#       return true if self == 2
#       return false if self.is_a?(Float) || self.even? || self <= 1
#
#       (2...self).each do |divisor|
#         return false if self % divisor == 0
#       end
#
#       true
#     end
#   end
# end
# using NumericRefinement
#
# p 2.is_it_prime?     # => true
# p 2.0.is_it_prime?   # => true
# p 3.is_it_prime?     # => true
# p 9.is_it_prime?     # => false
# p 5.5.is_it_prime?   # => false
# p -7.is_it_prime?


Numeric.class_eval do

  def is_it_prime?
    return true if self == 2
    return false if self.is_a?(Float) || self.even? || self <= 1

    (2...self).each do |divisor|
      return false if self % divisor == 0
    end

    true
  end

end
p 2.is_it_prime?     # => true
p 2.0.is_it_prime?   # => true
p 3.is_it_prime?     # => true
p 9.is_it_prime?     # => false
p 5.5.is_it_prime?   # => false
p -7.is_it_prime?

require 'set'

def primes_between(lower, upper)
  prime_set = Set.new
  prime_array = []
  (lower..upper).each do |number|
    prime_set << number if number.is_it_prime?
    prime_array << number if number.is_it_prime?
  end
  [prime_set.count, prime_array.count]
end

p primes_between(10, 100)

# def prime?(number)
#   return nil if number == 1
#   return true if number == 2
#   (2...number).each do |dividend|
#     return false if number % dividend == 0
#   end
#   true
# end

# puts "prime? => #{prime?(3)}"

# def find_primes_between(lower, upper)
#   prime_array = []
#   (lower..upper).each do |number|
#     prime_array << number if prime? number
#   end
#   prime_array
# end
# puts "find_primes_between? => #{find_primes_between(3, 15)}"

Integer.class_eval do
  def next_prime
    ((self+1)..Float::INFINITY).each do |number|
      return number if number.is_it_prime?
    end
  end
end

p 9.next_prime

# def next_prime(number)
#   number += 1
#   (number...Float::INFINITY).each do |value|
#     return value if prime?(value)
#   end
# end

puts "next_prime => #{next_prime(24)}"

# def nth_prime(n)
#   prime_array = []
#   (2..Float::INFINITY).each do |number|
#     prime_array << number if prime? number
#     return prime_array.last if prime_array.size == n
#   end
# end
# puts "nth_prime => #{nth_prime(1232)}"
def nth_prime(n)
  prime_count = 0
  (2..Float::INFINITY).each do |number|
    prime_count += 1 if number.is_it_prime?
    return number if prime_count == n
  end
end

#leap year

Integer.class_eval do

  def leap_year?
    (self % 4 == 0 && self % 100 != 0) || self % 400 == 0
  end

  def next_leap
    return self if self.leap_year?


    (self..Float::INFINITY).each do |year|
      return year if year.leap_year?
    end
  end
end

p 2008.next_leap

# given an array [1, 3, 6, 4, 1, 2], find the lowest positive missing number
def lowest_positive(array)
  lowest_missing = 1 # 1 is the lowest positive number
  positive_array = array.select{|value| value.positive? }
  while positive_array.include?(lowest_missing)
    lowest_missing += 1
  end
  lowest_missing
end

def lowest_possible_positive(array)
  (1..Float::INFINITY).each do |element|
    return element unless array.include?(element)
  end
end

puts lowest_possible_positive([1, 5, 6, 4, 2])

puts "lowest_positive => #{lowest_positive([1, 3, 6, 4, 1, 2])}"

module ArrayRefinement
  refine Array do
    def lowest_possible_element
      first_element = self.sort[0]
      (first_element..Float::INFINITY).each do |number|
        return number unless self.include?(number)
      end
    end
  end
end
using ArrayRefinement

p [22, 23, 25, 26, 33, 56].lowest_possible_element


require 'benchmark'
time =
  Benchmark.measure do
    lowest_positive([1, 3, 6, 4, 1, 2]).inspect
  end

puts "time for lowest positive => #{time}"

# "Given an array of integers,
# how many non-empty subsets can you form where
# .all elements in the subset are equal?"

# [5, 5, 3]
# You can pick just the first 5 => [5]
# You can pick just the second 5 => [5]
# You can pick both 5s => [5, 5]
# You can pick just the 3 => [3]
# Total combinations: 3 + 1 = 4 valid groups.

def counter(array)
  hash = Hash.new(0)
  array.each do |value|
    hash[value] += 1
  end
  sum = 0
  hash.each_value do |v|
    sum += 2 ** v - 1
  end
  sum
end

puts "counter => #{counter([1, 2, 2, 2, 3, 3])}"


# ALGORITHMS

# fibonacci
def nth_fib(n)
  # n is the index
  return 0 if n.zero?
  return 1 if n <= 2

  nth_fib(n - 1) + nth_fib(n - 2)
end

def nth_fib_memo(n, memo = {})
  return memo[n] if memo.key?(n)
  return 0 if n.zero?
  return 1 if n <= 2

  memo[n] = nth_fib_memo(n - 1, memo) + nth_fib_memo(n - 2, memo)
end

def grid_traveller(x, y)
  return 0 if x.zero? || y.zero?
  return 1 if x == 1 and y == 1

  grid_traveller(x - 1, y) + grid_traveller(x, y -1) # no of ways we can travel from x, y
end


def grid_traveller_memo(x, y, memo = {})
  key =  x.to_s + '-' + y.to_s #x-y
  return 0 if x.zero? || y.zero?
  return 1 if x == 1 && y == 1
  return memo[key] if memo.key?(key)

  memo[key] = grid_traveller_memo(x - 1, y, memo) + grid_traveller_memo(x, y -1, memo)
end

puts "grid_traveller(3,3) => #{grid_traveller(3,3)}"

def can_sum?(target_sum, array)
  return true if target_sum.zero?
  return false if target_sum.negative?

  array.each do |number|
    balance = target_sum - number
    result = can_sum?(balance, array)
    if result
      return true
    end
  end

  false
end

def can_sum_memo?(target_sum, array, memo = {})
  return true if target_sum.zero?
  return false if target_sum.negative?
  return memo[target_sum] if memo.key?(target_sum)

  array.each do |number|
    balance = target_sum - number
    result = can_sum_memo?(balance, array, memo)
    if result
      memo[balance] = true
      return true
    end
  end
  memo[target_sum] =  false
  false
end

def how_sum(target_sum, array)
  return [] if target_sum.zero?
  return nil if target_sum.negative?

  array.each do |number|
    balance = target_sum - number
    result = how_sum(balance, array)
    unless result.nil?
      combination = result + [number]
      return combination
    end
  end

  nil
end

def how_sum_memo(target_sum, array, memo = {})
  return [] if target_sum.zero?
  return nil if target_sum.negative?
  return memo[target_sum] if memo.key?(target_sum)

  array.each do |number|
    balance = target_sum - number
    result = how_sum_memo(balance, array, memo)
    unless result.nil?
      combination = result + [number]
      memo[balance] = combination
    end
  end

  memo[target_sum] = nil
  nil
end

def best_sum(target_sum, array, memo = {})
  return memo[target_sum] if memo.key?(target_sum)
  return [] if target_sum.zero?
  return nil if target_sum.negative?

  shortest_combination = nil
  array.each do |number|
    balance = target_sum - number
    result = best_sum(balance, array)
    unless result.nil?
      combination = result + [number]
      if shortest_combination.nil? || combination.length < shortest_combination
        shortest_combination = combination
      end
    end
  end

  return memo[target_sum] = shortest_combination
  shortest_combination
end


def knapsack_0_1(weights, values, capacity, index)
  return 0 if capacity < 0 || index < 0

  if weights[index] > capacity
    return knapsack_0_1(weights, values, capacity, index - 1)
  end

  skip = knapsack_0_1(weights, values, capacity, index - 1)
  take = values[index] + knapsack_0_1(weights, values, capacity - weights[index], index - 1)

  [skip, take].max
end


def knapsack_0_1_memo(weights, values, capacity, index, memo = {})
  return 0 if capacity < 0 || index < 0
  key = [index, capacity]

  if weights[index] > capacity
    memo[key] = knapsack_0_1_memo(weights, values, capacity, index - 1, memo)
    return memo[key]
  end

  skip = knapsack_0_1_memo(weights, values, capacity, index - 1, memo)
  take = values[index] + knapsack_0_1_memo(weights, values, capacity - weights[index], index - 1, memo)

  memo[key] = [skip, take].max
end

def can_construct(target_word, word_bank)
  return true if target_word.empty?

  word_bank.each do |word|
    if target_word.start_with?(word)
      balance = target_word[word.size..-1]
      result = can_sum?(balance, word_bank)
      if result
        return true
      end
    end
  end

  false
end


def can_construct_memo(target_word, word_bank, memo = {})
  return true if target_word.empty?
  return memo[target_word] if memo.key? target_word

  word_bank.each do |word|
    if target_word.start_with?(word)
      balance = target_word[word.size..-1]
      result = can_construct_memo(balance, word_bank, memo)
      if result
        memo[balance] = true
        return true
      end
    end
  end

  memo[target_word] = false
  false
end

def count_construct(target_word, word_bank)
  return 1 if target_word.empty?

  combination_count = 0
  word_bank.each do |word|
    if target_word.start_with?(word)
      balance = target_word[word.size..-1]
      result = count_construct(balance, word_bank)
      combination_count += result
    end
  end

  combination_count
end

def count_construct_memo(target_word, word_bank, memo = {})
  return 1 if target_word.empty?
  return memo[target_word] if memo.key? target_word

  combination_count = 0
  word_bank.each do |word|
    if target_word.start_with?(word)
      balance = target_word[word.size..-1]
      result = count_construct_memo(balance, word_bank, memo)
      combination_count += result
    end
  end

  memo[target_word] = combination_count
  combination_count
end

def all_construct(target_word, word_bank)
  return [[]] if target_word.empty?

  combinations = []
  word_bank.each do |word|
    if target_word.start_with?(word)
      balance = target_word[word.size..-1]
      result = all_construct(balance, word_bank)
      result.each do |inner_array|
        combinations << [word] + inner_array
      end
    end
  end

  combinations
end


#greedy

# Each child can get at most one cookie
# A child is satisfied only if the cookie size is greater than or equal to their greed factor
# move onto next one only ig the current child is satified by a cookie
def assign_cookies(cookies_array, greed_array)
  cookies_array.sort!
  greed_array.sort!

  cookies_index = 0
  greed_index = 0
  satisfied_kids = []

  while cookies_index < cookies_array.length && greed_index < greed_array.length
    if cookies_array[cookies_index] >= greed_array[greed_index]
      greed_index += 1
      satisfied_kids << greed_array[greed_index]
    end
    cookies_index += 1
  end
  satisfied_kids
end

cookies = [1,1,2,2,3,4]
greed = [1,3,3,4,5]
puts "assign_cookies => #{assign_cookies(greed, cookies)}"

#lemonade change

##Input: [5,5,5,10,20] => true
# # Input: [5,5,10,10,20] => false

def lemonade_change(bills)
  five_bill_count = 0
  ten_bill_count = 0

  bills.each do |bill|
    if bill == 5
      five_bill_count += 1
    elsif bill == 10
      return false if five_bill_count.zero?
      five_bill_count -= 1
      ten_bill_count += 1
    else
      if five_bill_count >= 1 and ten_bill_count >= 1
        five_bill_count -= 1
        ten_bill_count -= 1
      elsif five_bill_count >= 3
        five_bill_count -= 3
      else
        return false
      end
    end
  end

  true
end

#burst_times = [4, 3, 7, 1, 2]

=begin
p1 took 4s
p2 => 3
p3 => 7
p4 => 1
p5 => 2

p4 started at 0 and took 1s to complete => ended at 1s
p5 started at 1s and took 2s to complete => ended at 3s
p2 started at 3s and took 3s to complete => ended at 6s
p1 started at 6s and took 4s to complete => ended at 10s
p3 started at 10s and went on for 7s

0---1---3---6---10---17
p4  p5  p2  p1  p5

=end


def shortest_job_first(burst_times)
  burst_times.sort! # 1 2 3 4 7
  index = 0
  total_time = 0
  wait_time = 0

  while index < burst_times.length - 1
    total_time += burst_times[index]
    wait_time += total_time
    index += 1
  end

  wait_time
end

def can_jump(array)
  furthest_jump = 0
  array.each_with_index do |jump, index|
    return false if index > furthest_jump
    furthest_jump = [furthest_jump, index + jump].max
    return true if furthest_jump > array.length - 1
  end

  true
end


# Divide and conquer

def quick_sort(array, low = 0, high = array.length - 1)

  if low < high
    pivot_index = pivot_index(array, low, high)
    quick_sort(array, low, pivot_index - 1)
    quick_sort(array, pivot_index + 1, high)
  end
  array
end

def pivot_index(array, low, high)
  i = low - 1
  pivot = array[high]

  (low...high).each do |j|
    if array[j] < pivot
      array[i], array[j] = array[j], array[i]
      i += 1
    end
  end
  array[i + 1], array[high] = array[high], array[i + 1]
  i + 1
end


#MERGE SORT

def merge_sort(array)
  return array if array.length <= 1

  mid = array.length/2

  left = merge_sort(array[0...mid])
  right = merge_sort(array[mid..-1])

  merge(left, right)
end

def merge(array, left, right)
  i = 0
  j = 0
  result = []

  while i < left.length and j < right.length
    if left[i] <= right[j]
      result << left[i]
      i += 1
    else
      result << right[j]
      j += 1
    end
  end

  result.concat(left[i..-1] || [])
  result.concat(right[j..-1] || [])
  result
end


def binary_search(array, low = 0, high = array.length - 1, target)
  return -1 if low > high

  mid =  array.length/2

  if target == mid
    return mid
  elsif target < mid
    binary_search(array, low, mid - 1, target)
  else
    binary_search(array, mid + 1, high, target)
  end
end

# fractional knapsack
# queue and stack

class Stack
  #LIFO => like array
  def initialize
    @stack = []
  end

  def push(element)
    @stack.push(element)
  end

  def pop
    return nil if @stack.empty?
    @stack.pop
  end

  def peek
    return nil if @stack.empty?
    @stack.last
  end

  def is_empty?
    @stack.empty?
  end
end

class Queue
  #FIFO

  def initialize
    @queue = []
  end

  def enqueue(element)
    @queue.push(element)
  end

  def dequeue
    return nil if @queue.empty?
    @queue.shift
  end

  def peek
    return nil if @queue.empty?
    @queue.first
  end

  def is_empty?
    @queue.empty?
  end


end


#METAPROGRAMMING

class Meta
  def initialize(name, age)
    @name = name
    @age = age
  end

  define_method(:greet) do |name|
    "hello #{}"
  end

  [:name, :age].each do |attribute|
    define_method(attribute) do
      instance_variable_get("@#{attribute}")
    end

    define_method("#{attribute}=") do |value|
      instance_variable_set("@#{attribute}", value)
    end
  end


  def method_missing(name, args = '')
    "Sorry the method #{name} was not found #{args}"
  end

  def respond_to_missing?(name, include_private = false)
    true
  end

  # without include private = true, respond_to gives false if we call private methods. to get true we need include private as true
  # puts obj.respond_to?(:secret, true)

  private def private_method1
    "private #{@name}"
  end

end

obj1 = Meta.new('name', '22')
puts obj1.respond_to?(:some)
puts obj1.some

# dynamic songleton method

obj1.define_singleton_method(:dynamic_sin_method) do |para|
  "#{para}"
end


#CLASS EVAL

Meta.class_eval do
  def self.class_method

  end

  def override_existing_method

  end
end

obj1.instance_eval do

end


module StringRefinement
  refine String do
    def reverse
      "yoo"
    end
  end
end

puts 'abcd'.reverse

using StringRefinement
puts 'abcd'.reverse