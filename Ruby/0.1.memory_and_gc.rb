=begin

MEMORY MANAGEMENT AND GARBAGE COLLECTION IN RUBY

  1. like most high level languages, ruby also manages its memory through stack and heap. These are two concepts of memory in ruby.
  2. Stack and heap live in the Ram of ur system. They are temporary storages and will be lost if the system/RAM restarts
  3. this means that the stuffs like object_id will be changed when the program restarts


SO WHAT ARE STACK AND HEAP

  => stack memory and heap memory are 2 types of memory that stores the objects, method calls, pointers or references, etc  in ruby.
  => some are stored in stack and some in heap. Stack is small and fast. Heap is large(finite) and slower

  lets take the example of a class Customer thats depicted at bottom

  => local variables like something, nothing, etc lives within the scope of the method.
  => They are short lived and so are stored in the stack memrory.
  => Or, the reference to the object 'something' is stored in stack, while 'something' stays
  in heap with a specific memory location and the local_variabe stays in stack pointing at 'something' in heap.

  => the situation shifts a bit in instance, class and global variables.
  => they are all variables that belong to an object if we consider the fact that
      objects, class, and everything in ruby are object and objects stays inside heap because they are long lived as
      they have to live outside the scope of a method
  => lets take the example of the object cust1
  => @id, @first_name, @last_name etc are instance variables as well as attributes of the object
  => they are like the columns a record in a table. Like the first_name, last_name columns in students table where each
  student is the object.
  => so these attributes belong to each object like how first_name, last_name belong to each stduent.
  => if we inspect the cust_1 object we can see #<Customer:0x00007f78b4716e50 @id=1, @first_name="Lowas James", @last_name="James">.
  => this shows how the instance variables or attributes belong to the object
  => the 0x00007f78b4716e50 is essentially the object_id shown in hexadecimal form

**************************
=> since stack memory variales dies faster and instance variabbles need to last long to be available in the whole class,
it is stored within the object in heap memory. so is the case of class, global variables
**************************




=> QN. if attrubutes of objects in class can be compared to columns in tables for an object in rails,
      why is that I can call object.name (where name is a column in rails) but not in a ruby normal class

ANS: this is because the ORM ActiveRecord in rails by default adds getters and setters on the objects where as ruby donot.
     we can use attr_writer, attr_reader and attr_accessor for this

      this means it just creates getter method and setter method

      if I create attr_reader :name

      its same as

      def name
        @name
      end

      and attr_writer :name

      def name=(value)
        @name = value
      end


GARBAGE COLLETION IN RUBY

  => garbage collection in ruby is strictly for heap memory because stack is small and is automatically managed
  => stack memory is created when a method is called and destroyed when the method returns
  => heap on the other hand contains objects that are long lived

WHY GC ?

  => once an object is initialized, it stays there until it's collected.
  => The heap memory is finite and objects created will fill up the ram and result in the program to crash
  => so ruby needs to automatically find the objects that are no longer used and free their memory

What's GC ?

  => GC refers to finding unreachable/unused/unreferenced objects and cleaning them up to free up space in heap memory.
  => unreachable objects are objects that are no longer referenced or pointed at or used

What deoes this mean, no longer referenced ?

  a = 12 a points at 12's memory location, let the object id be 1
  b = a ===> now b also points at the same location
  a = nil ===> the object 12 is still referenced or pointed at by b although a changed

  now if b = 14, 12 with object id 1 is no longer referenced. it has to be cleaned


WHAT GC DOES AT HIGH LEVEL -> mark and sweep

  1. MARK: start from root and finds all reachable objects as alive
  2. SWEEP: Delete everything not marked

  this also means that the object is not collected immediately after it is unreachable

When does GC run?
  1. when Ruby thinks the memory used is too high
  2. randomly during program execution
  3. When allocation thresholds are crossed


