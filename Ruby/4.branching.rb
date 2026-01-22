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
def name_and_age_checker2(age)
  case age
  when 51..Float::INFINITY then puts 'old aged'
  when 35..50 then puts 'middle aged'
  when 18..35 then puts 'adult'
  when 0..17 then puts 'teen'
  else
    puts "unknown"
  end
end
name_and_age_checker2(52)

# a = nil
# b = false
# c = 20
# d = ""
# puts !!a
# puts !!b
# # c.present? # WONT WORK UNLESS RAILS, BUT CAN INSTALL ACTIVE RECORD GEM
# puts !!d