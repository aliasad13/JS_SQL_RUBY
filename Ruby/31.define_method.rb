class Person
  [:name, :place, :age].each do |attribute|
    define_method(attribute) do
      instance_variable_get("@#{attribute}")
    end

    define_method("#{attribute}=") do|value|
      instance_variable_set("@#{attribute}", value)
    end

  end
end

obj = Person.new
obj.name = "Alice"
obj.age = 30
puts obj.name
puts obj.age