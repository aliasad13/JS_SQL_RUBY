#1. we have two classes, how can u access an attribute of first_class object inside the second class(pass the object of first clas to second class)


class Upper
  attr_accessor :first_name
  def initialize(first_name)
    @first_name = first_name
  end

  def hello(name)
    "hello #{name}"
  end

end

upper_object = Upper.new('first_name_upper')



class Lower
  attr_accessor :upper_obj
  def initialize(upper_obj)
    @upper_obj = upper_obj
  end

  def upper_obj
    @upper_obj.first_name
  end

end

lower_obj = Lower.new(upper_object)
puts lower_obj.upper_obj

#explain mvc and inheritance

# Queue data strucure(dequeue)

# bubble sort



