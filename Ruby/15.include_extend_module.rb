# # we already learned that when a module in included
# # inside a class, all the methods of the module becomes instance methods for the class,
# # so if we extend a module inside a class, that make the methods in the module, class methods of the class

module Present
  CONSTANT = 'constant'
  def now
    Time.now
  end
end

class HereAnd
  include Present
  def constant
    CONSTANT
  end
end

obj = HereAnd.new
puts "include: #{obj.now}"
puts "include: #{obj.constant}"


class HereAnd1
  extend Present
  def self.constant
    Present::CONSTANT
  end
end

puts "extend: #{HereAnd1.now}"
puts "extend: #{HereAnd1.constant}"

#why is that we had to use the module name to get CONSTANT in HereAnd1.

#in HereAnd1, we mixed the module using extend, i.e. the mixing took place at a class level  (module methods are instance methoos)
# while in HereAnd since we use include, the mixing took place at instance level(module methods are instance methods)

# so in HereAnd1, the constant was also mixed in class level, hence we have to call it with class name, but since its a constant we have to use ::

# prepend (Instance level, but with higher precedence):
#   Introduced in Ruby 2.0, it's similar to include but adds the module's methods with a higher precedence than the class's own methods:

module M
  def method
    puts "M's method"
  end
end

class C
  # include M
  prepend M
  def method
    puts "C's method"
  end
end

obj = C.new
obj.method
#the priority will be given to module (M's method) if we use prepend.
# else the priority or precedence will be given to C

def hello
  yield
end

hello {puts "hello how are u"}


module M1
  def greet
    "hello from m1"
  end

  def time
    "time now is #{Time.now}"
  end
end

module M2
  def greet
    "hello from m2"
  end
end

module M3
  def greet
    "hello from m3"
  end
end

class C1
  include M1
  # prepend M2

  extend M3

  # def greet
  #   "hello from C1"
  # end
end

obj = C1.new
puts obj.greet
# puts obj.time
# puts C1.greet


