=begin
A linked list is a way of storing data where each item points to the next item.

Instead of storing elements next to each other in memory like an array, a linked list stores them as separate objects called nodes.

Each node usually contains:

data → the actual value
next pointer/reference → points to the next node

[10 | • ] -> [20 | • ] -> [30 | X]
10 points to 20
20 points to 30
30 points to nil (X) meaning end of list
=end

class Node
  attr_accessor :data, :next

  def initialize(data)
    @data = data  # The value stored in the node
    @next = nil   # Pointer to the next node, initially set to nil
  end
  # [1 | *] -> nil


end

# Creating a simple list:
# a = Node.new(10)
# b = Node.new(20)
# c = Node.new(30)
#
# a.next = b
# b.next = c

class LinkedList
  attr_accessor :head

  def initialize
    @head = nil
  end
  # @head is the first node.
  # Add a new node at the end of the list
  def add_at_end(data)
    new_node = Node.new(data)
    if @head.nil?
      @head = new_node
    else
      current = @head
      current = current.next while current.next  # Traverse to the last node
      current.next = new_node  # Add the new node at the end
    end
  end

  # Add a new node at the beginning of the list
  def add_at_beginning(data)
    new_node = Node.new(data)
    new_node.next = @head  # New node points to the current head
    @head = new_node  # Update head to the new node
  end

  def traverse
    current = @head
    while current
      puts current.data
      current = current.next  # Move to the next node
    end
  end

end

# LinkedList class is how the Array class will be

list = LinkedList.new
list.add_at_beginning(1)
list.add_at_end(2)

#Given the head node of the singly linked list and an integer ‘k’, , find the value at the kth node from the end of the linked list.

# You are given a tree with 'N' nodes with 'N' - 1 distinct edge. You are also given two nodes 'N1' and 'N2'. You have to find and print the shortest path between 'N1' and 'N2'.
