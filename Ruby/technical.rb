

# def palindrome(value)
#   string = value.to_s
#   string_array = string.split('')
#   reversed_string_array = []
#
#   i = string_array.length.odd? ? string_array.length - 2 : string_array.length - 1
#   while(i >= 0)
#     reversed_string_array.push(string_array[i])
#     i -= 1
#   end
#   (string_array + reversed_string_array).join('')
# end
#
# puts palindrome('123').inspect
#
# def armstrong_number(number)
#   number_array = number.to_s.split('')
#   sum = 0
#   number_array.each do |value|
#     sum += value.to_i ** 3
#   end
#   sum
# end
#
# puts armstrong_number(153)
#
# def fibonacci_memo(n, memo = {})
#   return n if n <= 1
#   return memo[n] if memo.key?(n)
#   memo[n] = fibonacci_memo(n - 1, memo) + fibonacci_memo(n - 2, memo)
# end
#
# puts "fibonacci_memo(7): #{fibonacci_memo(7)}"
#
# def fibonacci_tabulation(n)
#   array = [0]
#   array[1] = 1
#   index = 2
#   while index <= n
#     array[index] = array[index - 1] + array[index - 2]
#     index += 1
#   end
#   array[n]
# end
#
# puts "fibonacci_tabulation: #{fibonacci_tabulation(7)}"
#
# def factorial(number)
#   product = 1
#   (1..number).each do |value|
#     product *= value
#     return value if product == number
#   end
#   -1
# end
# #armstrong number
#
# puts "factorial: #{factorial(120).inspect}"
#

# def prime?(dividend)
#   (2..dividend-1).each do |divisor|
#     return false if dividend % divisor == 0
#   end
#   true
# end

# def prime_between(lower, upper)
#   prime_array = []
#   (lower..upper).each do |number|
#     prime_array << number if prime?(number)
#   end
#   prime_array
# end

# puts prime_between(1,100)

# def next_prime(number)
#   (number..Float::INFINITY).each do |value|
#     return value if prime?(value)
#   end
# end
#
#
# def next_prime(number)    #same as above, but in terms of while
#   i = number
#   while i >= number # we dont know until when
#     return i if prime?(i)
#     i += 1
#   end
# end

# puts next_prime(10)


#nth prime
#
# def nth_prime_number(n)
#   prime_array = []
#   (1..Float::INFINITY).each do |number|
#     prime_array.push(number) if prime? number
#     return prime_array.last if prime_array.length == n
#   end
# end
# puts nth_prime_number(5)
#
# or using loop do => when we dont know until when, we can use loop or x..Float::INFINITY
#
# def nth_prime(n)
#   prime_array = []
#   i = 1
#   loop do
#     prime_array << i if prime?(i)
#     return prime_array if prime_array.length == n
#     i += 1
#   end
# end
#
#
#
def minimum_no_of_coins(amount) #greedy: making the optimal decision in each step hoping it will result in a global optimum
  currencies = [2000, 500, 200, 100, 50, 20, 10, 5, 2, 1]
  currencies = currencies.reject{|currency| currency > amount}
  denomination_hash = Hash.new(0)
  currencies.each do |currency|
    while amount >= currency
      amount -= currency
      denomination_hash[currency] += 1
    end
  end
  denomination_hash
end

puts "minimum_no_of_coins #{minimum_no_of_coins(97)}"
#let's go back to the fractional knap sack problem.. why did u call it greedy algorithm
#
# #given an array of -ve and +ve numbers, divide them so that its in order -ve, 0, +ve without changing the order
#
# array = [-2, 3, 5, 0, 6, -4, 4, -1]
#
# def order_array(array)
#   negative_array = array.select{|element| element < 0}
#   zero = array.select{|element| element.zero?}
#   positive_array = array.select{|element| element > 0}
#   negative_array + zero + positive_array
# end
#
# puts order_array(array).inspect
#
#
#
# #############################################################################################################################################
#
# no of non empty subsets or subsequences where each element is same ([2,2,2], [2,2], [2], [1], [1,1], [3,3,3,3], [3,3,3],etc)
#
# def sequence_counter(array) #2^f - 1
#   counter_hash = Hash.new(0)
#   array.each do |element|
#     counter_hash[element] += 1
#   end
#   sum = 0
#   counter_hash.each_value do | value|
#     sum += 2 ** value - 1
#   end
#   sum
# end
#
# arr = [1, 2, 2, 2, 3, 3]
# puts "sequence_counter: #{sequence_counter(arr)}"
#
def fractional_knapsack(capacity, items)
  items = items.sort_by{|item| -(item.value.to_f/item.weight)}
  total_value = 0.0
  remaining_capacity = capacity
  items.each do |item|
    if item.weight <= remaining_capacity
      total_value += item.value
      remaining_capacity -= item.weight
    else
      fraction = remaining_capacity.to_f/item.weight
      total_value += item.value * fraction
      break
    end
  end
  total_value
