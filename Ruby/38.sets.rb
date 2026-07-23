require 'set'

set = Set.new([2,3,4])
set.add(2)
set.add(1)

puts set.inspect
# the difference between sets and arrays is that, arrays can have duplicate values values while sets cannot have duplicate values
# also when elements are stored in a set, they are not stored based on index. elemnts in a set donot have indexes