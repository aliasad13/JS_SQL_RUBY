  # RANGE OPERATOR

=begin

1. 1..10 creates a Range object, not an Array
    range.class => Range
2. A Range is its own data type in Ruby that represents a sequence of values.
    It's more memory-efficient than an array because it doesn't actually store all the values ,
    it just knows the start and end points.

convert range to array => 1..10.to_a

3. used mainly in case statements

case value
when 1..10 then
when 10..20 then

=end

class Customer
  def initialize(first_name, last_name)
    @first_name = first_name
    @last_name = last_name
  end

  def full_name
    @first_name + ' ' + @last_name
  end

  def object
    self.inspect
  end
end

customer1 = Customer.new('Reece', 'James')
puts customer1.full_name
puts customer1.object



# range = 1..20
#
#
# array = range.to_a
# shuffled_array = array.shuffle
# print shuffled_array
# puts


range = 2..20

# print (1..20).to_a
# puts (1..20).class
# array = (4..20).to_a
# array1 = ('a'..'g').to_a
# array2 = ('A'..'G').to_a
# array3 = ('A'..'g').to_a
# puts array.inspect
# puts array1.inspect
# puts array2.inspect
# puts array3.inspect
# puts array.shuffle.inspect
# puts array.reverse.inspect
# array << 21
# array << [22,23]
# array.push ([24,25])
# array.pop(5) # no of elements to pop
# array.append(26,27,28) // append is same as push
# array.prepend(1,2,3)
# puts array.inspect
# puts array.flatten.inspect



# array4 = (3..5).to_a
# array4.push(1,3,6)
# # array4 << (7,8,9) => shovel only takes one argument, but we can pass an array as the argument and then flatten the final array
# array4 << ([7,8,9])
# array4.flatten!
# array4.unshift(1,2)
# puts array4.inspect
# array4.pop(2) #removes 2 elements at the end
# puts array4.inspect
# array4.shift(2) #removes 2 at the beginning
# puts array4.inspect

# range = "a".."z"
# range1 = "a".."c"
# range2 = "A".."Z"
# print range.to_a
# puts
# print range1.to_a
# # puts
# print range2.to_a


#shift => pop
#unshift => push
# array = (1..10).to_a.shuffle
# array << [11,14] #shovel operator
# array.push(12, 13, 15) #adds given elements to the end of the array
# print array.flatten!
# puts
# array.pop(4) #removes 4 elements from the end
# print array
# puts
# array.unshift( 5, 4, 11, 12) #adds the given 4 elements to the start
# print array
# puts
# array.pop(2) #removes 2 elements from the beginning
# print array
# puts
# array.append(10,11,12)
# array.prepend(10,11,12)
# puts array.inspect

# ............................................................................................
# append and push are the same and unshift and prepend are the same
# append and unshift were added to have a more english like terminology. push and pop are more data structure terminology
# so is the case of map and collect, they are same, but collect is more english like terminlology
#
# push is faster than unshift, push is O(1) and unshift us 0(n)
# becs it has to shift all elements one index forward and place the element before
#....................................................................................................
#
# array = (1..10).to_a
# last_elements = array.pop(2)
# first_elements = array.shift(2)
# puts last_elements.inspect
# puts first_elements.inspect

# array = [1,2,3,4,5,6,7,8,9]
# new_array = array.join('-')
# puts new_array.inspect
# new_array = new_array.split('-')
# puts new_array.inspect

# string = "123456abc"
# new_array = string.split('').map(&:to_i)
# puts new_array.inspect

# string = "hello"
# array = string.split("")
# puts array.inspect
# array = array.join
# puts array.inspect

# array = %w(hello how are you) #=> ["hello", "how", "are", "you"]
# array1 = %w(1 2 3 4 5 a s c) #=> ["1", "2", "3", "4", "5", "a", "s", "c"]
# puts array.inspect
# puts array1.inspect


# array = [1,2,3,4,2,3,1,5,7,5,8]
# array.delete(2)
# puts array.inspect
# array.map!{|el| el*2}
# puts array.inspect




# set Operations

