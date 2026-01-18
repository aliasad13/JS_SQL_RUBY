# require_relative 'module_test'
#
# class Student
#
#   include ModuleTest
#   # extend ModuleTest
#
#
#   attr_accessor :first_name, :last_name
#   def initialize(first_name, last_name)
#     @first_name = first_name
#     @last_name = last_name
#   end
#
#   def full_name
#     first_name + " " + last_name
#   end
#
#
# end
#
# student1 = Student.new('James', 'Reece')
#
# puts student1.full_name_module_instance
# puts ModuleTest.full_name_module('Reece', 'James')
#if we used include instead of extend, this should've been #puts student1.full_name_module
# since we used extend, the mixing happens at a class level. Now the student1.full_name_module wont work.
# if we check ModuleTest.full_name_module('Reece', 'James') will also not work.
#When you use extend to include a module in a class, all the methods defined in that module become class methods of the class.
# This happens automatically, so you do not need to prefix those methods with self. inside the module.


#
# require 'bcrypt'
#
# password1 = BCrypt::Password.create('password')
# password2 = BCrypt::Password.create('password')
# puts password1 ==  password2
# puts password1 ==  'password'
# puts password2 ==  'password'




# destroy_all: Deletes database records and processes associated callbacks.
#   purge: Deletes files from storage and may also clean up associated records in specific contexts like Active Storage.


module M1
  def hello
    "hello from M1"
  end
end

module M2
  def hello
    "hello from M2"
  end
end

class C1

  include M1
  prepend M2

  def method_missing(symbol, *args)
    "#{symbol} is missing"
  end

  def hello
    "hello from class C1"
  end

  def hello_there
    hello
  end
end

obj = C1.new
puts obj.hello