# ==, !=, >, <, <=, >=

# puts 10 == 10
# puts 10 == "10" #false
# puts 10 == "10".to_i #true
# puts 10 == "10".to_f #true
# puts "" == '' #true
# puts "" == ' ' #false

# puts 10 == "10" #false
# puts 10.eql?("10") #false
# puts 10.eql?(11) #false

# number = 2
# string = "abc"




# learning ==, ===, eql? and equal? in ruby
=begin



Learning ==, ===, eql? And equal? In ruby


    1. == or equality or loose equality operator

Checks if two objects have the same value (loose equality)
        1. 5 == 5.0  => true
        2. ‘hello’ == hello => true
        3. [1,2] == [1,2] => true


    2. === or case equality operator

        1. Used primarily in case statements
        2. Meaning depends on the class

           eg: (1..10) === 5 # => true (is 5 in the range?)
Integer === 5 # => true (is 5 an instance of Integer?)
String === 5 # => false

in case statements:

case value
           when 1..10          # uses (1..10) === value
             "in range"
           when String         # uses String === value
             "it's a string"
           end

    3. eql? Or strict equaliy or Hash equality

checks of 2 values have same value and same type. Eg:

5 == 5.0 => true
5.eql?(5.0) => false as 5.0 is float

why is it called hash equality
hash = {5 => ‘five’}
hash[5] == hash[5.0] => ‘five’ == nil => false

    4. equal? object equality

Checks if two values point to the exact same object in memory:

or

compares object_id

“hello”.equal? “hello” => false

BasicObject === BasicObject => true
BasicObject == BasicObject => true
BasicObject.eql?(BasicObject) => true
BasicObject.equal?(BasicObject) => true
=end


