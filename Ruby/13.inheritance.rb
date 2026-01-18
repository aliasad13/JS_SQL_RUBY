class Upper
  def initialize(firstname, lastname)
    @firstname = firstname + " upper"
    @lastname = lastname + " upper"
    puts "#{firstname} - #{lastname}"
  end

  def fullname
    @firstname + " " + @lastname + " - " + "Upper"
  end

  def hello
    "Hello "
  end

end

class Lower < Upper
  def initialize(firstname, lastname)
    super #calls the initialize method of Upper, now upper and lower are sharing the same initialize, we cannot add any more parameters. if we do not call super, this class can have its own initialize and can have any no. of args
  @firstname = firstname + " lower" #if we give this first_name here, it will override the first name in Upper, else it will take the one from super class.
    # @lastname = lastname + "lower"
  end

  # def initialize(name, age) # without super
  #   @name = name
  #   @age = age
  # end

  def fullname
    super #looks for another methods with same name in Upper
  end

  def age_and_name
    hello + " " + fullname #fetching a method from Upper easily, first it looks for the method here, if noe found goes to upper.
    # In JS u have to mention super.method name to fetch a method from parent
  end

  def first_name_in_lower
    @firstname
  end

  def last_name_in_lower
    @lastname
    #since I dont give @lastname in Lower's initialize it will take the uppers @last_name as we have 'super' in initialize
  end

  def nothing; end

end

lower1 = Lower.new('a', 'b')
puts lower1.fullname #alower bupper - Upper => since we have only @firstname in lower, it will override @firstname from lower, and take @lastname from upper
puts lower1.age_and_name
puts lower1.first_name_in_lower
puts lower1.last_name_in_lower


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

class ABC < Upper; end


