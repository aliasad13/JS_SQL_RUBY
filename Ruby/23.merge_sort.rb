def merge_sort(array)
  return array if array.length <= 1
  mid = array.length / 2
  left_half = merge_sort(array[0...mid])
  right_half = merge_sort(array[mid...array.length])
  merge(left_half, right_half)
end


def merge(left, right)
  sorted_array = []
  until left.empty? || right.empty?
    if left.first <= right.first
      sorted_array << left.shift
    else
      sorted_array << right.shift
    end
  end
  sorted_array + left + right
end
# Example usage:
array = [4, 2, 7, 1, 9, 3]
sorted_array = merge_sort(array)
puts sorted_array.inspect

# in recursion, unlike in loops, once it meets the return condition, it returns to the previous state and moves on to the next line.
#
# Average Case: O(nlogn)
# Worst: O(nlogn)
# Best: O(nlogn)