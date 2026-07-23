#docker


# status = {
#   name: "Sun Jin woo",
#   place: "Seoul",
#   stat: {
#     "rank" => 'F',
#     skills: {
#       assassin: 'A',
#       speed: 'S',
#       strength: 'SS'
#     }
#   }
# }
# obj = {:name => "james"}
#
# puts 1.2.class #Float
# puts 1.class #Integer
# puts hash.class #hash
# puts hash[:name].class #String
# puts hash[:stat].class #Hash
# puts hash[:stat]["rank"].class #String

# #everything belongs to a class in ruby,
# from a practical side, everything is an instance of one or other class, thus its called a pure oop language unlike JS

# string = "James"
# puts string.reverse
# puts string.length
# puts string.size
# split_string = string.split('')
# print split_string.reverse
# puts
# print split_string
# puts
# print split_string.reverse!
# puts
# print split_string
# puts
# joined_string = split_string.join("")
# puts joined_string
# puts "James".reverse

# puts "James".reverse == joined_string


# puts 'hello'.capitalize #Hello => makes only the first letter capital, if there are any other letters capital, it will remove it
# puts 'hello There'.capitalize #Hello there
# puts 'helloThere'.capitalize #Hellothere
# puts 'Hello '.capitalize #Hello
# puts "hello".swapcase #HELLO
# puts "hello".upcase #HELLO
# puts "hello".downcase #hello
# puts 'Hello'.empty? #false
# puts ''.empty? #true
# puts [].empty? #true
# person = {}
# puts person.empty? #true
# humanize and tableize are part of active support

# "my_records".humanize => "My records"
# "UserProfile".tableize => "user_profiles"


# a = true
# b = 'b'
# d = 'd'
# # if a
# #   puts "a"
# # else
# #   puts "b"
# # end
#
# c = a || b
# puts c


# string = "how are you how"
# new_string = string.sub('how', 'who')
# puts new_string #who are you how
# new_string = string.gsub('how', 'who')
# puts new_string #who are you who
# name = 'john'
# puts 'Hello #{name}'
# string_array.each_with_index do |value, index|
#  string_array[index] = 'who' if value == 'how'
#  end

# prompt

# array = [1,2,3,4,5]
# puts array.class
# puts array.is_a?(Array)
# puts array.instance_of?(Array)
# puts array.kind_of?(Array)
# puts 6.class
#
# puts "whats your first name ?"
# first_name = gets.chomp
# puts "whats your last name ?"
# last_name = gets.chomp
# puts "your name is #{first_name} #{last_name}"

# puts "enter a number"
# number = gets.chomp
# number = number.to_i if number.is_a?(String)
# multiplied = number * 2
# puts "the number two times is #{multiplied}"
#
# name = "  James Morrison "
# puts name
# puts name.delete('o').downcase
# puts name.delete('o').upcase
# puts name.delete('o').capitalize #since first chara is space
# .delete! will permanently modify the value
# puts string.
# delete('o').swapcase
# puts name.strip

# miscellaneous

# string = "Hello, how are you"
# puts string.include?(" how") #true
# puts string.swapcase #hELLO, HOW ARE YOU
# puts string.slice(0,3) #Hel
# string = 'hello how are you'
# new_string = string.slice!(0,2) => new_string = "he", => string = "llo how are you"
# puts string.index("o") #4 => same as left index
# puts string.rindex("o") #16
# puts string.chop #Hello, how are yo => removes the last char
# puts "Hello".to_sym #converts to symbol
# puts string.tr("o", 'l') #Helll, hlw are ylu => like gsub

#garbage collection
# GC.stat
# GC.start
# GC.stat => count increased => count represents no of times the GC has run

# string = "  abc def  "
# puts string.strip
# puts string.length
# puts string.delete(' ')
# puts string.delete(' ').length
# puts string.gsub(' ','')
# puts string.gsub(' ','').length
# puts string.sub(' ','')
# puts string.sub(' ','').length
# puts string.strip.length
# puts string.lstrip.length
# puts string.rstrip.length
# puts string.include?('abc')
# puts string.lstrip.slice(0,3)

# remove space
# ' abc def '.delete(' ')
# ' abc def '.gsub(' ', '')
# using loop
# using filter
# string.split('').reject{|a| a == ' '}.join('')
# string_array.each_with_index do |value, index|
#  string_array[index] = '' if value == ' '
# end


# string1 = "independence day"
# puts string1.sub(' ', '')
# puts string1.sub('e', 'x') #only the first letter is subbed
# puts ''.empty? #true
# puts ' '.empty? #false
# puts string1.strip
# puts string1.index('e')
# puts string1.rindex('e')
# puts string1.chop
# puts string1.to_sym

#remove all spaces

# puts "delete: " + string.delete(' ')
# puts "gsub: " + string.gsub(' ', '')


# string = "HelLo"
#
# print string.split(''); puts
# puts string.upcase
# puts string.downcase
# puts string.downcase.capitalize
# puts string.swapcase


