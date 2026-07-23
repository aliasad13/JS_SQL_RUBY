#
def greet
  "hello"
end

name = ->{"name is john"}


my_hash = {
brand: "Toyota",
"model" =>  "Fortuner",
:year => 2019,
features: {
  abs: true,
  automatic: true,
  sunroof: true,
  adas: false,
  },
method: greet,
name: name
}
#
#
puts my_hash.inspect


# new_hash = Hash.new("no value found")
#
# new_hash[:name] = "Amy"
# new_hash[:age] = 20
# new_hash["Place"] = "NY"
#
# puts new_hash["abc"].inspect
# puts new_hash.inspect

# QN: Now if I create a hash named new_hash new_hash = {home: 'Orlando'}, will it add the key and value to the existing hash
# or will it create a new hash object leaving the old hash object unreferenced

# ANS: a new hash object is created that leaves the old one unreferenced and later garbage collected

# new_hash1 = {
#   :name => "Amy",
#   age: 20
# }
#
# new_hash.each { |key, value| print ("key = #{key} value = #{value} \n") }

hash = { c: 1, a: 3, b: 2 }
# puts hash.sort.inspect => gets sorted in increasing order of key
# [[:a, 3], [:b, 2], [:c, 1]]
# hash.sort.to_h
# => {a: 3, b: 2, c: 1}
# irb(main):050> hash.sort{|a, b| a <=> b}.to_h
# => {a: 3, b: 2, c: 1}
# irb(main):051> hash.sort{|a, b| b <=> a}.to_h
# => {c: 1, b: 2, a: 3}
# puts
# puts hash.sort.to_h.inspect
# puts
# print hash.sort_by{|key, value| key}.to_h
# puts
# print hash.sort_by{|a, b| b[0] <=> a[0]}.to_h
# puts
#
# print hash.sort_by{|key, value| value}.to_h
# puts
# print hash.sort_by{|key, value| -value}.to_h


# puts hash.key?(:a)
# puts hash.value?(3)
# hash[:d] = 4
# hash.delete(:d) # delete and delete if are mutating process, the current hash itself is affected
# hash[:d] = 4
# hash[:e] = 5
# hash[:f] = 6
# hash[:g] = 7
# puts hash.inspect
# hash.delete_if{|key, value| value >= 4}
# puts hash.inspect
#
# hash1 = hash.dup
# puts hash1.inspect
# hash1.clear
# puts hash1.inspect
#
# hash.each { |key, value| }
# hash.each_with_index { |key, value| }
# hash.each_key { |key| }
# hash.each_value { |value| }

#
# hash1 = {a: 1, b: 2, c: 3}
# hash2 = {c: 4, d: 5, e: 6}
# puts hash1.merge(hash2)
# puts hash2.merge(hash1)
# puts hash1.to_a.inspect
# # puts hash1.to_a.to_h.inspect
# array1 = [1,2,3,4]
# array2 = ['a', 'b', 'c', 'd']
# array3 =array1.zip(array2)

# puts array3.inspect
# puts array3.to_h.inspect


# hash = {a: 1, b: 2, c: 3}
# # hash = hash1.select{|key, value| value > 2}
# hash1 = hash.reject{|key, value| value > 2}
# hash2 = hash.map{|key, value| key if value > 0}
# hash3 = hash.collect{|key, value| key if value > 2}.compact
# puts hash1.inspect
# puts hash2.inspect
# puts hash3.inspect


# default value

# my_hash = Hash.new("default value")
# my_hash[:name] = "james"
# my_hash[:age] = 20
#
# puts my_hash[:name]
# puts my_hash[:place]

# puts "hello".object_id #60
# puts "hello".object_id #80
# puts "hello".object_id #100
#
# puts :hello.object_id #1024028
# puts :hello.object_id #1024028
# puts :hello.object_id #1024028


# string_az = Hash[(:a..:z).zip((1..25)] #first way to convert array of arrays to hash
# Hash[(:a..:z).zip((1..25)] is same as (:a..:z).zip((1..25).to_h
# puts string_az.inspect
#
# puts
# puts (:a..:z).to_a.inspect
# puts (1..26).to_a.inspect
# puts (:a..:z).to_a.zip((1..25).to_a).inspect
# puts (:a..:z).to_a.zip((1..25).to_a).to_h.inspect #2nd way to convert array of arrays to hash

# a ||= 9
# puts a

