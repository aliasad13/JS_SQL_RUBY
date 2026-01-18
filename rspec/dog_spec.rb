require_relative 'dog'

RSpec.describe 'Dog' do

  let(:dog){Dog.new(hunger_level: 8, breed: 'Akita')}

  describe '#woof' do  #for instance methods we use # and for class methods we use .
    it 'expects to bark' do
      expect(dog.bark).to eq("Woof!")
    end
  end

  describe '#hunger-level' do
    it 'expects to be hungry' do
      expect(dog.hungry?).to be true
    end
  end

end
