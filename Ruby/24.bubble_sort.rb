# #Bubble Sort has to compare and potentially swap elements in every iteration until the array is sorted, making it very inefficient for large arrays.
# #
#
def bubble_sort(array)
  n = array.length - 1
  loop do
    swapped = false
    n.times do |i|
      if array[i] > array[i + 1]
        array[i], array[i + 1] = array[i + 1], array[i]
        swapped = true
      end
    end
    break if !swapped
  end
  array
end

# puts bubble_sort([5, 6, 7, 13, 12, 8, 19, 20, 9]).inspect
#
# ##Average Case: O(n^2)
# # #Best Case: O(n)
# # #worst Case: O(n^2)


