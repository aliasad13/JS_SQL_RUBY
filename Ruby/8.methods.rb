def greet(greeting, *friends) #splat argument
  puts friends.inspect
end

greet("Hello", "james", "Joel", "Amy", "George")

def greet1(greeting, friends)
  puts friends.inspect
end

greet1("Hello", ["james", "Joel", "Amy", "George"])

# same

# def sum(*numbers)
#   sum = 0
#   numbers.each { |number| sum += number }
#   sum
# end
#
# puts sum(1,2,3,4,5)

# def hello(*array)M