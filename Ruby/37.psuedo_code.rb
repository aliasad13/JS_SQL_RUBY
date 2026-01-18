module Test
  def calling_included_method
    puts "included_method"
  end
end

module Test1
  def calling_prepended_method
    puts "prepended method"
  end
end

class Abcd

  prepend Test1
  extend Test
  # include Test will cause error since it will add calling_included_method as an instance method

  def hello
    puts "hello"
  end

  def self.test(obj)
    obj.hello #since hello is a instance method this is the only way to call it inside a class method
    calling_included_method
    obj.calling_prepended_method
  end

end

#an instance method requires an instance/object as the receiver. so an instance method cannot be called inside a class method as it cannot provide the instance with a instance

obj = Abcd.new
Abcd.test(obj)


