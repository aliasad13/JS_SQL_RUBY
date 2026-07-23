#Struct

# struct is part of ruby's core library
# structs and ostructs are light weight classes that we can create on the go.
# we dont have to go trough the syntax and create the class, set attributes, attr_accessor,...
# if we use the struct.class, it will give Class
# the thing with struct is that we have to give the attributes while we define structs

Person = Struct.new(:name, :place) #=> we create a class on the go

person1 = Person.new('james', 'london')
puts person1.name
puts person1.place

# if we want we can define methods also on struct

Car = Struct.new(:brand, :year) do
  def car_name
    brand + " " + year
  end
end

fortuner = Car.new('toyota', '2010')
puts fortuner.car_name


# OpenStruct

# part of ruby's standard library, we need to require it
# open struct in ruby is similar to struct except that we dont have to provide the attributes initialization.
# Both Struct and Openstruct are classes in ruby
# When you create an OpenStruct object, you're creating an instance of this OpenStruct class,
# just like you would create an instance of any other class in Ruby.


# we need to require ostruct but not struct because Struct is part of Ruby’s core library, which means it’s always available without requiring an extra file
# OpenStruct is part of Ruby’s standard library, not the core. This means it’s a built-in library that comes packaged with Ruby but is not loaded automatically.

#another difference to note is that with, struct works exactly like classes, we need to create the class, give attributes, create objects,..

#with openstruct, we skip all these steps and create the object directly

require 'ostruct'

animal = OpenStruct.new #=> we create an object on the go
animal.type = "dog" # defining attributes on the go
animal.breed = 'lab'

puts animal


#With Struct, you’re essentially creating a new class "on the go," defining its attributes in one line. This avoids the boilerplate code
# typically required when defining a class with attributes and accessor methods. You then create objects (instances) of this Struct-based class:

#With OpenStruct, you’re creating an object directly from Open struct without predefining a class or attributes.
# This object can have attributes dynamically added, modified, or removed at any time.
#
#
# QN: if with structs we can easily create classes, objects, etc without the hassle of going throeugh def initialize, etc,
# why do we use classes intead of structs
#
# ANS: Struct doesnt provide us with many oop tools like inheritance, encapsulation, etc