Does Ruby pause the program during GC?

  => earlier days of ruby it used to, it freezes the entire program
  => now it manages it better with sorter pauses or no pauses at all
  => now there are various versions of GC like
   1. Generational garbage collection
      in generational GC the objects are divided into young objects and old objects
      young objects created recenlty and old objects that has lived for so long and survived many garbage collections

      this means that the old objects are often used and referenced. SO ruby runs GC on young ones often and less so on old

What Ruby GC will NOT collect ?

  GC does NOT collect:
    1. Global variables
    2. Constants
    3. Objects still referenced or alive objects
    4. Objects referenced by long-lived objects

Manual GC (should you use it?)

  You can do: GC.start in ruby

  But:
    ❌ Rarely needed ❌ Often harmful ❌ Bad practice in app code

  Acceptable only in:
    Benchmarks, Memory profiling, Very specific cases


Why Ruby feels “heap-heavy”?
  Everything is an object in ruby. Objects are dynamic. Sizes change at runtime. GC manages lifetime. So Ruby leans heavily on heap usage.







SO WHAT DOES THE ! in ruby do.

  SO the ! in ruby doesnt do anything specific. Its just a sign called bang that is used to warn us that
  the method we are using is dangerous.

  1. some cases it will permanantly mutate the object in its memory location. like
     .slice!(), .gsub!, .reverse!, .flatten!, .map!, .select! etc
  2. raise an exception instead of failing silently (save!, update!) => raises exception instead of giving false
  3. delete and delete_at are both mutating methods without !

  FREEZE AND !
    => ! cannot mutate objects if it's frozen. it thows FrozenError
       .freeze makes objects immutatable or immutable. It prevents the modification of the og object,
        but it doesnt stop from reassigning the refernce
    => a = [1,2,3].freeze
       a << 3 => frozen error => does not allow mutation of og object
       a = [2] => allows ressignment as it doesnt affect og object

  BY DEFAULT symbol, Integer, Float, true, false, nil are immutable. The original object cannot be changed.
  we can check if something is immutable using .frozen? => true means it cannot be mutated

CONSTANTS IN RUBY

  in ruby, constants are mutable objects

  => In Ruby: A constant is just a variable with a naming rule, It does NOT make the object immutable.
  => ruby discourages constants from reassignment with a warning but allows mutation. .freeze prevents mutation but allows reassignment
  => so it's always better to use a constant with .freeze
  ARRAY = [1,2]
  ARRAY = [1,2,3] => ruby allows with a warning
  ARRAY << 5 => allows without any issues


Does .freeze make a program faster or lighter or anything ?
  ANS: No. .freeze just makes objects immutable. They cannot be modified. This doesn't mean reassignment is stopped
        what causes garbage is reassignment of variables.
        a = [1,2,3]
        a = nil => [1,2,3] is garbage

        a = [1,2,3].freeze
        a = [10,20,30] => no problem

    so freeze has nothing to do with memory management or objects or faster programming

QN:  if a = [1,2,3], b = a, both now reference same object.
     so if we mutate object [1,2,3] with a << 4 or something, the other one also affects
     but if b = a.dup, this doesnt happen, why is that

    STACK:
      a ───┐
           ├──▶ HEAP: [1, 2, 3]
      b ───┘

ANS: What happens in .dup
      a = [1,2,3], b = a.dup

      Ruby creates a new array object

      Copies elements from a into it

      STACK:
      a ───▶ HEAP: [1, 2, 3]
      b ───▶ HEAP: [1, 2, 3]   (different object)

      Returns a reference to the new object b




=end

class Customer

  attr_reader :id
  attr_accessor :first_name, :last_name

  def initialize(id, first_name, last_name)
    @id = id
    @first_name = first_name
    @last_name = last_name
  end

  def full_name
    @first_name.concat(' ', @last_name)
  end

  def something
    something = 'something'
    nothing = something
  end
end

cust1 = Customer.new(1, 'Lowas', 'James')
puts cust1.full_name
puts cust1.inspect
