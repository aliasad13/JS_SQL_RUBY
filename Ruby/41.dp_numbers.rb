require 'benchmark'

# used to solve complex problems by breaking them down into similar subproblems that repeats themselves
# the results of the subproblems are stored in a hash(memo) or a table and is then used to solve the repeating sub problems
# without solving them again and again utilizing the fast lookup in a hash
# follows DRY approach, or donot solve the problem again and again
#
# DP => always CHOICE => choose at each stage => insert into bag or not
# 2. optimal solution => maximum profit

# def minimum_number_of_currencies(amount)
#   currencies = [2000, 500, 200, 100, 50, 20, 10, 5, 2, 1]
#   currency_array = currencies.reject{|currency| currency > amount}.sort{|a, b| b <=> a}
#
#   hash = Hash.new(0)
#   currency_array.each do |currency|
#     while amount >= currency
#       amount -= currency
#       hash[currency] += 1
#     end
#   end
#   hash
# end
#
# puts minimum_number_of_currencies(97)



def bar(n)
  return if n <= 1
  print n

  bar(n - 2)
end

"bar => #{bar(10).inspect}"

puts
#memo stores stuffs like, f(1) => 1, f(2) => 1, f(3) => 2
# as {1 => 1, 2 => 1, 3 => 2, 4 => 3}
# this way if we are looking at f(2) and the memo already has 2, then pick the value from the hash

def fib_no_memo(n)
  return 0 if n.zero?
  return 1 if n <= 2

  fib(n - 1) + fib(n - 2)
end

def fib(n, memo = {})
  return memo[n] if memo.key?(n)
  return 0 if n.zero?
  return 1 if n <= 2

  memo[n] = fib(n-1, memo) + fib(n-2, memo)
end

# memo[3] = fib(2) + fib(1) => 1 + 1

# array = []
#
# i = 0
# while i <= 10
#   array << fib(i)
#   i+=1
# end
# puts array

# bar(10) => bar(8) => bar(6) => bar(4) => bar(2) => bar(0)


#by only travelling right or down on a grid of dimensions x * y, how many ways can u travel from top left(x,y => the grid we re currently in) to 1,1 bottom  right
def grid_traveller(x,y, memo = {})
  key = x.to_s + ',' + y.to_s
  return 0 if x == 0 || y == 0 # => zero ways to move if there is no grid  # => base case means where will the journey end
  return 1 if x == 1 && y == 1 # when he reaches the last grid or if there is only one grid, he can only move one way. so one way
  return memo[key] if memo.key?(key)

  # grid_traveller(x - 1, y) + grid_traveller(x, y - 1) => Recursively move down (x-1) and right (y-1)
  memo[key] = grid_traveller(x - 1, y, memo) + grid_traveller(x, y - 1, memo)
end

# puts grid_traveller(3,3)

# grid_traveller(2,2) = grid_traveller(1,2) + grid_traveller(2,1)
#
#
# how can I reach the current grid.. or a grid x,y ??? from the grid right left to it or from the grid above it.. 2 ways
# ie from [x-1, y] or [x, y-1] so [x-1, y] + [x, y-1] => 2 ways





# write a method that takes in a target_sum and array of numbers as arguments. the method should return of a boolean value
# indicating whether or not we can generate the target_sum using the numbers from the array
#
# u may use an array element as many times as needed. U may assume all inputs are non negative
#
# REMEMBER: the keys in memo will always be the node of the recursion tree or the grid, here the nodes are target sum



def can_sum?(target_sum, array, memo = {})
  # always visualise whats happening in the tree
  return true if target_sum.zero?
  return false if target_sum.negative?
  return memo[target_sum] if memo.keys?(target_sum)

   #each node is the target sum we get after subtracting

  array.each do |number| #=
    balance = target_sum - number  # we subtract each element from the target sum and in the next level,  balance we get is passed as the target sum. this way, if we get zero any where in the tree, its a positive case
    result = can_sum?(balance, array, memo)
    if result #only 3 results are possible, if zero => true, if negative => false, if some balance => subtract result again with next number in each loop
      memo[balance] =  true
      return true
    end
  end

  memo[target_sum] = false
  false
