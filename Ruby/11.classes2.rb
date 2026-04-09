=begin
require and require_relative

require: we use require with something like require 'set' or require 'json' or require 'date' or require 'sidekiq', 'logger'
we can see that these are not the librabries that we created, these are part of ruby's standard library that comes built in
with ruby or the ones we installed as gems using bundle install

so when we use require, we are actually looking into ruby's standard libraries. This is called the $LOAD_PATH.
so, require searches the load path for the library. which shows us path to the ruby's std libraries like below

 "/home/aliasad/.rbenv/versions/3.4.5/lib/ruby/gems/3.4.0/gems/psych-5.3.1/lib",
 "/home/aliasad/.rbenv/versions/3.4.5/lib/ruby/gems/3.4.0/extensions/x86_64-linux/3.4.0/psych-5.3.1",
 "/home/aliasad/.rbenv/versions/3.4.5/lib/ruby/gems/3.4.0/gems/rdoc-7.1.0/lib",
 "/home/aliasad/.rbenv/versions/3.4.5/lib/ruby/gems/3.4.0/gems/pp-0.6.3/lib",
 "/home/aliasad/.rbenv/versions/3.4.5/lib/ruby/gems/3.4.0/gems/rbs-3.8.0/lib",
 "/home/aliasad/.rbenv/versions/3.4.5/lib/ruby/gems/3.4.0/extensions/x86_64-linux/3.4.0/rbs-3.8.0",
 "/home/aliasad/.rbenv/versions/3.4.5/lib/ruby/gems/3.4.0/gems/repl_type_completor-0.1.9/lib",
 "/home/aliasad/.rbenv/versions/3.4.5/lib/ruby/gems/3.4.0/gems/json-2.18.0/lib",
 "/home/aliasad/.rbenv/versions/3.4.5/lib/ruby/gems/3.4.0/extensions/x86_64-linux/3.4.0/json-2.18.0",
 "/home/aliasad/.rbenv/versions/3.4.5/lib/ruby/gems/3.4.0/gems/logger-1.7.0/lib",

instead if loading with the entire file name, require gives us a simpler approach with require 'json', 'date', 'set', etc

require_relative: require_relative on the other hand is used to load some file we have created in our project
and we want it loaded in our current file.
This is done with respect to the current file we are in and thus require_relative (to this file)

eg: require_relative 'services/payments'


RUBY => CORE LIBRARY AND STANDARD LIBRARY

QN: why core and standard library distinction ?

ANS: core library consists of "What absolutely must exist for Ruby to function as a language?" and it's loaded with ruby on startup.

QN: but then why cant ruby load everything at once, like std library and core ?

ANS: because, the user might not require everything or anything in standard library.
Why load something that's not required and waste memory and increase start up time. let the user load as per demand

1. core librabry
  comes with ruby
  everthing that is in ruby's core library are auto loaded when ruby starts
  required for the basic functioning of ruby
  we dont have to require it seprarately
  eg: Object, Class, Module, String, FLoat, Array, Hash, Integer, Time, Struct, Enumerable, Comparable, Kernel, Exception

2. Standard Library
  comes with ruby
  must require
  not needed for the basic functioning of ruby
  eg: json, logger, set, ostruct, etc

3. gems
  libraries that are installed outside ruby by the user
  lives outside the ruby librabries
  must require
  eg: bcrypt, sidekiq, devise, aasm, cancancan, rails etc


SO why doesnt we use require or require relative in rails ?

ANS: Zeitwork, the auto loader in rails.

Zeitwork literally says "if it follows the naming convention of rails, I will load it for u"
eg: if we have a service class payment service in

app/service/payment_service.rb

class PaymentService
end

Zeitwork will auto load this and we can call it anywhere in the program like PaymentService.new and zeitwork will
map it to the app/service/payment_service.rb, no require, require_relative, etc

how Zeitwork does is..
1. when rails starts, in the application.rb, we have something like config.autoload_paths
   rails registers the directories like app/controllers, app/models, app/services, app/jobs, app/helpers, etc into autoload paths.
=> this tells zeitwork, if u find any uninitialized constants, look inside these files.
=> if not found it throws the error zeitwork error uninitialized constant
=> the zeitwork uninitalized constant happens in start up or during program running depending on config.eager_load
=> if config.eager_load is true, after the config.autoload loads the files like models, controllers, etc, Zeitwork maps them to the Constants
=> eg user.rb to User so that when user types User.some_method, rails knows what this means and where to look for
=> eager load is usually true in production where we need errors fast and not during run time. so the error is thrown as start up
=> in dev mode where the eagerload is false, this usually happens during run time



=end
require_relative 'module_test'
require 'bcrypt'
class Student
   #alweys use require and include inside the class, mostly as the first line
  #bcrypt is a gem that is mainly used to hash the passwords. It takes a password and converts into a hash, since the pattern to this strings
  # can be obtained by continuous tries called rainbow attacks, bcrypt always adds a piece of string which is completely random, called salt
  # this hashed password will never lose its original identity and will be equal to its original string.

  include ModuleTest

  attr_accessor :firstname, :lastname, :age, :username, :email, :password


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