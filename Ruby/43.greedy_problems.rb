# 1

# assign cookies



# Each child can get at most one cookie
#
# A child is satisfied only if the cookie size is greater than or equal to their greed factor
#
# Each cookie can be given to only one child


# step 1 => sort the cookies and greed

cookies = [1,1,2,2,3,4]
greed = [1,3,3,4,5]

def assign_cookies(greed, cookies)
  cookies.sort!
  greed.sort!

  cookie_index = 0
  child_index = 0
  satisfied = []

  while child_index < greed.length && cookie_index < cookies.length
    if cookies[cookie_index] >= greed[child_index]
      satisfied.push(greed[child_index])
      child_index += 1 #child is moved onto next only if the current child is satisfied. we move the current cookie until the current child is satisfied as both are sorted
    end
    cookie_index += 1
  end
  satisfied
end

puts assign_cookies(greed, cookies)

#Lemonade Change — Problem Statement
#
# You are selling lemonade for $5 per cup.
#
# Customers line up to buy lemonade and pay with one of these bills:
#
# 5, 10, or 20 dollars
#
#
# you must provide correct change for each customer in order.
#
# 📌 Rules
#
# You start with no money
#
# Each lemonade costs $5
#
# You must return the correct change immediately
#
# If at any point you cannot provide change, return false
#
# Otherwise, return true


#Input: [5,5,5,10,20] => true
# Input: [5,5,10,10,20] => false

def lemonade_change(bills)
  five_bill_count = 0
  ten_bill_count = 0
  bills.each do |bill|
    if bill == 5
      five_bill_count += 1
    elsif bill == 10
      return false if five_bill_count == 0
      ten_bill_count += 1
      five_bill_count -= 1
    elsif bill == 20
      if five_bill_count > 0 && ten_bill_count > 0
        ten_bill_count -= 1
        five_bill_count -= 1
      elsif five_bill_count >= 3
        five_bill_count -= 3
      else
        return false
      end

    end
  end

  true
end

puts lemonade_change([5,5,5,10,20])
puts lemonade_change([5,5,10,10,20])


#shortest job first => smallest scheduling time processes first


# burst_times = [4, 3, 7, 1, 2] #time taken for each processes

=begin
p1 = 4, p2 - 3, p3 = 7, p4 = 1, p5 = 2

p4 first => runs from 0 to 1 => p4 takes 1s
p5 second => runs from 1 to 3 => p5 alone takes 2s
p2 third => runs from 3 to 6 => p2 alone takes 3s
p1 fourth => runs from 6 to 10 => p1 alone takes 4s
p3 fifth => runs from 10 to 17 => p1 takes 7s

waiting time for starting
p4 -> 0 => started at 0
p5 -> 1s => started at 1
p2 -> 4s
p1 -> 10s
p3 -> 20s => waited 20s to start from the process beginning. took only 4s from the end of last process


0-----1-----3-----6-----10------17
p4    p5    p2    p1    p3

sum of waiting time by each process = 0 + 1 + 3 + 6 + 10 = 20
avg waiting time = 20/5 = 4


=end

def shortest_job_first(burst_times)
  burst_times.sort!

  total_time = 0
  wait_time = 0
  index = 0
  while(index < burst_times.length - 1)
                                      # first process waited 0s, 2nd waited 1st to complete => 1s, 3rd waited 1st to complete(1s) and 2nd t0 complete(2s) => 3s
    total_time += burst_times[index]  # 0 + 1 = 1, 1 + 2 = 3, 3 + 3 = 6, 6 + 4 = 10
    wait_time += total_time # 1 + 3 + 6 + 10
    index += 1
  end
  wait_time
end

burst_times = [4, 3, 7, 1, 2]
# burst_times = [1, 2, 3, 4, 7]

puts shortest_job_first(burst_times)


# 3 rules for can jump
# 1. u fail if u walk(moving index by index in loop) past your furthest jump point
# 2. u succeed if the furthest u can jump exceed or equal to the array length
# 3. furthest jump u can have is the current index + the element u are on (if u are on 2 which is the first element, the furthest u can jump is 1 + 2 = 3 => to 3rd index)
def can_jump(array)
  farthest = 0

  array.each_with_index do |jump, i|

    return false if i > farthest  # if u walked to point greater than the max u could jump, u fail

    farthest = [farthest, i + jump].max  # the farthest he can jump is stored inside farthest
    return true if farthest >= array.length - 1 # if u jumped past or equal to the last point, u succeed
  end

  true
end

puts "------" * 10
puts [1,2,3,1,1,0,2,5].inspect
puts can_jump([1,2,3,1,1,0,2,5])  # true

puts "------" * 10

puts [1,2,4,1,1,0,2,5].inspect
puts can_jump([1,2,4,1,1,0,2,5])  # true

puts "------" * 10

puts [3,2,1,0,4].inspect
puts can_jump([3,2,1,0,4])        # false

puts "------" * 10

def min_jumps(array)
  furthest = 0
  current_end = 0
  jumps = 0

  (0...array.length - 1).each do |index|
    furthest = [furthest, index + array[index]].max

    if current_end == index
      jumps += 1
      current_end = furthest
    end
  end

  jumps
end

[2,4,1,1,2,5]

# Given: A list of items, each with a weight and value.
# Goal: Maximize the total value of the knapsack without exceeding the weight limit 𝑊
def fractional_knapsack(items, capacity)
  items = items.sort_by{|item| -(item.price.to_f/item.weight)} # 103.6/liter => sort_by per kg value

  remaining_capacity = capacity
  total_price = 0.0

  items.each do |item|
    if item.weight <= remaining_capacity
      total_price += item.price
      remaining_capacity -= item.weight
    else
      total_price += remaining_capacity * (item.price.to_f/item.weight)
      #if remaining capacity of bag is 4kg, add the price of 4 kg of the item (4 * price of 1kg)
    end
  end

  total_price
end

Item = Struct.new(:weight, :price)
items = [Item.new(10, 60), Item.new(20, 100), Item.new(30, 120)]

