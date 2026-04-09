=begin

  look at 0.intro for understanding why ruby supports meta programming even though it's a compiled language
  Meta Programming refers to writing code that creates or modifies code during runtime

=end

class MetaProgramming
  def initialize(name, age)
    @name = name
    @age = age
  end

  def method1
    @name
  end

  #define method
  define_method(:greet) do |name| # name is the parameter of def greet and code block is the block inside def greet
    "Hello #{name}"
  end

  #define method can be used for attribute setter and getter defnitions def @name and def @name=
  [:name, :age].each do |attribute|

    define_method(attribute) do
      instance_variable_get("@#{attribute}")
    end

    define_method("#{attribute}=") do |value|
      instance_variable_set("@#{attribute}", value)
    end

  end

  private

  def method_missing(name, *args)
    "sorry the method #{name} was not found with args #{args} "
  end

  def respond_to_missing?(name, include_private = false)
    true
  end

  def private_method1
    "private #{@name}"
  end
end

obj1 = MetaProgramming.new('name', '22')



# 1. Dynamic method call => send / public_send

puts obj1.send(:method1)
puts obj1.send(:private_method1) #send bypasses private, so use public send
# puts @obj1.public_send(:private_method1) => private method 'private_method1' called for an instance of MetaProgrammin

# 2. defining methods dynamically

puts obj1.greet('Jacob')

#3. define_singleton_method
obj1.define_singleton_method(:singleton1) do
  "yooo Im a singleton method without parameter"
end

obj1.define_singleton_method(:singleton2) do |value|
  "yooo Im a singleton method with #{value}"
end
puts obj1.singleton1
puts obj1.singleton2('paramter')


# 3. add methods to classes and objects during runtime / Run methods in the context of any class/object during runtime.

#  => class eval

MetaProgramming.class_eval do
  def self.class_eval_class_method
    "class eval class method"
  end

  def class_eval_instance_method
    "class eval instance method"
  end
end

# instance eval method => make the object singleton object

obj1.instance_eval do
  def instance_eval_method
    "instance eval method"
  end
end

puts MetaProgramming.class_eval_class_method
puts obj1.class_eval_instance_method
puts obj1.instance_eval_method


# 4 => method missing
puts obj1.cbascbaos('aasad', 'asda')
puts obj1.respond_to?(:cbascbaos) #without respond to missing, this will be false

# 5 => Monkey patch
#
# Openeing up exsiting classes to add or modify methods during run time
# So isnt it class_eval.
# well.. basically class_eval is one way we can do monkey patch
#
# so yeah.. basically how we overrid methods in plugins in fedena is monkey patching
#
# or

# class String
#   def shout
#     self.upcase
#   end
# end


#monkey patch is dangerous because the method we modified may be used at many placs in the code
#how to solve this
#
# refinement
#
# if we are monkey patching String, do it like

module StringRefinement
  refine String do
    def reverse
      'no way bro'
    end
  end
end
puts "abcd".reverse #dcba

using StringRefinement

puts 'avcd'.reverse # no way bro


class SomeClass; end

obj2 = SomeClass.new