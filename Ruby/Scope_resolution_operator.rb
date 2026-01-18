class Abc
  USER = "user"

  def self.username
    USER
  end

  class Nested
    def self.info
      "info"
    end
  end
end

puts Abc.username #only self.methods are called using. Constants and classes must be called using :: scope resolution operator
puts Abc::USER
puts Abc::Nested.info
puts
puts

module XYZ
  USER = "module admin"

  def self.username
    "module admin"
  end

  class Nested
    def self.info
      "Nested class inside XYZ module"
    end
  end
end

puts XYZ.username #only self.methods are called using. Constants and classes must be called using :: scope resolution operator
puts XYZ::USER
puts XYZ::Nested.info


