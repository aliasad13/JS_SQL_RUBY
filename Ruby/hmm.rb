def fib(n, memo = {})
  return 1 if n <= 2
  return 0 if n == 0
  return memo[n] if memo.key?(n)

  memo[n] = fib(n-1, memo) + fib(n-2, memo)
end


def grid_traveller(n,m, memo = {}) # time complexity of finding an element in hash is 0[k] => constant, array is also 0[k] for finding by index
  key = n.to_s + ',' + m.to_s
  return 0 if n.zero? || m.zero? #one way to travel if n or m is zero => no gird
  return 1 if n == 1 && m == 1  # if n and m are 1, he is on a 1 * 1 matrix. which means 1 way to move
  return memo[key] if memo.key?(key)

  memo[key] = grid_traveller(n-1, m) + grid_traveller(n, m-1)
end


def can_sum(target_sum, array, memo = {})
  return false if target_sum.negative?
  return true if target_sum.zero?
  return memo[target_sum] if memo.key?(target_sum)


  array.each do |number|
    balance = target_sum - number
    result = can_sum(balance, array, memo)
    if result # if result, then return to upper level.
      memo[balance] = true
      return true
    end
  end

  memo[target_sum] = false
  false  # if no return is found up, return to upper level using this false
end

puts can_sum(7, [2,3,4,5])


def how_sum(target_sum, array, memo = {})
  return nil if target_sum.negative?
  return [] if target_sum.zero?
  return memo[target_sum] if memo.key?(target_sum)

  array.each do |number|
    balance = target_sum - number
    result = how_sum(balance, array, memo)

    unless result.nil?
      combination = result + [number]
      memo[balance] = combination
      return combination
    end
  end

  memo[target_sum] = nil
  nil
end

def best_sum(target_sum, array, memo = {}) #can be used to solve the coin denomination problem
  return [] if target_sum.zero?
  return nil if target_sum.negative?
  return memo[target_sum] if memo.key?(target_sum)

  shortest_combination = nil
  array.each do |number|
    balance = target_sum - number
    result = best_sum(balance, array, memo)
    unless result.nil?
      combination = result + [number]
      if shortest_combination.nil? || combination.length < shortest_combination.length
        shortest_combination = combination
      end
    end
  end

  memo[target_sum] = shortest_combination
  shortest_combination
end


def can_construct(target_word, word_bank, memo = {})
  return true if target_word.empty?
  return memo[target_word] if memo.key?(target_word)

  word_bank.each do |word|
    if target_word.start_with?(word)
      balance = target_word[word.length..-1]
      result = can_construct(balance, word_bank, memo)
      if result
        memo[balance] = true
        return true
      end
    end
  end

  memo[target_word] = false
  false
end

def count_construct(target_word, word_bank)
  return 1 if target_word.empty?

  combination_count = 0
  word_bank.each do |word|
    if target_word.start_with?(word)
      balance = target_word[word.length..-1]
      result = count_construct(balance, word_bank)
      combination_count += result
    end
  end

  return combination_count
end

def all_construct(target_word, word_bank)
  return [[]] if target_word.empty?

  result = []
  word_bank.each do |word|
    if target_word.start_with?(word)
      balance = target_word[word.length..-1]
      result_2d_array = all_construct(balance, word_bank)
      result_2d_array.each do |subset|
        result << [word] + subset
      end
    end
  end

  result
end

def knapsack_01(weights_array, values_array, capacity, index, memo = {})
  key = [index, capacity]
  return 0 if capacity < 0 || index < 0
  return memo[key] if memo.key?(key)

  if weights_array[index] > capacity
    memo[key] = knapsack_01(weights_array, values_array, capacity, index - 1), memo
    return memo[key]
  end

  skip = knapsack_01(weights_array, values_array, capacity, index - 1, memo)
  take = values[index] + knapsack_01(weights_array, values_array, capacity - weights_array[index], index - 1, memo)

  memo[key] = [skip, take].max
end


