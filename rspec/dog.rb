class Dog
  def initialize(hunger_level: 0, breed: 'labrador')
    @hunger_level = hunger_level
    @breed = breed
  end

  def bark
    "Woof!"
  end

  def hungry?
    if @hunger_level >= 5
      true
    else
      false
    end
  end

end

# dog = Dog.new(hunger_level: 3, breed: 'Rot')
# puts dog.hungry?