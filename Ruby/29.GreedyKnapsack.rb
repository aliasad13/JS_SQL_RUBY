# Problem Setup
# Given: A list of items, each with a weight and value.
# Goal: Maximize the total value of the knapsack without exceeding the weight limit 𝑊

# so its important to note that, we have 3 items, item A, B, C.. not unlimited supply of each item

require 'byebug'


# Define a class for items

def fractional_knapsack(items, capacity)
  # Calculate value-to-weight ratio and sort items by ratio in descending order
  # value per kg gives us the correct value (like per litre for petrol), -ve to sort it in decreasing order

  items = items.sort_by { |item| -(item.value.to_f / item.weight) }


  total_value = 0.0
  remaining_capacity = capacity

  items.each do |item|
    if item.weight <= remaining_capacity
      # If the entire item can fit, take all of it

      total_value += item.value
      remaining_capacity -= item.weight
    else # if item weight > remaining capacity
      fraction = remaining_capacity.to_f / item.weight # remaining weight /item weight gives the fraction of what I can add
      total_value += remaining_capacity.to_f *  (item.value / item.weight)
      break  # Knapsack is full, break out of loop
    end
  end

  total_value
end


#
# Item = Struct.new(:weight, :value)
# items = [
#   Item.new(10, 60),  # weight, value
#   Item.new(20, 100),
#   Item.new(30, 120)
# ]
# capacity = 50

# puts "Maximum value in knapsack: #{fractional_knapsack(items, capacity)}"  # Output: 240.0


Item = Struct.new(:weight, :price)

item1 = Item.new(10, 60)
item2 = Item.new(20, 100)
item3 = Item.new(30, 120)

items = [item1, item2, item3]


def fractional_knapsack(items, capacity)  #rice, wheat, barley, dal, etc
  items.sort_by{|item| -(item.price.to_f/item.weight)}

  total_price = 0.0
  remaining_capacity = capacity

  items.each do |item|
    if remaining_capacity >= item.weight
      total_price += item.price
      remaining_capacity -= item.weight
    else
      total_price += remaining_capacity * (item.price.to_f/ item.weight) #cross multiply
    end
  end

  total_price
end

=begin
Let’s say:

Item weight	Item value	Remaining capacity
  10 kg       $100  	      4 kg

of the 10 kg item, only 4 kg can be added.

so how can we find the price of the 4 kg item that can be added?

10kg => 100Rs
4kg(remaining) => xRs

x = 4 * 100 / 10

=end


#A greedy algorithm is indeed an algorithmic paradigm that makes the locally optimal choice at each stage with the hope of finding a global optimum. Your description is quite accurate. Here are some key characteristics:
#
# Core Principle:
#
#
# At each step, the algorithm makes the choice that looks best at the moment
# It makes a locally optimal choice, hoping this will lead to a globally optimal solution
#
#
# Key Characteristics:
#
#
# Makes irrevocable decisions (once a choice is made, it's not reconsidered)
# Simple and intuitive approach
# Often faster than other approaches like dynamic programming
# Does not always guarantee the optimal solution
