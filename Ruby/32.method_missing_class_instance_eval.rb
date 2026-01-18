class DynamicPerson
  attr_accessor :name
  def initialize(name)
    @name = name
  end

  private
  def method_missing(method_name, *args)
    "method #{method_name} was found missing ... #{args}"
  end

  def respond_to_missing?(method_name, include_private = false)
    method_name.to_s || super
  end

  def method_private
    "Im a private method"
  end
end

person1 = DynamicPerson.new('james')
puts person1.hello('greet', [1,23,4,7])
#######################################################################################################################

#class eval

DynamicPerson.class_eval do
  def address
    "no address"
  end
end

class DynamicClass

end

DynamicClass.class_eval do
  def dynamically_created_method_using_class_eval
    "hello"
  end

  def method_missing(method_name, args)
    puts "#{method_name} not found"
  end
end

dc_object = DynamicClass.new
dc_object.instance_eval do #any number of singleton methods
  def singleton_method_for_dc_object
  end
end
puts person1.address

dc_object.define_singleton_method(:real_singleton_method) do #just one singleton method
  "hello"
end
########################################################################################################################

#instance_eval

#adds a singleton method
person1.instance_eval do
  def age
    "age of person1 is 22"
  end
end

puts person1.age


puts person1.method_private
person1.instance_eval do
   puts method_private
end

########################################################################################################################

#define_singleton_method(same as instance_eval, but cannot call private methods)

person1.define_singleton_method(:singleton) do
  "Im a dynamically created singleton method"
end

puts person1.singleton

########################################################################################################################

#respond_to

puts person1.respond_to?(:water)


#######################################################################################################################

puts
puts DynamicPerson.ancestors
