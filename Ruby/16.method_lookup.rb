# #also called method resolution, method dispatch
# # when a method is called on an object, there is a sequence in which the method will be searched to be executed on the object.
# # or we can say there is particular order of priority in which the method will be looked up
#
# module M1
#   def hello
#     "hello from m1"
#   end
# end
#
# module M2
#   def hello
#     "hello from m2"
#   end
# end
#
#
#
# class C1 #2nd priority
#   include M1 #last priority
#   prepend M2 #top most priority
#
#   def hello
#     "hello from c1"
#   end
#
# end
#
# obj = C1.new
# puts obj.hello
#
#
# module M3
#   def hello_m3
#     "hello from m3"
#   end
# end
#
# class C2
#   extend M3
#   #now this is like def self.hello_m3 in C2
# end
#
# puts C2.hello_m3
# # puts $LOAD_PATH
#
# class Lower1 < C1
#   # def hello
#   #   "hello from Lower1"
#   # end
# end
#
# low_obj = Lower1.new
# puts low_obj.hello

class A
  def initialize(name)
    @name = name
  end

  def instance_method
    # class_method   # same as self.class_method. An object cannot be called as a receiver on class method
    "instance method"
  end

  def self.class_method
    instance_method
     #an instance method requires an instance. A class method doesnt have an instance.
     # so in normal case we cannot call a intance method inside a class method
  end

  def self.class_method2(obj)
    obj.instance_method
  end


end


obj = A.new('abc')
puts obj.instance_method
puts A.class_method2(obj)
puts A.class_method

#so under normal condition we cannot call a instance method inside a class method, but if we pass the object as an argument
# to be a receiver for the instance class, we can call instanc method inside a class method

# #instance method in class method
# class MyClass
#   attr_accessor :first_name
#
#   def my_instance_method
#     @first_name
#   end
#
#   def self.my_method
#     new.my_instance_method
#   end
# end
#
# obj = MyClass.new
# obj.first_name = 'manny'
# puts obj.my_instance_method
# puts MyClass.my_method
#
# array = [1,2,3,4] # =>stored in memory
# array.push(5) # memory changed and location changed
# array.freeze #adds a flag saying this cannot be modified. this check takes a very less memory
# array.push(5) # memory and location remains constant
