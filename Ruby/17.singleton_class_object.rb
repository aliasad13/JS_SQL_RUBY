#singleton classes are also called eigen classes or meta classes




=begin
1. when a method is added to an object to create a singleton method, => that method is only for that object

def obj.greet
end

ruby behind the curtain, creates a hidden singleton class where the method is stored

class << obj

def greet
end

end

the object of this class is obj, but this deosnt make obj a singleton object. (Note the class is singleton but not object)

greet is a singleton method ✓
Ruby creates a hidden singleton class #<Class:obj> to store it ✓
obj is not a "singleton object" ✗


FOr being a singleton object, its hard, the class must have only one object

so can we create a class with one object and call it singleton object ?? NO

because anyone can create  new obj from the class.

for being a singleton object, we must enforce that the class can have only one object

class Config
  @instance = nil

  def self.instance
    @instance ||= new  # only ever ONE instance created
  end

  private_class_method :new  # blocks anyone from calling Config.new
end

=end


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