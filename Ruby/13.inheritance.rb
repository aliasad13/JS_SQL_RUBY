class Super

  def initialize(first_name, last_name)
    @first_name = first_name
    @last_name = last_name
  end

  def full_name
    "#{@first_name} #{@last_name}"
  end

  def full_name_2
    "#{@first_name} #{@last_name} - Super"
  end

  def bio(age, place)
    "Hi, my name is #{full_name}, #{age.to_s} years old from #{place}"
  end

  def self.singleton_check # for a class, All class methods are the class's singleton methods
    "yooo"
  end

end

class Sub < Super
  # def initialize(first_name, last_name) #when u want the child to be exactly initialised like the parent
  #   super                                # adding super here is like repcaing super with @first_name = first_name
  #                                                                                        @last_name = last_name
  # end
  #
  # def initialize(first_name, last_name) #when u want the child to be initialised like the parent with a few additions
  #   super
  #   @first_name = first_name + " low"
  # end
  #
  def initialize(first_name, last_name, middle_name) #when u want the child to be completely different initialised
    # this is where the object to this class is initialized.
    # the instance variables in the initialize will act as the attributes of the object
    @first_name = first_name
    @last_name = last_name
    @middle_name = middle_name
  end

  def full_name_2
    "#{@first_name} #{@last_name} - #{@middle_name} Lower"
  end

  def something
    full_name #picks up full name from upper class if not found in lower class
  end

  # def full_name
  #   super + " lower"
  # end

  def bio(age, place)
    super # => same as super(age, place), passes all arguments
    # super() => passes no arguments. causes argument error
  rescue => e
    puts "error => #{e}"
    puts "error backtrace => #{e.backtrace}"
    puts "error full_message => #{e.full_message}"
  end
end

super_object = Super.new('super', 'super')
sub_object = Sub.new('sub', 'sub', 'sub')

puts super_object.full_name
puts super_object.full_name_2
puts "=====>something #{sub_object.something}"
puts "=====> #{sub_object.full_name}"
puts sub_object.full_name_2
puts sub_object.bio('18', 'Orlando')

#if we call a method on a child, first it will look in child class, if not present it will look in parent class

def Sub.singleton_method # => another way of creating class methods or singleton methods of class
  "new method"
end


puts "Super.singleton_methods => #{Super.singleton_methods.inspect}" # => singleton_check
puts "Sub.singleton_methods => #{Sub.singleton_methods}" # =>
puts Super.singleton_check # => since classes are also objects, the class methods are singleton methods
                            # => classes become singleton objects



# in ruby, not just the instance methods are inherited, the class methods are also inherited.
#
# if a class method on parent is lets say is parent_class_method,
# we can use the same with child using Child.parent_class_method
# But the inheritance of class methods happens through singleton class hierarchy. That is
# child.singleton_class < parent.singleton_class
# that is the singleton methods of parent class is available for child class also

# what's a singleton object and a singleton' class
# a singleton object

def sub_object.costume
  "red cape"
end

puts "costume => #{sub_object.costume}" # => singleton object => A singleton object is an object that has its own method(any object wih its on method is a single ton object => classes also)
puts "Sub.ancestors => #{Sub.ancestors}"
# puts super_object.costume => undefined method
# so what happened here is when we created singleton object super_object.costume,
# ruby secretly creates a class just for the object super_object and the method is stored inside it, this is called a singleton class
# Method lookup becomes: super_object → super_object’s singleton class → Dog → Object → Kernel → BasicObject
#
# a singleton class is a secret class that ruby creates to store the singleton methods of a singleton object
puts "singleton_class => #{sub_object.singleton_class}"



# class methods or singleton methods of the class

#since class is also an object of Class, and the class has class methods,
# the class methods are singleton methods of the class and classes are singleton objects


#MULTIPLE INHERITANCE IN RUBY

# =>  if you want to end a Ruby statement without going to a new line, you can just type a semicolon
#  class Dragon
#  end
# can be written as
# class Dragon; end

# class Dragon < Upper; end
# class Dragon < Lower; end
# #superclass mismatch for class Dragon (TypeError)

# any given ruby class can have one super class. some languages allow more than one parent which is a model called multiple inheritance.
#  This can get really ugly really fast, which is why Ruby disallows it, which is why Ruby disallows it
#However, there are instances where you want to incorporate data or behavior from several classes into a single class,
# and Ruby allows this through the use of mixins

# class ABC < Upper; end


