;# x = 10
# y = 3
#
# # division
# result = x/y
# puts result #3
#
# result = x/y.to_f
# puts result #3.333333
#
# result = (x/y).to_f
# puts result #3.0


# Multiplication

# "5" * "5" #no implicit conversion of String into Integer

# puts "5" * 2 #55, 5 * 2 is actually 2 times 5 or 5 + 5, so "5" * 2 is "5" + "5" => "55"(string concatenation), but this wont work vise versa, 2 * "5" is illogical

#this is pretty useful for leaving gaps in puts or log or creating lines
# puts "_"*20
# print "\n"*4
# puts "_"*20

# another way of multiplication in ruby is n.times{}
#
# 20.times{print "_"}
# 4.times{print "\n"}
# 20.times{print "_"}

# 20.times{puts "hi"}
# 20.times{print "hi\n"}

# to print 20 random numbers
# 20.times{puts rand()}
# 20.times{print rand(9)}

# different ways to leave a space in terminal
# 20.times{print "_"}
# 20.times{print "\n"}
# 20.times{print "_"}


# 20.times{print "_"}
# 20.times{puts}
# 20.times{print "_"}

# puts ""*20
# 20.times{print "_"}

# puts 3.14.ceil(1)
# puts 3.14.floor(1)
# puts -5.abs

# puts 5.odd?
# puts 5.even?
# puts -2.negative?
# puts -2.positive?

# Next
# puts 9.next
# puts 9.pred
# puts 'B'.next
# puts 'B'.pred => undefined method 'pred' for an instance of String
# puts 'M'.respond_to?(:next) => true
# puts 'M'.respond_to?(:pred) => false

# require 'prime'
# puts Prime.first 9


# def greet
#   yield
# end
#
# greet {puts "Yello"}
#
# def greet_with_name(name)
#   yield(name)
# end
#
# greet_with_name('David'){|name| puts "Yello, #{name}"}

# def double(number)
#   yield(number)
# end
#
# double(2){ |n|  n * 2}

# puts 10/4.to_f
# puts (10/4).to_f
# puts "5" + "3"
# # puts "5" * "3" error
# puts "5" * 3
# # puts 3 * "5" error
#
# 2.times{print "\n"}
# puts 3.between?(4,5) inclusive

# puts "1".to_f
# puts "helo".to_f

#
# puts 5 * 2
# puts 5 ** 2

# puts 3.14156.round(2)
# puts 3.14156.ceil(2)
# puts 3.14156.floor(2)
# puts -3.abs
# puts 0.zero?
# puts 0.even?
# puts 2.even?
# puts 2.odd?
# puts 2.positive?
# puts 2.negative?


# puts 2 == 2.0 true
# puts 2.eql?(2.0) false (stricter)
# puts 2.eql?(2) true

# puts 2 === 2.0
# puts ((1..4) === 3)
# puts  String === 'a'