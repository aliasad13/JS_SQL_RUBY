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

# current_number = 1
# prev_number = 1
#
# while (prev_number <= 21)
#   print ("#{prev_number} ")
#
#   next_number = current_number + prev_number
#   prev_number = current_number
#   current_number = next_number
# end

# i will be row number and j will be the column count
#if j and i starts as the same, i = 1 or j = 1, the pattern will look like something below, a normal right triangle
# if j and i starts in the extremes, the pattern will be the reversed triangle
# 54321
# 5432
# 543
# 54
# 5

# # =======================================================================================
# # 1
# # 12
# # 123
# # 1234
# # 12345
#
# i = 1
# while i <= 5
#   j = 1
#   while j <= i
#     print j.to_s + ' '
#     j += 1
#   end
#   puts
#   i += 1
# end
# print "\n" * 10
#
# # =======================================================================================
# #
# # 5
# # 54
# # 543
# # 5432
# # 54321
#
#
#
# i = 5
# while i >= 1
#   j = 5
#   while j >= i
#     print j.to_s + ' '
#     j-=1
#   end
#   puts
#   i-=1
# end
#
# print "\n" * 10
# # =======================================================================================
#
# # 54321
# # 5432
# # 543
# # 54
# # 5
#
#
# i = 1
# while i <= 5
#   j = 5
#   while j >= i
#
#     print j.to_s + ' '
#     j -= 1
#   end
#   puts
#   i += 1
# end
#
#
#
#
#
# print "\n" * 10
# # =======================================================================================
#
# # 12345
# # 1234
# # 123
# # 12
# # 1
#
# i = 5
# while i >= 1
#   j = 1
#   while j <= i
#     print j
#     j += 1
#   end
#   puts
#   i -= 1
# end
#
#
# print "\n" * 10
# ###################################################################################
#
# # asked for one interview
# # 5
# # 5 4
# # 5 4 3
# # 5 4 3 2
# # 5 4 3 2 1
# # 5 4 3 2
# # 5 4 3
# # 5 4
# # 5
#
# i = 5
# while i >= 1
#   j = 5
#   while j >= i
#     print j.to_s + ' '
#     j -= 1
#   end
#   puts
#   i -= 1
# end
#
# i = 2
# while i <= 5
#   j = 5
#   while j >= i
#     print j.to_s + ' '
#     j -= 1
#   end
#   puts
#   i += 1
# end
#
# print "\n" * 10
#
# # ========================================================================================================
#
# #0 1 1 2 3 5 8 13 21
# current_number = 1
# previous_number = 0
# output = []
#
# while previous_number <= 21
#   output.push previous_number
#   next_number = current_number + previous_number
#
#   previous_number = current_number
#   current_number = next_number
# end
#
# puts output.join(' ').inspect
#
#
#

# array = [1,1,2,2,2,4,3,5,5,5,5,5,6,7]
#
# hash = Hash.new(0)
# array.each do |value|
#   hash[value] += 1
# end
# puts hash.inspect


i = 5
while i > 1
  j = 1
  while j < i
    print j
    j += 1
  end
  i-=1
  puts
end