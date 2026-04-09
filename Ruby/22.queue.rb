
class Queue
#FIFO
  #same as stack, instead of pop we use shift and peek will show first element
  def initialize
    @queue = []  # Using an array to store queue elements
  end

  # Enqueue: Add an element to the end of the queue
  def enqueue(element)
    @queue.push(element)
  end

  # Dequeue: Remove the element from the front of the queue
  def dequeue
    return nil if is_empty?  # Return nil if the queue is empty
    @queue.shift #removes first element, first in first out
  end

  # Peek: Look at the front element without removing it
  def peek
    return nil if is_empty?
    @queue.first
  end

  # Check if the queue is empty
  def is_empty?
    @queue.empty?
  end
end


queue = Queue.new
(1..10).to_a.each { |a| queue.enqueue(a)}
queue.dequeue
puts queue.inspect

##<Thread::Queue:0x00005624788cc5b0 @queue=[2, 3, 4, 5, 6, 7, 8, 9, 10]>

