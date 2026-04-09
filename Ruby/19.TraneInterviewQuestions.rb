#1. we have two classes, how can u access an attribute of first_class object inside the second class(pass the object of first clas to second class)


class A
  attr_reader :name

  def initialize(name)
    @name = name
  end

end

class B
  def initialize(object)
    @object = object
  end

  def class_a_obj_name
    @object.name
  end
end

obj_a = A.new('abc')
obj_b = B.new(obj_a)
puts obj_b.class_a_obj_name


#explain mvc and inheritance

# Queue data strucure(dequeue)

# bubble sort



