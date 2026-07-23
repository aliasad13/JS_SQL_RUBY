# access or visibility modifiers

class Parent

  def public_method
    "public method"
  end

  def calling_private
    private_method
  end

  def calling_protected
    protected_method
  end

  def calling_private_using_object(obj)
    obj.private_method
  end

  def calling_protected_using_object(obj)
    obj.protected_method
  end

  # private def private_method1 # inline private
  #   "private #{@name}"
  # end

  private

  def private_method
    "private method"
  end

  protected

  def protected_method
    "protected method"
  end

end

class B < Parent
  def initialize

  end

  def calling_private_b
    private_method
  end

  def calling_protected_b
    protected_method
  end
end

b = B.new
puts b.calling_private_b

parent_obj = Parent.new

puts "public_method => #{parent_obj.public_method}"
# puts "private_method => #{parent_obj.private_method}" => error
# puts "protected_method => #{parent_obj.protected_method}" => error
puts "private send => #{parent_obj.send(:private_method)}"
puts "protected send => #{parent_obj.send(:protected_method)}"


puts "calling_private => #{parent_obj.calling_private}"
puts "calling_protected =>#{parent_obj.calling_protected}"
puts "calling_protected_using_object =>#{parent_obj.calling_protected_using_object(parent_obj)}"
puts "calling_private_using_object =>#{parent_obj.calling_private_using_object(parent_obj)}"
puts
puts
puts
puts
puts b.calling_private_b
puts b.calling_protected_b




# the only difference between private and protected

# we cannot explicitly call a private method with an object as receiver
# we cannot call obj.private_method, we cannot call self.private_method
# but then,  how does this work ??
# def calling_private
#     private_method
#   end
#
# here doesnt private_method mean self.private method by default
#
# ANS: yes, private_method means self.private_method, but private_method mean, being called with an implicit receiver
# the moment we change it into self.private_method or obj.private method, it's being called with an explicit receiver
# And Ruby’s rule for private methods is: A private method can only be called with an implicit receiver
# A protected method can be called with implicit ot explicit receiver















































# #access or visibility modifiers
#
# class Parent
#   def public_method
#     puts "This is a public method"
#   end
#
#   def calling_private
#     private_method #can be called on instances from inside class but not outside
#   end
#
#   def calling_protected
#     protected_method #can be called on instances from inside class but not outside
#   end
#
#   #the only difference I found
#
#   def call_protected_on(other)
#     other.protected_method  # This works because protected_method is protected #the only difference I found
#   end
#
#   def call_private_on(other)
#     other.private_method  # This will fail because private_method is private
#   end
#
#
#   private
#
#   def private_method
#     puts "This is a private method"
#   end
#
#   protected
#
#   def protected_method
#     puts "This is a protected method"
#   end
# end
#
#
# parent = Parent.new
# parent.public_method     # Works fine
# # parent.private_method    # Raises an error
# parent.send(:private_method)
# parent.send('private_method') #=> send bypassing private restriction
# # parent.protected_method  # Raises an error
# parent.calling_private #calling indirectly using a method, works fine
# parent.calling_protected #calling indirectly using a method, works fine
#
#
# # parent.call_private_on(parent)
# parent.call_protected_on(parent)
#
# class Child < Parent
#   def test_methods
#     public_method       # Works fine
#     private_method      # Works fine
#     protected_method    # Works fine
#
#     self.public_method  # Works fine, wtf am i doing, just private_method and self.private_method are same
#     self.private_method # works fine
#     self.protected_method # Works fine
#   end
# end
#
# other = Child.new
# other.public_method    # Works fine
# # other.private_method   # Raises an error
#
#
# #The method of handling errors using begin and rescue in Ruby is called exception handling or error handling or
# # Error suppression or Exception swallowing or Silent failure handling
# begin
#   other.protected_method
# rescue Exception => e  #e for exeption. error and exception are almost the same
#   #StandardError can be used for all exceptions/errors combined
#   puts "Ignored error: #{e.message}"
# end
#
# other.test_methods  # Works fine
#
# # both private and protected can be called directly from inside the class
# # both private and protected cannot be called directly with the instance of the class from outside the class
# # both private and protected can be called indirectly with the help of a method from outside the class
#
# # both private and protected are available directly inside the child class also
# # but the private and protected methods cannot be called directly on instances of child class from outside the class
#
# # When you call an instance method like object.method_name, object is the 'Receiver'.