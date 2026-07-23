=begin

A tree is a data structure which is a collection of nodes connected together in a hierarchy.
        Grandfather
        /        \
    Father      Uncle
    /    \
 You   Sister

Unlike arrays, where elements are stored one after another,

[1,2,3,4,5]

a tree branches into multiple directions.

Each circle (or value) is called a node.

Terminology
          A
        /   \
       B     C
      / \     \
     D   E     F
Root → A (topmost node)
Parent → A is parent of B and C
Child → B and C are children of A
Leaf → D, E, F (nodes with no children)
Edge → Line connecting two nodes
Height → Longest path from root to leaf
Depth → Distance from root

Why use Trees?

Imagine storing company employees.

Array:

CEO
Manager1
Developer
Intern
Manager2

Can you tell who reports to whom?

No.

Tree:

           CEO
         /     \
     Manager1  Manager2
      /
Developer
    /
Intern

Now the relationships are obvious.

Trees are used whenever data has a hierarchy.

Examples:

Folder structure
C:
│
├── Movies
│    ├── Marvel
│    └── DC
│
├── Photos
│
└── Music
HTML DOM
<html>
    <body>
        <div>
            <button>
Organization charts
Categories
Comments and replies



A binary tree is a tree where each node can have at most 2 children:

left child
right child

        10
       /  \
      5    20
     / \     \
    3   7     30

10 is the root
5 is left child of 10
20 is right child of 10



Structure of a node

Each node contains:

 => value/data
 => left reference
 => right reference

class TreeNode
  attr_accessor :value, :left, :right

  def initialize(value)
    @value = value
    @left = nil
    @right = nil
  end
end



        10
       /  \
      5    20
     / \     \
    3   7     30

Creating the above tree

root = TreeNode.new(10)

root.left = TreeNode.new(5)
root.right = TreeNode.new(20)

root.left.left = TreeNode.new(3)
root.left.right = TreeNode.new(7)

root.right.right = TreeNode.new(30)




Why is it called a tree?

Because it branches like this:

        Root
       /    \
    Branch  Branch


Unlike linked lists:

linked list → linear
tree → hierarchical


Important terminology

        10
       /  \
      5    20
     / \     \
    3   7     30


Root => Top node. => 10

10 = parent
5 = child
Leaf node => Node with no children. => 3, 7, 30
Depth / Height => How far nodes are from root.


Binary Search Tree (BST)

Very important special binary tree.
left side < current node
right side > current node

eg:
        10
       /  \
      5    20
     / \   / \
    3   7 15 30

Why is BST useful?

Searching becomes faster.

Time complexity

In a balanced BST:

Operation	Complexity
Search	O(log n)
Insert	O(log n)
Delete	O(log n)
=end