# Problem statement
# You are given an array ‘sum’ which is the prefix sum of an array of coins ‘C’ where ‘C[i]’ is ‘1’ if the coin is real, or ‘0’ if the coin is fake. There is exactly one fake coin in the array.
#
#   Return the index of the fake coin. Assume the array to be 0-indexed.
#
#     For Example:
#
#   ‘sum’ = {1,1,2,3}
# Index of the fake coin is 1.
#   For the given ‘sum’, ‘C’ will be {1, 0, 1, 1}. Thus the index of the fake coin is 1.

require 'byebug'
def fake_coin(sum)

  result_array = [sum[0]]
  (0..sum.length - 2).each do |index|
    result_array << sum[index + 1] - sum[index]
  end
  result_array.index(0)
end

sum = [1,2,3,4,4]
puts fake_coin(sum)
# c = [1,0,1,1]