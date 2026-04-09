#singleton classes are also called eigen classes or meta classes

# class Dog1
#
# end
#
# dog_obj = Dog1.new
#
# def dog_obj.bark
#   puts "woof"
# end
#
# dog_obj.bark
#
# # The bark method is a singleton method because it's defined on the dog object alone, not on the Animal class itself.
# # it wont be available for any other objects than dog_obj
#
# # the singleton method is same as
# class << dog_obj
#   def bark
#     puts "bow"
#   end
# end
#
# # this is a class created just for the dog_obj object
# dog_obj.bark
#
#
#
# #monkey_patch
# #the ability to reopen already existing classes and add methods to it or modyfi existing methods in ruby is called monkey patch
#
# class String
#   def reverse
#     puts "cannot reverse"
#   end
#
#   def shout
#     puts self.upcase + "!!!!"
#   end
# end
#
# "abc".reverse
# "abc".shout

# class Animal
#
# end
#
# dog = Animal.new
#
# class << dog
#   def bark
#     "woof"
#   end
#   #now every method in the class is dog.method
#   # like class < self making all methods in it class methods
# end
#
# puts dog.bark

def greet
  yield("hi")
end

greet do |object|
  puts "#{object} hello"
end

class String
  def shout
    "#{self.upcase}!!!!"
  end
end

puts "hi".shout