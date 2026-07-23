def quick_sort(array, low = 0, high = array.length - 1) #needs pivot index
  if low < high
    pivot_index = pivot_index(array, low, high)
    quick_sort(array, low, pivot_index - 1)
    quick_sort(array, pivot_index + 1, high)
  end
  array
end

def pivot_index(array, low, high)
  i = low - 1
  pivot = array[high]

  (low...high).each do |j|
    if array[j] < pivot
      array[i], array[j] = array[j], array[i]
      i += 1
    end
  end
  array[i + 1], array[high] = array[high], array[j + 1]
  i + 1
end


def merge_sort(array)
  return array if array.length <= 1

  mid = array.length/2
  left = merge_sort array[0...mid]
  right = merge_sort array[mid..array.length - 1]

  merge(left, right)
end

def merge(left, right)
  i = 0, j = 0, sorted_array = []

  while i < left.length && j < right.length
    if left[i] <= right[j]
      sorted_array << left[i]
      i += 1
    else
      sorted_array << right[j]
      j += 1
    end
  end

  sorted_array.concat(left(i..-1) ||  [])
  sorted_array.concat(right(i..-1) ||  [])

  sorted_array
end

def binary_search(array, low = 0, high = array.length - 1, target)
  return -1 if low < high

  mid = array.length/2

  if target == array[mid]
    mid
  elsif target < array[mid]
    binary_search(array, low, mid - 1, target)
  else
    binary_search(array, mid + 1, high, target)
  end
end