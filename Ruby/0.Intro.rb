# ruby pure oop
# immutable and mutable featuring strings in JS and ruby
# Class.methods and object.methods in ruby
# what's method chaining in ruby
# why is it better to use symbols in hashes instead if strings
#
#

=begin

QN: IS RUBY A COMPILED LANGUAGE OR AN INTERPRETED LANGUAGE

ANS: A compiled languauge is one that is compiled ahead of runtime. That is, it's converted from the high level
programming language to the machine language that the machine can understand by the virtual machine ahead of runtime.
Java, C are examples

An interpreted language is one that does the translation and execuation line by line, no executable file is created and creates run time errors.

In ruby, the compilation of the code actually happens before hand although no executable file is created.

eeh.. then if ruby is a compiled language like C or Java, it wouldn't have supported meta programming.
But we know one of ruby's specialities is its meta programming capanilities of creating classe, methods, and other objects
 etc during run time.

The reason is that, ruby is kind of like a hybrid of both.
RUBY HAS BOTH A COMPILATION PHASE AND INTERPRETAION PHASE(both done by CRuby)


how does this happen ?

Ruby source => high level language
   ↓ (CRuby parser/compiler in C)
Bytecode => machine code
   ↓ (CRuby VM interpreter loop in C)
Execution


Phase 1 — Compilation (syntax & structure) => done by CRuby parser/compiler in C

at this point, YARV Reads the whole file Parses it Compiles it into bytecode instructions
at this moment it only knows or only compiles the syntax of the code and structure.

it doesnt know the meaning of it.
it doesnt know about methods, it doesnt know objects, variables, references
it doesnt know about monkey pacthes or classes being opened
it doesnt know What code eval might define
it doesnt know method missing
it doesnt know which method the .send will call
it doesnt know anything about dynamically created stuffs

so, when we run the code by ruby filename.rb, it compiles it first at teh syntax level and if any error is found at syntax level
it throws error.
If no syntax error is found, the code is run.



Phase 2 — Execution (interpretation) => done by CRuby VM interpreter loop in C => YARV(yet another virtual machine)
                                      => RVM or Rbenv are version managers, not virtual machines, YARV is the virtual machine which is a core part of CRuby

=> Now CRuby’s virtual machine starts executing the bytecode instruction by instruction, which is the interpretaion part
During this phase:

Lines run in order
  methods are executed
  presence and validity of methods, variables, classes, etc.
  Runtime errors can occur

errors like no method error happens during the interpretation phase while syntax erros happen at compilation phase

As a result of this ruby supports dynamic or meta programming where these objects can be created at run time rather than being static.

=end



# https://claude.ai/chat/0e0b42fa-3b58-4998-beda-5f602d1918eb


#inheritance tree or Super class tree in ruby
#
# first thing, in ruby everything is object, including classes and even the class Class
#
#
# inheritance chain just shows the classes above the current class

#BasicObject
#   └── Object
#        └── Numeric
#             ├── Integer
#             ├── Float
#             ├── Rational
#             └── Complex
#
# Integer.superclass           # => Numeric
# Numeric.superclass           # => Object
# Object.superclass            # => BasicObject


# BasicObject is the root superclass of almost all Ruby objects.
# Every class in Ruby ultimately inherits from BasicObject, either directly or indirectly.
# It's so minimal that it has only a few instance methods =>
# BasicObject.instance_methods =>  [:equal?, :!, :__send__, :==, :!=, :__id__, :instance_eval, :instance_exec]
# BasicObject is used when u want ur class to be completely customised. It literally provides like 7 or 8 methods.
# Not even puts or print or inspect
# Object is basically BasicObject with Kernel included by default in it
# Object alone has properties like to_s, inspect, class
# Kernel provides many properties like puts, print, gets, raise, and sleep.
# These feel like "global" functions, but they're actually Kernel methods available to all objects.

# When we create a class without specifying the parent, it by default from Object


#
#============================================================================================================================
#
# 2. Class Object Chain
# Shows what type of object the class itself is (what created it):
#
# Integer.class                # => Class
# Class.superclass             # => Module
# Module.superclass            # => Object
# Object.superclass            # => BasicObject
#
# # Chain: Integer (instance of) → Class → Module → Object → BasicObject
#

# =========================================================================================================================
#
# 3. Ancestor Chain / Method look up chain
#
# the concept of method lookup works with the ancestoral chain
#
# this is based in which the method look up will work
# Shows the full method lookup path - includes both inherited classes AND included/prepended modules:
#
# Integer.ancestors
# # => [Integer, Numeric, Comparable, Object, Kernel, BasicObject]
#
# # Chain: Integer → Numeric → Comparable → Object → Kernel → BasicObject
#
# Comparable is a module added in Numeric that has properties like ==, <, <=, between?, etc
#
# why does it comes after Numeric. And why does the module Kernel comes after Object in the look up order.
#
# Ans: the lookup order is first class and then the included module, then super class, then included module in class
#      If the module was prepended, the look up will change.
#      First module then class it is in, then prepended module in super class and then super class
#
# ================================================================================================================================
#
# inheritance chain/superclass chain => Integer.superclass.superclass.superclass => Ineteger -> Numeric -> Object -> BO
# class object chain => .class.superclass.superclass.superclass => Integer -> Class -> Module -> Object -> BO
# inheritance chain =>.ancestors => Integer -> numeric -> Comparable -> Object -> Kernel -> BasicObject
#