# a = ''
# b = 10
# c = a || b
# puts c

# 95.upto(100){|a| print a.to_s + " " }
# puts
# 'A'.upto('K'){|a| print a.to_s + " " }
# puts
# 10.downto(1){|a| print a.to_s + " " }



# my_hash = Hash.new #or my hash = {}
# my_hash[:name] = "James"
# my_hash["age"] = 20

# my_hash = {
#   name: 'James',
#   "age" => 20,
#   place: "NY",
#   studies: {
#     school: 'cbse',
#     collecge: "KTU"
#   },
#   hobbies: %w[a b c]
# }
#
# puts my_hash.inspect


# array1 = (1..6).to_a
# array2 = (6..10).to_a
#
# new_array = array1.zip(array2)
# puts new_array.inspect
# puts new_array.to_h.inspect


# array = (-3..3).to_a
# array.shuffle!
# puts array.sort{|a, b| b-a}.inspect
# in js use b - a, but here always use b <=> a

# alph_array = ('a'..'g').to_a
# alph_array.shuffle!.inspect
# puts alph_array.sort{|a,b| b <=> a}.inspect

# hash = {
#   b: 2,
#   a: 3,
#   d: 1,
#   c: 4
# }
#
# puts hash.sort.inspect
# puts hash.sort{|key, value| value <=> key}.to_h.inspect
# puts hash.sort_by{|key, value| key}.to_h.inspect
# puts hash.sort_by{|key, value| value}.to_h.inspect
# puts hash.key?(:a).inspect
# puts hash.has_key?(:a).inspect
# puts hash.keys.include?(:a) == hash.key?(:a)
# puts hash.keys.include?(:a) == hash.has_key?(:a)
# hash.has_value?(), hash.value?, hash.values, hash.empty?
# puts hash.value?(4).inspect
# puts hash.has_value?(4).inspect
# puts hash.empty?.inspect
# puts hash.values.inspect
# puts hash.keys.inspect
# puts hash.entries.inspect
# hash.delete_if{|key, value| value > 2}
# puts hash.inspect
# hash.delete(:b)
# puts hash.inspect
# puts hash.size.inspect
# hash.clear
# puts hash.inspect
#
# hash.each{|key, value|}
# hash.each_key{|key|}
# hash.each_value{|value|}

# hash1 = {a: 1, b: 2}
# hash2 = {b: 3, c: 4} #the b thats coming in will take the place of existing b
# new_hash1 = hash1.merge(hash2)
# new_hash2 = hash2.merge(hash1)
# puts new_hash1.inspect
# puts new_hash2.inspect
# puts hash.to_a.inspect
# puts hash.entries.inspect


# hash = Hash.new("no key found")
# hash[:a] = 1
# hash[:b] = 2
# hash[:c] = 3
#
# puts hash[:f].inspect

# puts "a".object_id
# puts "a".object_id
# puts :a.object_id
# puts :a.object_id
# puts :a.class #Symbol, are immutable and faster
#
# #even though the strings are same, they are different objects of the string class,
# # but for symbol class same symbols are same objects
#
# # convertion of string to symbol
#
# puts 'hello'.to_sym.class
# puts 'hello'.intern.class
#
# puts :symbol.to_s.class


# a need not be defined for conditional assignment operator. #combined comparison operator(<=>) and conditional assignment operator(||=)
# a = 8
# a = nil
# a = ""
# a = false
# a ||= 9
#
# puts a
# b = 9
# a = nil
# a = ''
# c = a || b
#
# puts c


# 1.upto(9).to_a
# puts
# 9.downto(1).to_a
# puts
# "A".upto("G").to_a
# puts
# 'a'.upto('g').to_a
# puts
# 'g'.downto('a').to_a => error, now method downto for string
#


# puts 9.next
# puts 9.pred
# puts "A".next
# # puts "B".pred  error
#
# puts 9.respond_to?(:pred) #true
# puts 'A'.respond_to?(:next) #true
# puts 'A'.respond_to?(:pred) #false

# require 'prime'
# puts Prime.first(9)


#things I forgot
#
#
# .intern => to convert string to symbol
# upto, downto

#||= => conditional assignment operator
# <=> combined comparisson operator

hash = Hash.new(0)
array = [1,2,3,3,4,4,4,5,6,7,7]

array.each do |element|
  hash[element] += 1
end

puts hash

puts "s".intern