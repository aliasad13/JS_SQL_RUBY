# Methods are public by default in Ruby, so if you don’t specify public or private, your methods will be public

# private methods are just that: they’re private to the class where they are defined
# you can only call these methods from other code inside the class
# Another way to say this is that the private method cannot be called with an explicit receiver directly or indirectly(using another ).  eg: object.method, object is the receiver of the method.
#same is the case for protected classes. Protected classes cannot also be called with an

class Dog

  def initialize(name, breed)
    @name = name; @breed = breed # ; => execute, line end execute.
  end

  # in ruby code execution happen at line ends and ;
  # @abc = abc => line end => execute
  # @cde = cde => line end => execute
  # @abc = abc; @cde = cde -> ; => execute and line end => execute

  public #no need to mention public

  def bark
    puts "Woof!"
  end

  def dog_info
    puts "#{@name} - #{@breed} - #{id}"
  end


  private

  def id #once u make this a class method using self.id, it can no longer be private
    @id_number = 12345
  end

end

lab = Dog.new('Eva', 'lab')
lab.bark #Woof!
lab.dog_info #Eva - lab - 12345 you can only call these methods using public means. here we used public method dog info to fetch this info
puts lab.id #private method `id' called for #<Dog:0x0000559057cd01d0>