

module MInclude
  def greet
    puts "greet from MInclude"
  end
end


module MPrepend
  def greet
    puts "greet from MPrepend"
  end

end
module MExtend
  def greet
    puts "greet from MExtend"
  end

end

class C1
  include MInclude
  prepend MPrepend
  # extend MExtend

  def greet
    "greet from C1"
  end
end


obj = C1.new
puts obj.greet
puts C1.greet
puts
puts "====="*20
# ancestoral chain or method look up chain
puts C1.ancestors # MPrepend => C1 =>  MInclude =>  Object => Kernel => BasicObject

# instance method look up => prepended module => class => included module => super class

class C2 < C1
  def greet
    "greet from C2"
  end
end

puts
puts "====="*20
c2_obj = C2.new
puts c2_obj.greet
puts
puts C2.ancestors


module M1
  def self.included(base)  # base where it is included
    puts "===========================#{base}"  #class where it is included
    base.extend(ClassMethods)
    base.class_eval do
      # before_action :do_something_before_anything

      def created_dynamically
        "created dynamically"
      end
    end
  end

  module ClassMethods
    def another_class_method
      "=================================?????> another class methods"
    end
  end
end

class Class1
  include M1
  def hello
    puts M1.class_method_name
    puts M1.class_method_name2
    puts normal_method_name


    puts Class1.another_class_method
  end
end

obj1 = Class1.new
puts obj1.hello
puts obj1.created_dynamically

class Class2
  extend M1
  def hello
    puts M1.class_method_name
    puts M1.class_method_name2
    puts Class2.normal_method_name
  end
end

obj2 = Class2.new
puts obj2.hello
