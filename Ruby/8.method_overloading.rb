# Method Overloading in ruby
#
# ruby doesnt support traditional overloading like in Java or C++ where
# multiple methods with same name co-exist with different
# no of parameters

# ruby looks only at the name of method because ruby is a dynamically typed language and an interpreted language.
# in a compiled language, just after compilation, the vm knows about the methods, variables, method calls, etc after compilation
# but in a language like ruby, th vm doesnt know about this until the line is reached during interpretation
# this means that ruby doesnt know
# anything about a line of code until it reaches that line and that code runs.
# Thats the reason why we see errors thrown at
# runtime in ruby and now during compiling.
#
# so, when ruby sees a method call, it looks at the method name and not the number of arguments
#

# def book
#   "book"
# end
#
# def book(name)
#   "#{name}"
# end


# ruby provides many ways stimulate or emulate overloading
#
# 1. default arguments
# 
# def book(name = 'empty', author = 'empty', publish_year = 'empty')
#   "#{name} - #{author} - #{publish_year}"
# end
#
# #same method called with different arguments
# puts book
# puts book('book1')
# puts book('book1', 'author1')
# puts book('book1', 'author1', '2001')

# 2. splat arguments or variable arguments

# def book(*args)
#   "args => #{args.inspect}" # args is an array
# end
#
# puts book
# puts book('book1')
# puts book('book1', 'author1')
# puts book('book1', 'author1', '2001')


# 3.Keyword arguments

def book(name: 'empty', author: 'empty', publish_year: 'empty')
  "#{name} - #{author} - #{publish_year}"
end
puts book
puts book(name: 'book1')
puts book(name: 'book1', author: 'author1')
puts book(author: 'author1')
puts book(name: 'book1', author: 'author1', publish_year: '2021')