end

array = [7, 14]
target_sum = 300
















# time = Benchmark.measure do
# can_sum?(target_sum, array)
# end
#
# puts time

#find the subset that gives the sum rather than just giving true or false

def how_sum(target_sum, array)
  return [] if target_sum.zero?
  return nil if target_sum.negative?

  array.each do |number|
    balance = target_sum - number
    result = how_sum(balance, array) #only 3 results are possible, if target_sum = 0, return [] or combination array. if negative, return nil and if positive, subtract again with next no in loop till the balance negative or zero
    unless result.nil?
      combination = result + [number]
      return combination
    end
  end

  nil
end

array1 = [5,4,3,7]
target_sum1 = 7
# puts how_sum(target_sum1, array1)


def how_sum_memoised(target_sum, array, memo = {})
  return [] if target_sum.zero?
  return nil if target_sum.negative?
  return memo[target_sum] if memo.key?(target_sum)


  array.each do |number|
    balance = target_sum - number
    result = how_sum_memoised(balance, array, memo)
    unless result.nil?
      combination = result + [number]
      memo[balance] = combination
      return combination
    end
  end

  memo[target_sum] = nil
  nil
end

array2 = [5,4,3,7]
target_sum2 = 7
# puts how_sum_memoised(target_sum2, array2)
# puts how_sum_memoised(target_sum2, array2).inspect

=begin
array.each do |number|
  balance = target_sum - number
  result = how_sum_memoised(balance, array, memo)
  unless result.nil?
    combination = result.push(number)
    memo[target_sum] = combination
    return combination
  end
end


lets take 5 first.

1. balance = 7 - 5 = 2
    result = how_sum_memoised(2, array, memo)
    now the program goes through the same process once again with 2 as target sum and [5, 4, 3, 7] as array

    all are GREATER THAN 2, so result is negative and returns nil

    because of this we go onto next element 4
2. 4

 balance = 7 - 4 = 3

result = how_sum_memoised(3, array, memo)
now the target sum is 3 => array is [5, 4, 3, 7].
1. 3 - 5 => -ve, balance pushed as target sum => next level returns nil
2. 3 - 4 => -ve, balance pushed as target sum => next level returns nil
3. 3 - 3 => 0 => balance pushed as target sum, next level returns [] => result is [] =>  not nil, to it 3 is pushed and  returned back => result is [3] => to this 4 is pushed and returned back => [3,4]

the return of [3,4] exits the program with [3,4] rather than continuing
=end



#give the shortest combination that gives the target sum
# [1,2,5]
def best_sum(target_sum, array)
  return [] if target_sum.zero?
  return nil if target_sum.negative?

  shortest_combination = nil
  array.each do |number|
    balance = target_sum - number #=> 6 => 2,3,3 or 2,2,2,2
    result = best_sum(balance, array) #first no = 1, [1,1] => not nil => S_C = 1,1. next number = 2, best sum returns [2], shortest comination changes, goes to next no, 5 => negative, nil, no comparison

    # without return, this will go through all nodes of the recursion tree.
    unless result.nil?  #whenever the target sum touches zero, ie whenever an array(empty or with values is returned), compare the combination with shortest combination
      combination = result + [number]
      if shortest_combination.nil? || combination.length < shortest_combination.length
        shortest_combination = combination
      end
    end
  end

  return shortest_combination
end

# best_sum(target_sum, array)

target_sum = 8
array = [2,3,5]


# coin denomination prodblem => dynamic programming

# Input:
# coins = [1, 3, 4]
# amount = 6
#
# greedy => 4 + 1 + 1
# dp => 3 + 3


# we need the most efficient way to reach 11 with the given array


