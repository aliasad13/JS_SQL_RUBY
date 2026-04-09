class Stack # Exactly like an array with only push and pop.
  # LIFO last in first out => an array that only have methods push(element), pop, peek => look at last element, is_empty?
  def initialize
    @stack = []  # Using an array to store stack elements
  end

  # Push an element onto the stack
  def push(element)
    @stack.push(element)
  end

  # Pop the top element from the stack
  def pop #difference between stack and queue
    return nil if is_empty?  # Return nil if the stack is empty
    @stack.pop
  end

  # used to check which element will pop remove. IN stack and array its last, in queue its first. Peek at the top element without removing it
  def peek
    return nil if is_empty?
    @stack.last
  end

  # Check if the stack is empty
  def is_empty?
    @stack.empty?
  end
end

stack = Stack.new
(1..10).to_a.each { |a| stack.push(a)}
stack.pop
puts stack.inspect

##<Stack:0x000055e657437c48 @stack=[1, 2, 3, 4, 5, 6, 7, 8, 9]>