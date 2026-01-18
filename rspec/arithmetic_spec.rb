require_relative 'arithmetic'

RSpec.describe Arithmetic do

  let(:calculator){Arithmetic.new}
  describe 'add' do
    it 'adds 2 numbers' do
      expect(calculator.add(2,3)).to eq(5) #eq is == and eql is a.eql?(b), eql is more strict than eq
    end
  end

  describe 'subtract' do
    it 'subtracts 2 numbers' do
      expect(calculator.sub(5,3)).to eq(2)
    end
  end

  describe 'multiply' do
    it 'multiplies 2 numbers' do
      expect(calculator.multiply(3,4)).to eq(12)
    end
  end

  describe 'divide' do
    it 'divides 2 numbers' do
      expect(calculator.divide(6, 2)).to eq(3)
    end

    it 'raises an ArgumentError when the dividend is zero' do
      expect{calculator.divide(3,0)}.to raise_error(ArgumentError)
    end

    #When you're testing for errors or exceptions in RSpec using raise_error, you must pass a block of code
    #{} creates a block, and the code inside it (calculator.divide(6, 0)) is not executed immediately.
    # Instead, RSpec evaluates the block later to confirm whether the error was raised.

    #calculator.divide(6, 0) is executed immediately when the code is parsed.
    # The divide method raises an error before RSpec gets a chance to verify it.
  end

end