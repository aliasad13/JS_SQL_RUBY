#iterative

def binary_search(array, target)

  left = 0
  right = array.length - 1

  while left <= right
    mid = (left + right) / 2
    if target == array[mid]
      return mid # Target found at index mid
    elsif target > array[mid] #taget in right
      left = mid + 1 # Narrow to the right half
    else
      right = mid - 1 # Narrow to the left half
    end
  end

  -1 # Target not found
end

#first we find the mid element and we check if the target is the mid element, if its the mid element return it
# else we check if its in the right half or left half, if its in the right, we reduce the size of right until we find it

array = [2, 3, 5, 7, 11, 13, 17, 19]
target = 11
result = binary_search(array, target)
puts result == -1 ? "Target not found" : "Target found at index #{result}"



#recursive

def recursive_binary_search(array, target, low = 0, high = array.length - 1)\
  return nil if low > high
  mid = (low + high)/2
  if array[mid] == target
    mid
  elsif target > array[mid]
    recursive_binary_search(array, target, mid + 1, array.length - 1)
  else
    recursive_binary_search(array, target, 0, mid - 1)
  end
end

puts recursive_binary_search(array, 17)