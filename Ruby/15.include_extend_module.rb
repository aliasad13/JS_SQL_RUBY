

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
# puts C1.greet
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
  def self.included(base)  # include this module in the class
    puts "=========================== base #{base}"  #class where it is included
    puts "=========================== self #{self}"  # M1
    base.extend(ClassMethods) # extending the class methods => class_methods do
    base.class_eval do # the above 4 lines are compressed to included do block in concern => monkey_patch
      # before_action :do_something_before_anything

      puts "=========================== self2 #{self}" # class where it is included

      def created_dynamically
        "created dynamically"
      end
    end
  end

  module ClassMethods
    def another_class_method
      "=================================?????> another class methods"
      # "self here is the class included"
    end
  end

  def self.instance_method1
    # self here is module
  end
end

module M3
  # extend ActiveSupport::Concern
  #
  # included do
  #   # This is identical to your base.class_eval
  #   puts "=========================== self2 #{self}" # Outputs the Class Name
  #
  #   def created_dynamically
  #     "created dynamically"
  #   end
  # end
  #
  # class_methods do
  #   # This replaces base.extend(ClassMethods)
  # end
end


module M1
  def self.included(base)
    puts "===> self 1 #{self}"
    puts "===> base #{base}"

    base.extend(ClassMethods)
    base.class_eval do
      puts "===> self 2 #{self}"
      def method_created_dynamically
        "method_created_dynamically"
      end
    end
  end

  module ClassMethods
    def class_method_1
      puts "===> self 3 #{self}"
    end
  end

  def instance_method1
    puts "===> self 4 #{self.inspect}"
  end

  def self.class_method
    puts "===> self 5 #{self.inspect}"
  end


end

class C1
  include M1

end

puts C1.class_method_1
c1_obj = C1.new
puts c1_obj.instance_method1
puts M1.class_method
