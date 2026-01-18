# module TestModule
#   ARRAY = (0..6).to_a.freeze
#
#   def hello
#     puts "hello"
#   end
#
#   class InnerClass
#     def self.info
#       puts "No info here"
#     end
#   end
#
# end
#
# class IncludeClass
#   include TestModule
# end
#
# class ExtendClass
#   extend TestModule
# end
#
# include_class = IncludeClass.new
# include_class.hello
# ExtendClass.hello
# puts TestModule::ARRAY.inspect
# TestModule::InnerClass.info


# module A
#   def hello
#     "hello from module A"
#   end
# end
#
# module B
#   def hello
#     "Hello from module B"
#   end
# end
#
# module C
#   def hello
#     "Hello from module C"
#   end
# end
#
# class AC
#   include A
#   prepend B
#   extend C
#   def hello
#     "hello from class A"
#   end
# end
# #
# class BC < AC
#   def hello
#     super + " and B"
#   end
# end
#
# obj = BC.new
# puts obj.hello
# puts BC.hello


# def bubble_sort(array)
#   n = array.length - 1
#   loop do
#     swapped = false
#     n.times do |i|
#       if array[i] > array[i + 1]
#         array[i], array[i+1] =  array[i+1], array[i]
#         swapped = true
#       end
#     end
#     break if !swapped
#   end
#   array
# end
# array = [10,4,16,21, 6, 3, 6]
#
# puts bubble_sort(array).inspect
#
# def quick_sort(array)
#   return array if array.length <= 1
#   pivot = array[-1]
#   left = array[0...-1].select{|element| element <= pivot}
#   right = array[0...-1].select{|element| element > pivot}
#   quick_sort(left) + [pivot] + quick_sort(right)
# end
#
# puts quick_sort(array).inspect
#

# i = 5
# while i > 0
#   j = 5
#   while j >= i
#     print j
#     j -= 1
#   end
#   puts
#   i -= 1
# end
#
# k = 2
# while k <= 5
#   l = 5
#   while l >= k
#     print l
#     l -= 1
#   end
#   puts
#   k += 1
# end


# i = 1
# while i <= 5
#   j = 1
#   while j <= i
#     print j
#     j += 1
#   end
#   puts
#   i += 1
# end
#
# i = 4
# while i >= 1
#   j = 1
#   while j <= i
#     print j
#     j+=1
#   end
#   puts
#   i -= 1
# end

# i = 1
# while i <= 5
#   j = 5
#   while j >= i
#     if j == i
#       k = j
#       while k >= 1
#         print k
#         k-=1
#       end
#     else
#       print " "
#     end
#     j -= 1
#   end
#   puts
#   i +=1
# end
#
# i = 5
# while i >= 1
#   j = 5
#   while j >= i
#     print j
#     j -= 1
#   end
#   puts
#   i -= 1
# end
#
#
#
#


# given an array A of N integers, returns the smallest positive integer (greater than 0) that does not occur in A.
#
#   For example, given A = [1, 3, 6, 4, 1, 2], the function should return 5.
#
#   Given A = [1, 2, 3], the function should return 4.
#
#   Given A = [−1, −3], the function should return 1.
#
#

# def solution(array)
#   positive_array = array.select{|x| x > 0}.sort
#   return 1 if positive_array.empty?
#   new_array = (positive_array[0]..positive_array[positive_array.length-1]).to_a  #wrong, we only need to check the elements in array, why are we checking all the elements from 1 to largest in the array ?
#   new_array.each do |element|
#     return element unless positive_array.include?(element)
#   end
#   positive_array[positive_array.length-1] + 1
# end
#
# puts solution([1, 3, 6, 4, 1, 2]).inspect
# puts solution([1, 2, 3]).inspect
# puts solution([-1, -2, -3]).inspect
#
# def solution_b(array)
#   positive_array = array.select{|element| element > 0}
#   smallest_missing = 1
#   while positive_array.include?(smallest_missing)  #in this approach, we first take 1 and check if its missing, if its found we move to 2, if its found we move to 3,... if not found, we output that number
#     smallest_missing += 1
#   end
#   smallest_missing
# end
#
# puts solution_b([1, 3, 6, 4, 1, 2]).inspect
# puts solution_b([1, 2, 3]).inspect
# puts solution_b([-1, -2, -3]).inspect


class A

  attr_accessor :name

  def hello(message)
    message + ' ' + @name
  end
end

obj = A.new
obj.name = 'james'
puts obj.hello('hello')

class B < A

  def hello(message)
    super(message)
  end
end

b = B.new
b.name = 'jon'
puts b.hello('hello')