def fractional_knapsack(items, capacity)

  items = items.sort_by{|item| -(item.price.to_f/item.weight)}

  price_of_item_in_bag = 0.0
  balance_capacity = capacity

  items.each do |item|
    if item.weight < balance_capacity
      balance_capacity -= item.weight
      price_of_item_in_bag += item.price.to_f
    else
      price_of_item_in_bag += balance_capacity * (item.price.to_f/item.weight)
    end
  end

  price_of_item_in_bag
end

# 10kg rice => rs 60
# 4kg space remaining => rs x

Item = Struct.new(:weight, :price)

item1 = Item.new(10, 60)
item2 = Item.new(20, 100)
item3 = Item.new(30, 120)











# greedy => children need cookies >= their greed

def assign_cookies(greed, cookies)

  cookies.sort!
  greed.sort!

  satisfied, cookie_index, greed_index = [], 0, 0
  while cookie_index <= cookies.length - 1 && greed_index <= greed.length - 1
    if cookies[cookie_index] >= greed[greed_index]
      satisfied << greed[greed_index]
      greed_index += 1 #once a child is satisfied, only then we will move onto next child
    end
    cookie_index += 1
  end
  satisfied
end

cookies = [1,1,2,2,3,4]
greed = [1,3,3,4,5] # => greeds of each children

puts assign_cookies(greed, cookies)


def lemonade_change(bills)
  bills.sort!
  count_of_5 = 0
  count_of_10 = 0


  bills.each do |bill|
    if bill == 5
      count_of_5 += 1
    elsif bill == 10
      return false if count_of_5.zero?
      count_of_5 -= 1
      count_of_10 += 1
    else #20
      if count_of_5 > 0 and count_of_10 > 0
        count_of_5 -= 1
        count_of_10 -= 1
      elsif count_of_5 >= 3
        count_of_5 -= 3
      else
        return false
      end
    end
  end

  true
end

bills = [5,5,5,10,20]
lemonade_change(bills)


def shortest_job_first(burst_times)
  burst_times.sort!
  total_time_for_all_tasks_from_past_task = 0
  total_time_to_reach_each_task_from_start = 0
  burst_times.each_with_index do |bt, index|
    next if index == burst_times.length - 1
    total_time_for_all_tasks_from_past_task += bt
    puts "total_time_for_all_tasks_from_past_task #{total_time_for_all_tasks_from_past_task.inspect}"
    total_time_to_reach_each_task_from_start += total_time_for_all_tasks_from_past_task
    puts "total_time_to_reach_each_task_from_start #{total_time_to_reach_each_task_from_start.inspect}"
  end
  total_time_to_reach_each_task_from_start/burst_times.count
end

burst_times = [4, 3, 7, 1, 2] #time taken for each processes
puts shortest_job_first(burst_times)

def can_jump(array)
  farthest_jump = 0
  array.each_with_index do |element, i|
    return false if i > farthest_jump

    farthest_jump = [farthest_jump, i + element].max
    return true if farthest_jump >= array.length
  end
  true
end

puts [1,2,3,1,1,0,2,5].inspect

def minimum_jump(array, index = 0)
  return 0 if index >= array.length - 1

  min_steps = Float::INFINITY

  (1..array[index]).each do |steps|
    next_position = steps + index
    minimum_jump(array, next_position)
    min_jumps = [min_steps, 1 + jumps].min
  end
  min_steps
end

array = [2,3,1,1,4]
puts minimum_jump(array)


def quick_sort(array, low = 0, high = array.length - 1)
  if low < high
    pivot_index = partition(array, low, high)
    quick_sort(array, low, pivot_index - 1)
    quick_sort(array, pivot_index + 1, high)
  end
  array
end

def partition(array, low, high)
  pivot = array[high]
  i = low -1
  (low...high).each do |j|
    if j < pivot
      i += 1
      array[i], array[j] = array[j], array[i]
    end
  end
  array[i + 1], array[high] = array[high], array[i + 1]
  i + 1
end