  # ruby pure oop
# immutable and mutable featuring strings in JS and ruby
# Class.methods and object.methods in ruby
# what's method chaining in ruby
# why is it better to use symbols in hashes instead if strings


#inheritance tree in ruby

###############  ####

#BasicObject
#   └── Object
#        └── Numeric
#             ├── Integer
#             ├── Float
#             ├── Rational
#             └── Complex
# BasicObject is the root superclass of almost all Ruby objects.
# Every class in Ruby ultimately inherits from BasicObject, either directly or indirectly.
# It's so minimal that it has only a few instance methods =>
# BasicObject.instance_methods =>  [:equal?, :!, :__send__, :==, :!=, :__id__, :instance_eval, :instance_exec]
# BasicObject is used when u want ur class to be completely customised. It literally provides like 7 or 8 methods.
# Not even puts or print or inspect
# Object is basically BasicObject with Kernal included in it
# Object alone has properties like to_s, inspect, class
# Kernal provides many properties like puts, print, gets, raise, and sleep.
# These feel like "global" functions, but they're actually Kernel methods available to all objects.

# When we create a class without specifying the parent

