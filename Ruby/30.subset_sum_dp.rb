def subset_sum(array, sum)
  n = array.size

  #create a table with size of array as no of rows + 1(5) and 0 to sum as the no of columns
  table = Array.new(n + 1){Array.new(sum + 1, false)}

  # if column is 0, all values are true
  (0..n).each{|i| table[i][0] = true}

#   fill the table

  (1..n).each do |i|
    (1..sum).each do |j|
      if j < array[i - 1]  # until the current element(5) is > the column(4), copy the element from top
        table[i][j] = table[i-1][j]
      else
        #if above element is true, copy true, else go to above row, subtract the element from column number and copy the value
        table[i][j] = table[i-1][j] || table[i - 1][j - array[i - 1]]
      end
    end
  end
  table[n][sum]


end


array = [2,3,5,7,10]
target = 14
puts subset_sum(array, target)