end

Item = Struct.new(:weight, :value)
items = [
  Item.new(10, 60),  # weight, value
  Item.new(20, 100),
  Item.new(30, 120)
]
capacity = 50
puts "fractional_knapsack: #{fractional_knapsack(capacity, items)}"
#
# def pascals_triangle(n)
#   triangle = []
#   (0..n).each do |i| #n = 5 will have 6 rows
#     row = [1]
#     (1...i).each do |j|
#       row << triangle[i-1][j-1] + triangle[i-1][j]
#     end
#     row << 1 if i > 0
#     triangle << row
#   end
#   triangle
# end
#
# result = pascals_triangle(5)
# result.each{|row| puts row.inspect}
#
#
#
# def nth_prime(n)
#   counter = 1
#   number = 1
#   while counter <= n
#     number += 1
#     counter += 1 if prime?(number)
#   end
#   number
# end
#
# puts "nth_prime: #{nth_prime(6)}"
#
# def fake_coin(sum)
#   result_array = [1]
#   index = 0
#   while index <= sum.length - 2
#     result_array << sum[index + 1] - sum[index]
#     index += 1
#   end
#   result_array.index(0)
# end
#
# sum = [1,2,3,4,4]
# puts "fake_coin: #{fake_coin(sum)}"
#
#
# def leap_year?(year)
#   (year % 4 == 0 and year % 100 != 0) || (year % 400 == 0)
# end
#
# def leap_years(lower, upper)
#   leap_year_array = []
#   (lower..upper).each do |year|
#     leap_year_array << year if leap_year?(year)
#   end
#   leap_year_array
# end
#
# puts "leap_years: #{leap_years(2000, 2040).inspect}"
#
# def next_leap_year(current_year)
#   (current_year..Float::INFINITY).each do |year|
#       return year if leap_year?(year)
#   end
# end
#
# puts "next_leap_year: #{next_leap_year(2005).inspect}"
#
# def nth_leap_year(n)
#   counter = 1
#   year = 2024
#   while counter <= n
#     year += 1
#     counter += 1 if leap_year?(year)
#   end
#   year
# end
#
# puts "nth_leap_year: #{nth_leap_year(2).inspect}"
#
#
# def subset_sum(array, sum)
#   n = array.length
#   table = Array.new(n + 1){Array.new(sum + 1, false)} #rows = length of array, columns = upto target sum
#
#   (0..n).each {|i| table[i][0] = true}
#
#   (1..n).each do |i|
#     (1..sum).each do |j|
#       if j < array[i - 1]
#         table[i][j] = table[i-1][j]
#       else
#         table[i][j] = table[i-1][j] || table[i - 1][j - array[i-1]]
#       end
#     end
#   end
#
#   table[n][sum]
#
# end
#
# array = [2,3,5,7,10]
# target = 14
# result = subset_sum(array, target)
# puts result.inspect
# # result.each { |row| puts row.inspect }
#
#
#
#
# def find_a_subset_sum(array, sum)
#   n = array.length
#   table = Array.new(n + 1){Array.new(sum + 1, false)} #rows = length of array, columns = upto target sum
#
#   (0..n).each {|i| table[i][0] = true}
#
#   (1..n).each do |i|
#     (1..sum).each do |j|
#       if j < array[i - 1]
#         table[i][j] = table[i-1][j]
#       else
#         table[i][j] = table[i-1][j] || table[i - 1][j - array[i-1]]
#       end
#     end
#   end
#
#   unless table[n][sum]
#     puts "no subset"
#     return
#   end
#
#   subset = []
#   i = n
#   j = sum
#
#   while j > 0 and i > 0
#     if table[i][j] and !table[i-1][j] #elements that are true and above is false
#       subset << array[i-1]
#       j -= array[i-1]
#     end
#     i -= 1
#   end
#
#   subset
# end
#
# array = [2,3,5,7,10]
# target = 14
# puts find_a_subset_sum(array, target).inspect
#
#
# #find all subset sums: brute force method
#
# def all_subset_sums(array, target)
#   n = array.length
#   result_array = []
#   (0..array.length).each do |combo_size|
#     array.combination(combo_size).each do |combo|
#       result_array << combo if combo.sum == target
#     end
#   end
#   result_array
# end
# target = 17
# puts "all_subset_sums: #{all_subset_sums(array, target)}"
#
# def merge_sort(array)
#   return array if array.length <= 1
#   mid = array.length/2
#   left = merge_sort(array[0...mid])
#   right = merge_sort(array[mid...array.length])
#   merge(left, right)
# end
#
# def merge(left, right)
#   sorted_array = []
#   until left.empty? or right.empty?
#     if left.first <= right.first
#       sorted_array << left.shift
#     else
#       sorted_array << right.shift
#     end
#   end
#   sorted_array + right + left
# end
#
# array = [4, 2, 7, 1, 9, 3]
# sorted_array = merge_sort(array)
# puts "merge_sorted_array: #{sorted_array.inspect}"
#
#
# def quick_sort(array)
#   return array if array.length <= 1
#   pivot = array[-1]
#
#   left = array[0...-1].select{|x| x <= pivot}
#   right = array[0...-1].select{|x| x > pivot}
#   quick_sort(left) + [pivot] + quick_sort(right)
# end
#
#
# puts "quick_sort: #{quick_sort(array)}"
#
# def binary_search(array, target)
#   left = 0
#   right = array.length - 1
#   while left <= right
#     mid = (left + right)/2
#     if target == array[mid]
#       return mid
#     elsif target > array[mid]
#       left = mid + 1
#     else
#       right = mid - 1
#     end
#   end
#   -1
# end
#
# array = [2, 3, 5, 7, 11, 13, 17, 19]
# target = 11
# result = binary_search(array, target)
# puts result == -1 ? "Target not found" : "Target found at index #{result}"
#
# def bubble_sort(array)
#   n = array.length-1
#   loop do
#     swapped = false
#     n.times do |i|
#       if array[i] > array[i + 1]
#         array[i], array[i + 1] = array[i + 1], array[i]
#         swapped = true
#       end
#     end
#     break unless swapped
#   end
#   array
# end
# array = [4, 2, 7, 1, 9, 3]
# sorted_array = bubble_sort(array)
# puts "bubble_sort: #{sorted_array.inspect}"
#
#
#
#
#
#
# #PATTERNS
#
# i = 5
# while i >= 1
#   j = 5
#   while j >= i
#     print j
#     j -= 1
#   end
#   puts
#   i -=1
# end
#
# i = 2
# while i <= 5
#   j = 5
#   while j >= i
#     print j
#     j -= 1
#   end
#   puts
#   i += 1
# end
#
# i = 5
# while i >= 1
#   j = 1
#   while j <= i
#     if j == i
#       k = j
#       while k <= 5
#         print (k + 96).chr
#         k += 1
#       end
#       else print '  '
#     end
#     j += 1
#   end
#   puts
#   i -= 1
# end
#
# i = 2
# while i <= 5
#   j = 1
#   while j <= i
#     if j == i
#       k = j
#       while k <= 5
#         print (k + 96).chr
#         k += 1
#       end
#     else
#       print '  '
#     end
#     j += 1
#   end
#   puts
#   i += 1
# end
#
# # red hat
#
# # subset sum with o(n)
# # "34545" remove n digits and find the smallest possible number
# # subnet, subnet mask
# #
# #