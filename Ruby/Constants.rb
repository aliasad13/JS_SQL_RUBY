# ABC = [1,2,3,4].freeze
# ABC << 7
#
# NAME = 'Helen'.freeze
# NAME.slice!(1,2)
#
# puts ABC.inspect
# puts NAME.inspect

# constants are not immutable in ruby. but we stop from modifying the constants using free
# freeze doesnt stop it from declaring again, but ir will stop the modification of the constant

# array = [1,2,3,4]
# array1 = array
# array2 = array.dup
# array << 0
#
# puts array.inspect #[1, 2, 3, 4, 0]
# puts array1.inspect #[1, 2, 3, 4, 0]
# puts array2.inspect #[1, 2, 3, 4]

# string = "abcdef"
# string1 = string
# string2 = string.dup
#
# string.delete!("c")
#
# puts string #abdef
# puts string1 #ab def
# puts string2 #abcdef