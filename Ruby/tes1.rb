# row no is i
# if its like 5, 54,543, then i will start as 5, the first row is row 5
# if its 1,12,123, the first row is row 1
# each digit is j

# when starting, i is whatever is at the end of row 1
# j is whatever we have at the start of row 1
# while i <= or >= x, x is whatever is at the end most, in the beow pattern 5
# #patterns
# # 1
# # 12
# # 123
# # 1234
# # 12345

i = 1
while i <= 5
  j = 1
  while (j<=i)

    print j
    j += 1
  end
  puts
  i += 1
end

# 12345
# 1234
# 123
# 12
# 1

i = 5

while i >= 1
  j = 1
  while j <= i
    print j
    j += 1
  end
  i -= 1
  puts
end

# 5
# 54
# 543
# 5432
# 54321

i = 5

while i >= 1
  j = 5

  while j >= i
    print j
    j -= 1
  end
  puts
  i -= 1
end

# 54321
# 5432
# 543
# 54
# 5

i = 2

while i <= 5
  j = 5
  while j >= i
    print j
    j -= 1
  end
  puts
  i += 1
end



# 12345
#  2345
#   345
#    45
#     5

i = 1
while i <= 5
  j = 1
  while j <= i
    if i == j
      k = j
      while k <= 5
        print k
        k += 1
      end
    else
      print ' '
    end
    j += 1
  end
  puts
  i += 1
end



#
#     1
#    21
#   321
#  4321
# 54321
i = 1
while i <= 5
  j = 5
  while j >= i
    if j == i
      l = j

      while l >= 1
        print l
        l -= 1
      end
    else
      print " "
    end
    j -= 1
  end
  puts
  i += 1
end