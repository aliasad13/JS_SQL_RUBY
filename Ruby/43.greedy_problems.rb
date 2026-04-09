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
  weight_time = 0
  index = 0
  while(index < burst_times.length - 1)
    total_time += burst_times[index]  # 0 + 1 = 1, 1 + 2 = 3, 3 + 3 = 6, 6 + 4 = 10
    weight_time += total_time # 1 + 3 + 6 + 10
    index += 1
  end
  weight_time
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

def minj_re(arra, index=0)
  return 0 if index >= arra.length - 1

  min_jums = Float::INFINITY

  (1..arra[index]).each do |step|
    next_pos = index + step
    minj_re(arra, next_pos)
    min_jums = [min_jums,  1 + jumps].min
  end
  min_jums
end
def min_jumps_recursive(array, index = 0)
  return 0 if index >= array.length - 1 # if u have reached the destination already, no of jumps u can make is 0
  # return Float::INFINITY if array[index] == 0

  min_steps = Float::INFINITY  # if we are looking for max steps, we start with 0. Here we do the oppsoite

  # 1..2                      at 1st element(2) he can jump once or twice, each creates a separate recursion brach
  (1..array[index]).each do |step|
    next_pos = index + step #one branch is 1 step and the next branch is 2 step
    jumps = min_jumps_recursive(array, next_pos) #how many steps he can move from next_pos
    min_steps = [min_steps, 1 + jumps].min
  end

  min_steps
end

puts min_jumps_recursive([2,3,1,1,4])  # => 2



