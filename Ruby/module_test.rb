# In Ruby, the file name and class or module name do not have to be the same, but it is a common convention
# to name the file in a way that reflects the class or module it contains

require 'bcrypt' #require is written outside
# require 'byebug'
module ModuleTest

  # a module is a tool kit for a class that can be called using include
  users = [
    { username: "mashrur", password: "password1" },
    { username: "jack", password: "password2" },
    { username: "arya", password: "password3" },
    { username: "jonshow", password: "password4" },
    { username: "heisenberg", password: "password5" }
  ]

  def create_hash_digest(password)
    BCrypt::Password.create(password)
  end

  # def verify_hash_digest(password)
  #   BCrypt::Password.new(password)
  # end

  def create_secure_users(list_of_users) # creating the same array with hashed passwords
    list_of_users.each { |user| user[:password] = create_hash_digest(user[:password]) }
    list_of_users
  end

  def full_name_module_instance
    first_name + " " + last_name
  end

  # class << self
  #   def full_name_module(first_name, last_name)
  #     first_name + " " + last_name
  #   end
  # end


  # hashed_users = create_secure_users(users)
  #at first I put create_secure_users(users) here and used the same one more in the argument authenticate_user("arya", "password3", create_secure_users(users))
  # but the password was not getting validated because I was using Bcrypt::Password.create 2 times and each time a new hashed password will be created, so store it into a variable


  def authenticate_user(username, password, list_of_users)
    list_of_users.each do |user|
      if user[:username] == username #finding the user with the passed username
        # Byebug::byebug
        if user[:password] == password #user[:password] is a string {:username=>"arya", :password=>"$2a$12$vWwiTerkXkDifgNOWEP3G.HmTFJksPhTZYO9jSnmEqfhG2PTKCtkm"}
          puts "User authenticated"
          puts user
        else
          puts "incorrect password"
        end
      end
    end
  end

end

# authenticate_user("arya", "password3", hashed_users)
# puts
# authenticate_user("jack", "password", hashed_users)

