#access or visibility modifiers

class Parent
  def public_method
    puts "This is a public method"
  end

  def calling_private
    private_method #can be called on instances from inside class but not outside
  end

  def calling_protected
    protected_method #can be called on instances from inside class but not outside
  end

  #the only difference I found

  def call_protected_on(other)
    other.protected_method  # This works because protected_method is protected #the only difference I found
  end

  def call_private_on(other)
    other.private_method  # This will fail because private_method is private
  end


  private

  def private_method
    puts "This is a private method"
  end

  protected

  def protected_method
    puts "This is a protected method"
  end
end


parent = Parent.new
parent.public_method     # Works fine
# parent.private_method    # Raises an error
parent.send(:private_method)
parent.send('private_method') #=> send bypassing private restriction
# parent.protected_method  # Raises an error
parent.calling_private #calling indirectly using a method, works fine
parent.calling_protected #calling indirectly using a method, works fine


# parent.call_private_on(parent)
parent.call_protected_on(parent)

class Child < Parent
  def test_methods
    public_method       # Works fine
    private_method      # Works fine
    protected_method    # Works fine

    self.public_method  # Works fine, wtf am i doing, just private_method and self.private_method are same
    self.private_method # works fine
    self.protected_method # Works fine
  end
end

other = Child.new
other.public_method    # Works fine
# other.private_method   # Raises an error


#The method of handling errors using begin and rescue in Ruby is called exception handling or error handling or
# Error suppression or Exception swallowing or Silent failure handling
begin
  other.protected_method
rescue Exception => e  #e for exeption. error and exception are almost the same
  #StandardError can be used for all exceptions/errors combined
  puts "Ignored error: #{e.message}"
end

other.test_methods  # Works fine

# both private and protected can be called directly from inside the class
# both private and protected cannot be called directly with the instance of the class from outside the class
# both private and protected can be called indirectly with the help of a method from outside the class

# both private and protected are available directly inside the child class also
# but the private and protected methods cannot be called directly on instances of child class from outside the class

# When you call an instance method like object.method_name, object is the 'Receiver'.