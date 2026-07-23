# # # BLOCK
# #
# # # blocks can be yielded into a method
# #
# # def block_test
# #   puts "We're in the method!"
# #   puts "Yielding to the block..."
# #   yield
# #   puts "We're back in the method!"
# # end
# #
# # block_test { puts ">>> We're in the block!" } # here we are calling the block_test method.
# #
# # #the block { puts ">>> We're in the block!" } attached to the call suggests that whenever a yield is encountered inside
# # # the method, the call will be transferred into the block and come back to the method after execution
# #
# # def greet
# #   yield
# # end
# #
# # greet{puts "hello"}
# #
# # def greet2(name)
# #   yield(name)
# #   yield("Hele")
# # end
# #
# # greet2("Jake"){|name| puts "hello #{name}"}
#
#
# # def greet(name)
# #   yield
# # end
# #
# # greet('Jake'){|name| puts "Hello #{name}"}
#
# # WHEN WE USE YIELD IN THE METHOD BUT NO block is passed during method call
# # => 'no block given (yield) (LocalJumpError)
#
# float_values = [1.2, 2.3, 4.1, 3.7]
# # floor_proc = Proc.new{|value| value.floor}
# # ceil_lambda = ->(value){value.ceil}
# # round_lambda = lambda{|value| value.round}
# # puts float_values.map(&round_lambda).inspect
# # puts float_values.map(&ceil_lambda).inspect
# # puts float_values.map(&floor_proc).inspect
# # puts float_values.map(&:floor).inspect #the sybol will be assigned to each element of the array,
# # #  float_values.map(&:floor) == float_values.map{|value| value.floor}
# # puts float_values.map(&:ceil).inspect
#
# floor_proc = Proc.new{|value| value.floor}
# ceil_lamba = lambda{|value| value.ceil}
# string_lambda = ->(value){value.to_s}
# values = [1.2, 1.5, 2.7, 2.9, 3.7, 5.4]
#
# puts values.map(&floor_proc)
#
# # # puts float_values.map(&:to_i) == float_values.map{|float_value| float_value.to_i} #true #what ever is given as symbol after & will be added to each element of the block
# # # puts float_values.collect(&:id) == float_values.map{|float_value| float_value.id} #true
# #
# #
# # puts float_values.map(&floor_proc) #& converts the proc into a block
# # puts float_values.map(&:floor) #& converts the proc into a block
#
# # floor_lambda = lambda{|value| value.floor}
# # floor_lambda = -> (value){value.floor}
# # puts float_values.map(&floor_lambda)
# #
# proc_floor = Proc.new{|value| value.floor}
# puts "----------- #{float_values.map(&proc_floor)}"
# #
# # name = "james"
# # name_length = name.split('').length
# # a = name.slice(0,1).upcase + name.slice(1,name_length)
# # puts a
# # puts name
# # def greet(proc)
# #   proc.call
# # end
# #
# # hello = Proc.new{"Hello"}
# # puts hello.call
#
# my_lambda = lambda{|element|"Hello my name is #{element}"}
# # my_lambda = ->(element){"Hello my name is #{element}"}
# # array = ["james", "jake", "Ann"]
# # puts array.map(&my_lambda)
#
# my_lambda = -> (value){value.round}
#
# # PROC
# floats = [1.2, 3.45, 0.91, 7.727, 11.42, 482.911]
# puts floats.map(&my_lambda).inspect
# # floor = Proc.new{|value| value.floor}
# #
# # new_val1 = floats.collect{|value| value.floor}
# #
# # new_val2 = floats.collect(&floor)
# # #the reason we are using & is,  & converts the proc into a block. ie, Proc.new{|value| value.floor} to {|value| value.floor},
# # # becs methods like collect, map, .. takes only blocks
# # # so floats.collect(floor) => floats.collect( Proc.new{|value| value.floor})
# # # floats.collect(&floor) => floats.collect{|value| value.floor}
# # puts new_val1.inspect
# # puts new_val2.inspect
# #
# # # similarly when we type, Student.all.collect(&:id), when & operator is called on a symbol (:id), it converts the symbol to proc
# # # step 1: ie. Student.all.collect(Proc.new{|student| student.id}), & then coverts this proc to a block
# # # step 2: Student.all.collect{|student| student.id}
# # # so Student.all.collect(&:id) means Student.all.collect{|student| student.id} because of & operator
#
#
# # Lambda
# #
# # new_lambda = lambda{|element| element.to_s}
# # array = [1,2,3,4,5,6]
# # new_array = array.map(&new_lambda)
# # puts new_array.inspect
#
# # difference between lambda and proc
# # 1. upon returning or upon encountering a return, proc will not execute the rest of the code in the method, while lambda goes on to execute the rest of the code too
# # my_lambda = ->(){return puts "lambda hello"}
# # my_proc = Proc.new{return puts "proc hello"}
# def greeter(hello_lambda, hello_proc)
#   hello_lambda
#   puts "hello after lambda"
#   hello_proc.call
#   puts "hello after proc"
# end
# # puts greeter(my_lambda, my_proc)
#
#
# # def batman_ironman_proc
# #   victor = Proc.new { return "Batman will win!" }
# #   victor.call
# #   "Iron Man will win!"
# # end
# #
# # puts batman_ironman_proc
# #
# # def batman_ironman_lambda
# #   victor = lambda { return "Batman will win!" }
# #   victor.call
# #   "Iron Man will win!"
# # end
# #
# # puts batman_ironman_lambda
#
# # 2. wrong number of arguments issue
# #
# # my_lambda = -> (x,y){puts "x: #{x} => y: #{y}"}
# # my_lambda.call(1,2) #x: 1 => y: 2
# # my_lambda.call(1,2,3) #wrong number of arguments (given 3, expected 2)
#
# # my_proc = Proc.new{|x, y| puts "x: #{x} => y: #{y}"}
# # my_proc.call(1,2) #x: 1 => y: 2
# # my_proc.call(1,2,3) #x: 1 => y: 2, no wrong number of arguments issue
#
# # my_lambda = -> (x, y){y.slice(0,1).capitalize < "M"}
# # crew = {
# #   captain: "Picard",
# #   first_officer: "Riker",
# #   lt_cdr: "Data",
# #   lt: "Worf",
# #   ensign: "Ro",
# #   counselor: "Troi",
# #   chief_engineer: "LaForge",
# #   doctor: "Crusher"
# # }
# # a_to_m = crew.select(&my_lambda)
# # puts a_to_m
#
#
#
# # my_array = ["raindrops", :kettles, "whiskers", :mittens, :packages]
# #
# # symbol_filter = -> (element) { element.class == Symbol}
# #
# # symbols = my_array.select(&symbol_filter)
# # puts symbols
#
# # my_lambda = ->(){ "hello"} #=> like arrow function
# # puts my_lambda.call
#
# #
# # def winner1
# #   my_lambda = ->(){return "A is the winner"}
# #   my_lambda.call
# #   return "B is the winner"
# # end
# #
# # def winner2
# #   my_proc = Proc.new{|a| return "A is the winner"}
# #   my_proc.call
# #   return "B is the winner"
# # end
# #
# # puts winner1
# # puts winner2
#
# #procs and lambdas are both named blocks of code which can be reused. They can be used with arrays and hashes succeeding &(* converts the proc and lambda into a block of code removing the lambda from lambda{||} or Proc.new)
# # lambda{|name| name} => ->(name){name}
# # when we use & preceding a symbol, on an array or object with methods like map, collect, select, ..
# # array.map(&:id), & will convert the .map to a block of code => array.map{|element| element}
# # to this each element the symbol we passed will be attached => array.map{|element| element.id}
#
# #whenever lambdas or procs are called, they should be called with .call i.e., my_lambda.call or my_proc.call
#
# #procs and lambdas can be converted into a method simply by using the define_method
# # fullname = -> { firstname + " " + lastname }; define_method :fullname, &fullname
# # fullname1 = Proc.new{ puts "Hello"} ; define_method :fullname1, &fullname1
#
# # & converts a proc to block and block back to proc
# # & converting proc to block
#
# multiply_proc = Proc.new{|x| x * 2}
# array = [1,2,3,4,5]
# puts array.map(&multiply_proc).inspect
#
def block_to_proc(&block)
  puts block.class #proc, &converted the block to proc
