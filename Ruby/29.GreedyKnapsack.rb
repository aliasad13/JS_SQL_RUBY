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
    else
      # Take the fraction of the remaining capacity
      fraction = remaining_capacity.to_f / item.weight
      total_value += item.value * fraction
      break  # Knapsack is full, break out of loop
    end
  end

  total_value
end

Item = Struct.new(:weight, :value)
items = [
  Item.new(10, 60),  # weight, value
  Item.new(20, 100),
  Item.new(30, 120)
]
capacity = 50

puts "Maximum value in knapsack: #{fractional_knapsack(items, capacity)}"  # Output: 240.0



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
