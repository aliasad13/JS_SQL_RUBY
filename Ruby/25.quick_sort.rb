require 'byebug'
def quick_sort(array)
  return array if array.length <= 1
  pivot = array[-1]
  left = array[0...-1].select { |x| x <= pivot }  # Elements less than or equal to pivot(... to avoid the pivot)
  right = array[0...-1].select { |x| x > pivot }  # Elements greater than pivot
  quick_sort(left) + [pivot] + quick_sort(right)
end

array = [8, 3, 1, 7, 0, 10, 2]
sorted_array = quick_sort(array)
puts "Sorted array: #{sorted_array}"


def abc(array)
  return array if array.length <= 1
  pivot = array[array.length]
  left = array[0..-1].select{|x| x <= pivot}
  right = array[0..-1].select{|x| x >= pivot}
  quick_sort(left) + [pivot] + quick_sort(right)
end

# Average Case: O(nlogn)
# Best Case: O(nlogn)
# worst Case: O(n^2)
#
# It’s not always required to remove the pivot element:
#
# Some implementations keep the pivot in place by using in-place partitioning (Lomuto or Hoare partitioning schemes),
# where elements are swapped around the pivot, avoiding the need to actually "remove" it.
#
#
#
# Ruby’s default sorting algorithm is Timsort.
# This is used in the .sort and .sort_by methods on arrays and other enumerable collections.
#
# What is Timsort?
# Timsort is a hybrid sorting algorithm derived from Merge Sort and Insertion Sort.
# It was designed to perform exceptionally well on real-world data that often has partially ordered sequences.
