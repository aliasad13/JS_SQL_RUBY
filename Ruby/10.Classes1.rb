class Student
  # anything in the class marked by @variable_name(instance variable) is an attribute of that class
  # @first_name, @last_name are the different attributes of the object created from this class
  # there should be a way to read and write them
  # below we have setter and getter methods written to read and write them
  # but creating getter and setter methods for each attribute becomes a headache for us
  # this rails introduced attr_accessor to make a attribute readable and writable just using obj_name.attribute_name,
  # eg: student1.firstname =  for writing and student1.firstname for reading
  # in rails attr accessor is in built for tables and their records
  def first_name_setter(first_name)
    @first_name = first_name
  end

  def first_name_getter
    @first_name
  end

  def last_name_setter(last_name)
    @last_name = last_name
  end

  def last_name_getter
    @last_name
  end

end

student1 = Student.new
student1.first_name_setter("Alias")
student1.last_name_setter("Koljs")
puts student1.first_name_getter + " " + student1.last_name_getter

student2 = Student.new
student2.first_name_setter("student2")
student2.last_name_setter("student")
puts student2.first_name_getter + " " + student2.last_name_getter