# THE RUBY BOOTSTRAP PARADOX

# Class < Module < Object < BasicObject
# so in ruby class method chain we saw that the ultimate superclass in BasicObject followed by Object,
# Module(Module includes Kernel which is a module), Class
#
# so the class is loaded at bottom of the chain.
#
# but if we look at BasicObject.class, it's Class, Object.class is Class, Module.class is Class, Class.class is Class.
#
# BasicObject, Object, Module which are the objects of Class, which means they need their class Class to exist before they exist
#
# but Class is inheriting from Module, which means class needs Module, Object and BO to exist first.
#
#
# Another example of the paradox, we know Kernel is included inside the Object
# But include is an instance method of Module and Module comes before Class and after Object
# and since Class is child of Module, it gets all properties, so we are able to include inside class and Module
# but how are we able to use include inside Object if its a property inside Module
# we are basically using a property of child class inside parent which is not possible
# child can use all properties of parent, not vice versa
#
# the thing is, Class has all properties of Module(child class).
# Object is an object of Class(Object.class = Class) thus having all its instance methods
# this Object gets the include from its class Class which gets it from parent Module. Creating a loop
#
#
#
# ===============================================================>
#
# BasicObject, Object, Module which are the objects of Class, which means they need their class Class to exist before they exist
#
# but Class is inheriting from Module, which means class needs Module, Object and BO to exist first.
#
#How did ruby solve this
#
#
# Before going into this, we need to know ruby is built on top of C
#
# What this means:
#
# When you write Ruby code, it gets interpreted/executed by a program written in C
# Ruby's core classes (Object, Class, Module, String, Array, etc.) are implemented in C
# The Ruby VM (Virtual Machine) that runs your code is written in C
# All the "magic" like the bootstrap problem is solved at the C level
#
# So basically, when the ruby interpreter written in C boots up
# 1. it allocates raw memory for BO, Object, Module and Class
#     meaning it brings these people and says "stay here I'll be back in a moment"
#
# 2. then it sets up the Class Object chain
#
#     sets the class of Class as Class
#     sets the class of Module as Class
#     sets the class of Object as Class
#     sets the class of BO as Class
#
# 3. Then it sets up the inheritance chain
#
#     sets Class < Module
#     sets Module < Object
#     sets Object < BasicObject
#     BasicObject has no super class
#
# 4. Adds the essential methods to each class
#
# 5. NOW the circular structure exists and normal Ruby class creation rules can take over!
#
# so to be honest, the foundation of ruby was created by "cheating" at the C level.
#
#
#
#
#
# QN: Class gets include from Module becs it inherits it from Module (include is an instance method in kernal),
# but how does Module get 'include' so it can include Kernal which has include ?
#
# Object has Class as its class, class has instance method include from Module, since Object is an object of class, Object.inlude can be called,
# Object has include as a class method(CAN A METHOD BE INSTANCE METHOD AND CLASS METHOD AT THE SAME TIME - YES)
#
#
# ANS: When Ruby boots up at the C level: Manually wires Kernel into Module using C code -
# NOT by calling Ruby's include method,
# but by directly manipulating the internal C structures that track included modules
# THEN defines the include method on Module
# In short, Kernel module is included in Object not using 'include', but by manually burrying it at the C level of ruby.
#
#
#
# QN: Also since Object and BasicObject are objects of Class, wont they also have Class's instance methods.
# They should also get include and others right ?
#
# ANS: Yes.. Object, BasiObjects, Module all have instance_methods of class
#
# QN: Then why does BasicObject.instance_methods only show [:equal?, :!, :__send__, :==, :!=, :__id__, :instance_eval, :instance_exec]
#
# ANS: .instance_methods gives the instance_methods of BO. The methods objects of BO can use
# But the instance methods of Class is methods the objects of class can use, that includes BasicObject, Object, Module, etc
#
# if a is the object of Class and def inst_method is the instance method of Class, we can call a.inst_method
# similarly since BO,Object,Module are objects of Class, we can call BasicObject.inst_method or Object.inst_method or ..
# this naturally becomes the class method for BasicObject, Object, Module.
# object of BasicObject, Object, Module .inst_method will throw no method error
#
#
#
#
#
#
#
#
# QN: CAN A METHOD BE INSTANCE METHOD AND CLASS METHOD AT THE SAME TIME ??
#
#
# well there are 2 cases.
#
# built in classes like Object, Module, BO
# these are object of Class. So they have instance methods of Class that can be called on them
# at the same time they are classes and methods that can be called on classes are class methods. so yeah.
# but this has been set like this in the core C level of ruby
#
#
# does this apply when we create something like this ??
#
# class A
#   attr_accessor :name
#   def initialize(name)
#     @name = name
#   end
# end
#
# class B; end
#
# b = A.new('object')
# # puts b.name => 'object'
#
# B = A.new('Class') # trying to change class B as an object of class A like how class Module is an object of class
# # puts B.name => 'Class'
#
# here name didnt become a class method for B, here B (just B, not class B) was reassigned as an object of A and lost it's place as a class
#
# here the same method name was not a class method and instance method,its still an instance method
#
#
# but how can a method be class and instance method
#
# class C
#   def greet
#     'Yo..'
#   end
#
#   def self.greet
#     'self Yooo'
#   end
# end
#
# d = C.new
# puts d.greet
# puts C.greet
#
# # greet is bot instance and class method