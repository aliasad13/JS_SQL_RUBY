def can_construct(target_word, word_bank)
  return true if target_word.empty?

  word_bank.each do |word|
    if target_word.start_with?(word)
      balance = target_word[word.length..-1]
      result = can_construct(balance, word_bank)
      if result
        return true
      end
    end
  end

  false
end


target_word = "abcdef"
word_bank = ['ab', 'abc', 'cd', 'def', 'abcd']


def can_construct_memo(target_word, word_bank, memo = {})
  return true if target_word.empty?
  return memo[target_word] if memo.key?(target_word)

  word_bank.each do |word|

    if target_word.start_with?(word)
      balance = target_word[word.length..-1]
      result = can_construct(balance, word_bank, memo)
      return true if result
    end
  end

  memo[target_word] = false
  false
end



def count_construct(target_word, word_bank)
  return 1 if target_word.empty?

  combination_count = 0
  word_bank.each do |word|
    if target_word.start_with?(word)
      balance = target_word[word.length..-1]
      result = count_construct(balance, word_bank)
      # will go through all the words in word bank.
      # if one leads to '', returns 1. if not, it will return the combination count(last call in the method), which is zero
      # this will add to result.
      # All the count in the current lavel is added up and retuned ti upper level which then goes
      # to result and gets added up again to combination count 0, combination_count += result(1)
      combination_count += result
    end
  end

  return combination_count
end

# puts count_construct(target_word, word_bank)


def all_construct_full_explained(target, word_bank, level = 0)
  indent = "  " * level   # visual spacing for tree depth
  puts "#{indent}🔵 Enter: #{target.inspect}"

  return [[]] if target.empty?

  i = 0
  result = []

  word_bank.each do |word|
    if target.start_with?(word)
      balance = target[word.length..-1]
      puts "#{indent}➡️  Trying word: #{word.inspect}, Remaining: #{balance.inspect}"


      result_2d_array = all_construct(balance, word_bank, level + 1) # result of the below node

      puts "#{indent}⬅️  Back to: #{target.inspect} from #{balance.inspect}"
      puts "#{indent}result_2d_array = #{result_2d_array}"

      result_2d_array.each do |sub_array|
        puts "#{indent}sub_array = #{sub_array}"
        puts "#{indent}word = #{word}"
        puts "#{indent}node = #{target}"
        result << [word] + sub_array
        i += 1
        puts "#{indent}result = #{result}"
      end
    end
  end

  puts "#{indent}🔴 Exit: #{target.inspect} (ways=#{i})" #exit current node
  puts "------------ #{i} \n\n" if level == 0

  result
end


target = "abcdef"
word_bank = ["ab", "abc", "cd", "def", "abcd", "ef", "c"]

p all_construct_full_explained(target, word_bank)

=begin
all_construct("abc")
│
├── "a" → all_construct("bc")
│         │
│         ├── "b" → all_construct("c")
│         │         │ => add c to start of same branch
│         │         └── "c" → all_construct("")
│         │                     └── BASE → [[]]
│         │
│         └── "bc" → all_construct("")
│                     └── BASE → [[]]
│
├── "ab" → all_construct("c")
│          │
│          └── "c" → all_construct("")
│                      └── BASE → [[]]
│
└── "abc" → all_construct("")
             └── BASE → [[]]

=end



def all_construct(target_word, word_bank)
  return [[]] if target_word.empty?


  result = []
  word_bank.each do |word|
    if target_word.start_with?(word)  #word = ab, balance = cdef
      balance = target_word[word.length..-1]
      result_2d_array = all_construct(balance, word_bank) # goes till balance = [[]]
      result_2d_array.each do |subset|
        result << [word] + subset
      end
    end
  end

  result
end


def all(target_word, word_bank)
  return [[]] if target_word.empty?

  result = []
  word_bank.each do |word|
    if word_bank.start_with?(word)
      balance = target_word[word.length..-1]
      result_2d_array = all(balance, word_bank)
      result_2d_array.each do |subset|
        result << [word] + subset
      end
    end
  end
  result
end