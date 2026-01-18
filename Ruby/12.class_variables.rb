class Person
  attr_accessor :name

  $global_variable = "Global"
  @@people_count = 0

  def initialize(name)
    @name = name
    capital_name = @name.capitalize #local variable => only inside the defined method and methods to which they are passed to
    @@people_count += 1
  end

  def self.number_of_instances
    @@people_count
  end

end

#instance variables act as the attributes of a class
# local variables are limited to each method, so they are mainly used to store data during calculations or other operations
# class variables can be used to count the number of instances created from the class

global_variable2 = "global2" #outside the class is global scope

person1 = Person.new("James")
person2 = Person.new("Connor")
person3 = Person.new("Trevor")

puts person1.name #instance variable
puts Person.number_of_instances #class variable => accessed through a class method
puts $global_variable #global variable defined inside
puts global_variable2 #global_variable defined in the global scope

# if we call a function inside another function, the inside function will have access to to the outer functions instance variable, params[:]..
# but not local variable, we have to pass it as an argument