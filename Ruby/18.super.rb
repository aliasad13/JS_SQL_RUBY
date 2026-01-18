require 'date'

class Upper
  def hello(name)
    "hello #{name}"
  end
end

class Lower < Upper
  def hello(name)
    super #passes all the arguments to same method in super class, super(a, b) => passes only a and b, super() passes nothing
  end
end

  obj = Lower.new
  puts obj.hello("James")

class User
  def initialize(first_name, last_name)
    @first_name = first_name + " - User"
    @last_name = last_name + " - User"
  end

  def full_name
    @first_name + " " + @last_name
  end

  def age(year_of_birth)
    Date.today.year - year_of_birth
  end

  def calling_private
    private_method
  end

  def calling_protected
    protected_method
  end

  def calling_private_with_argument object
    object.private_method
  end

  def calling_protected_with_argument object
    object.protected_method
  end

  private

  def private_method
    "Im private in User"
  end

  def private_from_parent
    "Im private from parent"
  end

  protected

  def protected_method
    "Im protected in User"
  end
end

user = User.new('Enzo', 'Fernandez')
puts user.calling_private
# puts user.calling_private_with_argument(user)
puts user.calling_protected_with_argument(user)

class Employee < User

  def initialize(first_name, last_name)
    super
    @first_name = first_name + " - Employee"
  end

  def first_name_in_child
    @first_name
  end

  def full_name
    super
  end

  def age(year_of_birth)
    super
  end

  def calling_private_of_parent
    private_from_parent
  end

  private

  def private_method
    "Im private in Employee"
  end

  protected

  def protected_method
    "Im protected in Employee"
  end

end

employee = Employee.new("james", "Reece")
puts employee.first_name_in_child
puts employee.full_name
puts employee.age(2002)
puts employee.calling_private_of_parent