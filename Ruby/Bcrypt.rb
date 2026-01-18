require 'bcrypt'

my_password = "password"
password1 = BCrypt::Password.create(my_password)
password2 = BCrypt::Password.create(my_password)
password3 = BCrypt::Password.create(my_password)

password4 = BCrypt::Password.create(my_password)
puts password4 #$2a$12$rmpIOjSbEddGjQk/kblAueBN4WPA54hBucAdJsdNDmVGeIX9LeqHm
password4 = BCrypt::Password.create(my_password)
puts password4 #$2a$12$qVIrKqIFZJKQhclr/K/V4u4.PJFSn6b1ZmVPnKIkgUOEh7KxZad6a

puts
puts
puts
puts
puts
puts
puts password1 #$2a$12$vmXRLBkOGE7vjNhsYU4thex9PCYuvm1/tHj8dkmU2UnSz5F3vyygS
puts password2 #$2a$12$I4QDV3JbTmnE0.YGiF1PlO8eRyHewrYEbg9Dw.gQaMvpVAB0D/Z.q
puts password3 #$2a$12$2ioM8awXbHO7qr8COP2SFeUq6.VvIXc/Hk95NvXIlp1.BGj68F7TC

# here password_1 is "password", password2 is also "password", but
puts
puts
puts password1.class # BCrypt::Password
puts password1 #$2a$12$vmXRLBkOGE7vjNhsYU4thex9PCYuvm1/tHj8dkmU2UnSz5F3vyygS
puts password1 #$2a$12$vmXRLBkOGE7vjNhsYU4thex9PCYuvm1/tHj8dkmU2UnSz5F3vyygS

#A note about calling variables and functions

#WHEN WE CREATE A variable and store a value in it eg: password3 = BCrypt::Password.create(my_password), and if we call
# that variable again somewhere we are not calling BCrypt::Password.create(my_password), rather just the value stored inside the variable when it was created
# but when we create a function
# def create_hash_digest(password)
#   BCrypt::Password.create(password)
# end
# and we call this function somewhere create_hash_digest(password), we are calling to create a new hashed password every time we call it
# so instead we store that function into a variable
# created_hash = create_hash_digest(password) and use this variable everywhere



puts
puts
puts password1 == password1 #false since the class is Bcrypt::password
puts password1.to_s == password1.to_s #true so convert it into,  string
puts password1.to_s == password2.to_s #false
puts password2.to_s == password3.to_s #false

# but
puts
puts
string = "password"
puts password1 == string #TRUE
puts password1 == 'password' #true
puts password2 == 'password' #true
puts password3 == 'password' #true

# the only way to get the password is by knowing the original password string itself
