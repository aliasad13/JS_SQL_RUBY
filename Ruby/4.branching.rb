# def name_and_age_checker(name, age)
#   if (name == "Amy" or name == "Jack") and age > 18
#     puts "welcome Amy"
#   elsif (name == "Christo" or name == "Connor") and age > 18
#     puts "welcome Christo"
#   else
#     puts "invalid entry"
#   end
# end
#
# def name_and_age_checker2(age)
#   case age
#   when age > 18
#     puts "Adult"
#   when age < 18
#     puts "Teen"
#   else
#     puts "unknown"
#   end
# end
# name_and_age_checker("Amy", 32)
# name_and_age_checker2(32)
#
# # the case statement is wrong because, case statemetn should use somthing like case name === "amy" or case age === 18, donot use if for >, <, ..

# a = nil
# b = false
# c = 20
# d = ""
# puts !!a
# puts !!b
# # c.present? # WONT WORK UNLESS RAILS, BUT CAN INSTALL ACTIVE RECORD GEM
# puts !!d