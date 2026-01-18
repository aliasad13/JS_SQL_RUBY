# for i in 1..5
#   print i
# end

# 5.downto(1){|j| print j}
# puts

# for i in 1..5
#   j = 1
#   for j in j..i
#     print j
#   end
#   puts
# end
#
# for i in 1..5
#   j = 1
#   for j in j..i
#     print j
#   end
#   puts
# end

# the range operator cannot work in the opposite way, i.e descending order, so we have to use downto

#  while loop is more similar to other languages, I started programming in JAVA, then I learned JS, for loop is a bit different and we cannot give i = i + 2
# i = 0
# while(i <= 5)
#   j = 0
#   while(j <= i)
#     j += 1
#     print (j + 96).chr
#   end
#   i += 1
#   puts
# end


# i = 5
# while (i >= 0)
#   j = 0
#   while (j <= i)
#     if j == i
#       for j in j..5
#         print j
#       end
#     else
#       print " "
#     end
#     j += 1
#   end
#   i -= 1
#   puts
# end



# i = 5
# while (i>=1)
#   j = 1
#   while j <= i
#     print j
#     j += 1
#   end
#   puts
#   i -= 1
# end

# create fibonacci series

# 0 1 1 2 3 5 8 13 21

# current_number = 1
# prev_number = 0
# next_number = 0
#
# while(prev_number <= 21)
#   print prev_number.to_s + " "
#   next_number = prev_number + current_number
#   prev_number = current_number
#   current_number = next_number
# end

#
# i = 1
# while (i <= 5)
#   j = 1
#   while (j <= i) if we change i to 5, then we will get a rectangle
#     print j   #if we try to print j then we will get a triangle => 1 22 333 4444 55555
#     j += 1
#   end
#   i+=1
#   print"\n"
# end

# i = 5
# while (i >= 1)
#   j = 1
#   while (j <= i)
#     print j
#     j += 1
#   end
#   i-=1
#   print"\n"
# end

# i = 5
# while (i >= 1)
#   j = 1
#   while (j <= i)
#     if j == i
#       k = j
#       while k <= 5
#         print k
#         k += 1
#       end
#     else
#       print ' '
#     end
#     j += 1
#   end
#   i-=1
#   puts
# end


# rectangle
# i = 5
# while (i >= 1)
#   j = 1
#   while (j <= 5)
#     print j
#     j += 1
#   end
#   i-=1
#   print"\n"
# end
# j prints the 12345, i loop is used to do this 5 times. the same can be done using 5.times do

# 5.times do
#   j = 1
#   while (j <= 5)
#     print j
#     j += 1
#   end
#   print"\n"
# end


# 1 1 2 3 5 8 13 21

current_number = 1
prev_number = 1

while (prev_number <= 21)
  print ("#{prev_number} ")

  next_number = current_number + prev_number
  prev_number = current_number
  current_number = next_number
end







###################################################################################

