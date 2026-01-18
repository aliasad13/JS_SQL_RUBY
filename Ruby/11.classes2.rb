
#step1
# @first_name, @first_name, @age, @username, @email are the different attributes of the object created from this class, like the columns in a table
# @password is also another attribute even though its defined outside initialize
# whenever a new object is created using Student.new, the initialize method runs first and it initializes all the mentioned attributes
# all the parameters of initialize method must be provided when object is created

# step 2
# earlier we had to create methods with arguments to fetch and update attributes, object.first_name_setter('james'), but now we have attr_accessor
# creating attr_accessor or attr_reader(student.first_name and no student.first_name = 'abc' ) or attr_writer(only student.first_name =)
# by giving attr_accessor :firstname, :lastname, :age, :username, :email, we are saying that
# these attributes can be read(student.first_name) and written(student.first_name = 'something')

# in rails, the columns in table have built in attr accessors, we dont need to mention attr accessors to view or update them. student.user_id, student.id


#to simply use a module in a file or in console, like math or date or hirb, we can just require it, but if the module methods need to be used in a class, then it must be included or extended
require_relative 'module_test'
require 'bcrypt'
class Student
   #alweys use require and include inside the class, mostly as the first line
  #bcrypt is a gem that is mainly used to hash the passwords. It takes a password and converts into a hash, since the pattern to this strings
  # can be obtained by continuous tries called rainbow attacks, bcrypt always adds a piece of string which is completely random, called salt
  # this hashed password will never lose its original identity and will be equal to its original string.

  include ModuleTest

  attr_accessor :firstname, :lastname, :age, :username, :email, :password #just to make let rails know we are giving read and write access to the below mentioned attributes using obj.attribute


  def initialize(firstname='', lastname='', age=nil, username='', email='')
    @firstname = firstname
    @lastname = lastname
    @age = age
    @username = username
    @email = email
  end

  def set_password(password)
    @password = password
  end

  def hashed_password
    BCrypt::Password.create(@password) #coming properly in terminal, go to folder /ReactNativeProjects/test/JS TEST/Ruby and type ruby <filename> => ruby Ruby
  end

end

james = Student.new('James', 'Reece', 24, 'rj123', 'rj@gbm.com')
james.password = "rj@123"

connor = Student.new()
connor.firstname = "Connor"
connor.username = "Connor__13"
connor.password = "password"

# puts connor.create_hash_digest(connor.password)
#ITS IMPORTANT TO NOTE THAT BY INCLUDING THE MODULE MODULE_TEST IN THE STUDENT CLASS, ALL THE METHODS DEFINED
# INSIDE MODULE TEST BECOMES INSTANCE METHODS OF STUDENT UNLESS THEY ARE DEFINED BY SELF.METHOD_NAME (CLASS METHOD)
# AND THEY CAN BE CALLED INSIDE THE STUDENT CLASS LIKE CALLING INSTANCE METHODS

#BUT IF THEY WERE DEFINED AS CLASS METHODS def self.create_hash_digest(password), THEY HERE, WE CAN CALL
# ModuleTest.create_hash_digest(connor.password)


# puts "username = #{connor.username}"
# puts "password = #{connor.password}"
# puts "Hashed password = #{connor.hashed_password}"
# puts "password == Hashed password: #{connor.hashed_password == connor.password}"



# puts "username = #{james.username}"
# puts "password = #{james.password}"

password1 = Bcrypt::Password.create("password")
puts password1