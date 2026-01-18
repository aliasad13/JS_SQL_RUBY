
# def sum_of_n(sum)
#   array = (1..20).to_a
#   element_pair = {}
#   a = {}
#   array.each do |element|
#     array.each { |inner_element| element_pair[element] = inner_element if element + inner_element == sum }
#   end
#    element_pair
# end
#
# puts sum_of_n(23)

# Given an array/list 'ARR' of integers and a position ‘M’. You have to reverse the array after that position.

# require 'byebug'
#
# array = [1,2,3,4,5,6,7]
# M = 3
# #
# # #reverse after 4 => [1,2,3,4,7,6,5]
# # new_array = []
# # array.each_with_index do |element, index|
# #   # Byebug::byebug
# #   if index > 3
# #     new_array.push(element)
# #   end
# # end
# # new_array.reverse.each { |element| array.delete(element); array.push(element) }
# # puts new_array.inspect
# # puts array.inspect
#
# array = array.push(array.slice!(M + 1, array.length - 1).reverse).flatten
# puts array.inspect

require 'byebug'

# array = [1,2,3,3,1,2,5,3,6,7,7,6,8,9]
# count_hash = Hash.new(0)
# #count_hash[n] = 0 initially,d fault value when sush c key is not present
# #count_hash[1] = 0
# #count_hash[2] = 0
#
# #count_hash[1] = count_hash[1] + 1 =>  {1 => 1}
# #count_hash[2] = count_hash[1] + 1 =>  {1 => 1, 2 => 1}
# #count_hash[3] = count_hash[3] + 1 =>  {1 => 1, 2 => 1, 3 => 1}
# #count_hash[3] = count_hash[3](is equal to 1) + 1 =>  {1 => 1, 2 => 1, 3 => 2}
#
# array.each do |element|
#   count_hash[element] = count_hash[element] + 1
# end
#
# element = count_hash.collect { |key, value| key if value == 1 }.compact.first
# string = "abcdefg"
# array = string.split('')
# array_length = array.length
# i = array_length - 1
# new_array = []
# while(i >= 0)
#   new_array.push(array[i])
#   i-=1
# end
# puts new_array.inspect


# string = 'indep enden ce'
# a = string.slice(0,1)
# puts a

# array = (1..5).to_a
# puts array.inspect

# array = [1,2,3,3,4,5,6,7,7,8]
#
# def unique(array)
#     counter_hash = Hash.new(0)
#     array.each do |element|
#       counter_hash[element] += 1
#     end
#     count = counter_hash.values.select { |value| value > 1 }
#     return true if count
# end
#
# array.delete_at(0)
#
# puts array.inspect


# string = "independence"
# string_array = string.split('')
# hash = Hash.new(0)
# string_array.each do |element|
#   hash[element] += 1
#   hash['e'] = hash['e'] + 1 #hash[e] will be zero if hash[e] is not found, so 0 + 1, hash[e] will be 1 ('e' => 1) after that.
# end
# puts hash
# puts hash.reject{|k, v| v > 1}.keys.inspect
# puts hash.sort_by{|a, b| -b}.to_h.keys.first

# i = 5
# while(i >= 0)
#   j = 1
#   while(j <= i)
#     if j == i
#       k = j
#       while(k <= 5)
#         print k
#         k += 1
#
#       end
#     else
#       print ' '
#     end
#     j+=1
#   end
#   puts
#   i-=1
# end

# array1 = (1..5).to_a
# array2 = (3..7).to_a
# puts (array1 | array2).inspect
# puts (array1 & array2).inspect
# array3 = array1.zip(array2)
# puts array3.inspect
# hash = array3.to_h
# hash.delete_if{|key, value| }
# hash.delete(1)
# puts hash.key?(2)
# puts hash.value?(2)
#
#
# hash1 = {a: 1, b: 2}
# hash2 = {b: 3, c: 4}
# hash3 = hash2.merge(hash1)
# puts hash1.entries.inspect
# puts hash3.sort_by{|key, value| -value}.to_h.inspect
# 'A'.upto("Z"){|a| print a}
#
# array = [1,2,5,3,4,6]
# puts array.sort{|a,b| b <=> a}.inspect

# puts 9.pred

lambda_1 = ->(value){}

# Polymorphism

# class Upper
#
#   def initialize
#
#   end
#
#   def method_a
#     puts "hello from upper"
#   end
#
# end
#
# class Lower < Upper
#
#   def initialize
#     super
#   end
#
#   def method_a
#     puts "hello from lower"
#   end
#
# end
#
# obj = Lower.new
# obj.method_a

def find_fake_coin_index(sum)

end

# Example usage
sum = [1, 1, 2, 3]
puts "Index of the fake coin: #{find_fake_coin_index(sum)}"
