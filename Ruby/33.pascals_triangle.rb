def pascal_triangle(n)
  triangle = []
  (0..n).each do |i| #no of rows
    row = [1]
    (1...i).each do |j|
      row << triangle[i - 1][j - 1] + triangle[i - 1][j]
    end
    row << 1 if i > 0
    triangle << row
  end
  triangle
end

n = 5
result = pascal_triangle(n)
puts "Pascal's Triangle up to row #{n}:"
result.each { |row| puts row.inspect }
