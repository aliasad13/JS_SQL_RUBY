
# quick sort #finding pivot => qp
#
# array = [7, 2, 1, 8, 6, 3, 5, 4]

def quick_sort(array, low = 0, high = array.length - 1)
  if low < high  # when low != high, ie, when there is more than 1 element in the array
    pivot_index = partition(array, low, high)
    quick_sort(array,low, pivot_index - 1) # 4 after getting the pivot index, apply the same process on to either sides
    quick_sort(array, pivot_index + 1, high) # we dont need pivot as we found the position of pivot already
  end
  array
end

def partition(array, low, high)z
  i = low - 1 #1 start i from 1 position less than j
  pivot = array[high]
  (low...high).each do |j| # dont include high as it is pivot
    if array[j] < pivot # 2 if the element at j less than pivot, increase i by 1 and swap i and j
      i += 1
      array[i], array[j] = array[j], array[i]
    end
  end
  array[i+1],array[high] = array[high], array[i+1] #3 finally swap i+1 element and pivot, and return the pivot position(i + 1)
  i+1
end

def merge_sort(array)
  return array if array.length <= 1

  mid = array.length/2
  left = merge_sort(array[0...mid])
  right = merge_sort(array[mid..-1])
  merge(left, right)
end


def merge(left, right)
  i = 0; j = 0; result = []

  while i < left.length && j < right.length # 0 <= 2, 0 <= 2, 0 <= 2, 1 <= 2
    if left[i] <= right[j]  #reverse this sign to >= to reverse sort
      result << left[i]
      i += 1
    else
      result << right[j]
      j += 1
    end

  end
  result.concat(left[i..-1] || []) # here i = 2, j = 2. left[2..-1] means there is nothing left. if there is anything left, add to the result
  result.concat(right[j..-1] || [])

  result
end


arr = [8,3,5,4,7,6,1,2]
p merge_sort(arr)


#binary search should be done on a sorted array
# divide the array until mid is our target
def binary_search(array, low = 0, high = array.length - 1, target)
  return -1 if low > high

  mid = array.length/2 #at some point the target will comes as mid

  if target == array[mid]
    return mid
  elsif target < array[mid]
    binary_search(array, low, mid - 1, target)
  else
    binary_search(array, mid + 1, high, target)
  end
end

puts binary_search(arr, 7)
