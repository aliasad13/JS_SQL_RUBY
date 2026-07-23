#01. we have two classes, how can u access an attribute of first_class object inside the second class(pass the object of first clas to second class)


class A

  def initialize(name)
    @name = name
  end

  def name
    @name
  end

end

a = A.new('a_1')

class B
  attr_reader :object
  def initialize(object)
    @object = object
  end

  def object_name
    @object.inspect
  end
end


b = B.new(a)
puts b.object_name
puts b.inspect
puts b.object.inspect
puts b.object.name