# array1 = [1,2,3]
# array2 = [3,4,5]
#
# array1 + array2 => [1,2,3,3,4,5]
# array 1 | array2 =>[1,2,3,4,5]
# array 1 & array2 => [3]
# array 1 - array2 => [1,2]

#Union

# union_array = array1 | array2
# puts union_array.inspect #combines arrays by removing duplicates

# difference
# difference = array1 - array2
# difference1 = array2 - array1
# puts difference.inspect
# puts difference1.inspect

# intersection (&)

# int_array = array1 & array2
# puts int_array.inspect


# SORTING

# array = [3, 1, 4, 1, 5, 9, -6, -2, -1, 0]
# sorted_array1 = array.sort{|a,b| a - b} #[-6, -2, -1, 0, 1, 1, 3, 4, 5, 9]
# sorted_array2 = array.sort{|a,b| b - a} #[9, 5, 4, 3, 1, 1, 0, -1, -2, -6]
# sorted_array3 = array.sort #[-6, -2, -1, 0, 1, 1, 3, 4, 5, 9]
# sorted_array4 = array.sort.reverse #[9, 5, 4, 3, 1, 1, 0, -1, -2, -6]
#
# puts sorted_array1.inspect
# puts sorted_array2.inspect
# puts sorted_array3.inspect
# puts sorted_array4.inspect

# array = (1..4).to_a
# puts array.inspect
# puts array.join('').inspect #converts to array
#
# puts 'abcdef'.split.inspect #["abcdef"]
# puts 'abcdef'.split('').inspect # ["a", "b", "c", "d", "e", "f"]
#
# array1 = %w(a b c d e g 1 2 3)
# puts array1.inspect





# array = (1..5).to_a
# new_array = array.map{|element| element * 2} => map and collect are one and the same
# new_array1 = array.collect{|element| element * 2}
# new_array2 = array.select{|element| element.even?}
# new_array3 = array.find{|element| element.even?}
# new_array4 = array.find_all{|element| element.even?}
# new_array5 = array.reject{|element| element.even?}
#
# puts array.inspect
# puts new_array.inspect
# puts new_array1.inspect
# puts new_array2.inspect
# puts new_array3.inspect
# puts new_array4.inspect
# puts new_array5.inspect
#
# array.delete(3) #permanant actions
# puts array.inspect
#
# array.delete_at(0)
# puts array.inspect
#
# array.each_with_index{|element, index| }

# array1 = (1..5).to_a
# array2 = (3..7).to_a
#
# puts array1.inspect
# puts array2.inspect
# puts (array1 + array2).inspect #add [1, 2, 3, 4, 5, 3, 4, 5, 6, 7]
# puts (array1.concat(array2)).inspect #concat (same as adding) [1, 2, 3, 4, 5, 3, 4, 5, 6, 7]
# puts (array1 | array2).inspect #union [1, 2, 3, 4, 5, 6, 7]
# puts (array1 - array2).inspect #difference [1, 2]
# puts (array2 - array1).inspect #difference []
# puts (array2 & array1).inspect #intersection

# ARRAY = [1,2,3,4,5]
# ARRAY.freeze
# # ARRAY.delete(2) ##frozen error, can redeclare, but connot modify (add, remove) the existing one
# # ARRAY << 7
# # ARRAY = [2,1,3,4] #warning: already initialized constant ARRAY
#
#
# puts ARRAY.inspect

#
# array = [1,2,3,4,5]
# array1 = array.dup # creates a new object in heap copying the elements of the original object. both variables array1 and array point to different objects
# array2 = array
#
# array << 7
#
# puts array.inspect #[1, 2, 3, 4, 5, 7]
# puts array1.inspect #[1, 2, 3, 4, 5] => no change to initial array
# puts array2.inspect #[1, 2, 3, 4, 5, 7]
#
# array.delete(2)
# puts
# puts array.inspect # [1, 3, 4, 5, 7]
# puts array1.inspect # [1, 2, 3, 4, 5] => no change to initial array
# puts array2.inspect # [1, 3, 4, 5, 7]