def best_coin(target_sum, coin_array, memo = {})
  return memo[target_sum] if memo.key?(target_sum)
  return []  if target_sum.zero?
  return nil if target_sum.negative?

  smallest_combination = nil

  coin_array.each do |coin|
    balance = target_sum - coin
    result = best_coin(balance, coin_array, memo)

    unless result.nil?
      combination = result + [coin]
      if smallest_combination.nil? || combination.length < smallest_combination.length
        smallest_combination = combination
      end
    end
  end

  memo[target_sum] = smallest_combination
  smallest_combination
end

coins = [2000, 500, 100, 50, 20, 10, 5, 2, 1]
amount = 97

p best_coin(amount, coins)
# => [3, 3]



# the ultimate aim of a knapsack method is to find the maximum value/profit/price we can carry in the bag within the given weight limit
# so we have to finally return the value of each item
# at each node, a recursion happens and creates 2 different nodes skip and take. choose the node with max values from this
# (goes through the left most first, come back one set, goes to right, comes back one step, goes to right)

# 0 - 1 => either we take it completely or not => no fraction
# capacity => maximum capacity the bag/knapsack can take

def knapsack_0_1_dp(weights_array, values_array, capacity, index)

  return 0 if capacity < 0 || index < 0   # return value 0, # profit is zero in base conditions
  if weights_array[index] > capacity #skip and go to next item in array and find its value
    return knapsack_0_1_dp(weights_array, values_array, capacity, index - 1)
  end

  skip = knapsack_0_1_dp(weights_array, values_array, capacity, index - 1)
  take = values_array[index] + knapsack_0_1_dp(weights_array, values_array, capacity - weights_array[index], index - 1) #take the value of index into the bag and reduce the capacity if the bag

  [skip, take].max #take the one that gives the maximum value

end

def knapsack_0_1_dp_memoized(weights_array, values_array, capacity, index, memo = {})

  key = [index, capacity] # each node
  return 0 if capacity < 0 || index < 0

  if weights_array[index] > capacity #skip and go to next item in array and find its value
    memo[key] = knapsack_0_1_dp_memoized(weights_array, values_array, capacity, index - 1, memo) # memo will store the value at each node as the value
    return memo[key]
  end

  skip = knapsack_0_1_dp_memoized(weights_array, values_array, capacity, index - 1, memo)
  take = values_array[index] + knapsack_0_1_dp_memoized(weights_array, values_array, capacity - weights_array[index], index - 1, memo) #take the value of index into the bag and reduce the capacity if the bag
  # values_array[index] mean, the profit from current index + profit from the next one

  memo[key] = [skip, take].max #take the node that gives the maximum value

end


def knapsack_0_1_dp_explained(weights_array, values_array, capacity, index, level = 0)
  indent = "  " * level
  puts "#{indent}👉 Enter: index=#{index}, capacity=#{capacity}"

  # Base case
  if capacity < 0 || index < 0
    puts "#{indent}🛑 Base case reached → return 0"
    return 0
  end

  # If item too heavy, we MUST skip
  if weights_array[index] > capacity
    puts "#{indent}⚖️ Item too heavy (weight=#{weights_array[index]}), SKIP"
    result = knapsack_0_1_dp_explained(weights_array, values_array, capacity, index - 1, level + 1)
    puts "#{indent}⬅️ Returning #{result} after forced SKIP"
    return result
  end

  # Option 1: Skip item
  puts "#{indent}❌ Trying SKIP item #{index}"
  skip = knapsack_0_1_dp_explained(weights_array, values_array, capacity, index - 1, level + 1)

  # Option 2: Take item
  puts "#{indent}✅ Trying TAKE item #{index} (value=#{values_array[index]}, weight=#{weights_array[index]})"
  take = values_array[index] +
         knapsack_0_1_dp_explained(weights_array, values_array, capacity - weights_array[index], index - 1, level + 1)

  best = [skip, take].max
  puts "#{indent}⭐ Best at index=#{index}, capacity=#{capacity} → max(#{skip}, #{take}) = #{best}"

  best
end

weights = [10, 20, 30, 60]
values  = [60, 100, 120, 180]
capacity = 50

puts "\n🎯 Final Answer: #{knapsack_0_1_dp_explained(weights, values, capacity, weights.length - 1)}"