end

block_to_proc{"hello"}

# # lambda takes argument number seriosly
# new_proc = Proc.new{|name| puts"my name is #{name}" }
# new_lambda = ->(name){"my name is #{name}"}
# new_proc.call('James')
# # new_proc.call() #no error
# # new_lambda.call() #wrong argumentserror
#
# #lamda give back the control to the method its called inside
# def proc_test
#   proc = Proc.new{ return "inside proc"}
#   proc.call
#   "outside proc"
# end
#
# puts proc_test
#
# def lambda_test
#   lambda_new = ->{return "inside lambda"}
#   lambda_new.call
#   "outside lambda"
# end
#
# puts lambda_test
#
#
# def greet
#   yield("james")
# end
#
# greet do |name|
#   puts "hello #{name}"
# end
# greet{|name| puts "hi #{name}"}
#
# def hello
#   yield('james')
# end
#
# puts hello{|name| "hello there #{name}"}
#
#
# =begin
# in ruby anything between {} or do end is considered a block as long as they are passed to method.
#  single line block and multi line block
#
# yield key word is used to pass a block to a method dynamically
# =end
#
#
# # convert a block to proc using &
# # Method that takes a block and converts it to a Proc
#
# # proc_to_block => array.map(&floor_proc) => floor proc converted to block
#
# def convert_block_to_proc(&block)
#   block.call("Hello from block!")
# end
#
# convert_block_to_proc { |message| puts message }
# # Output: "Hello from block!"
#
#
#
# def proc_method
#   proc = Proc.new{return "proc"}
#   proc.call
#
#   "proc outsde"
#
# end
#
#
# def lamda_method
#   lambda_name = ->{return 'lamda'}
#   lambda_name.call
#   "lambda_name outside"
# end
#
# puts proc_method
# puts lamda_method