#memoization approach
# string values into a hash, so we dont call the same function again during recursion
# top down approach
# O(n)
# we reduce the nodes to single ones with f[0] and f[1] for which we know the answer, then we add and store them , then we go up and f(2) = f(1) + f(0)
# fn = fn-1 + fn-2
# now from f(2), f(1) we can get the others
# watch abdul bari dynamic programming

def fibonacci(m, memo = {})
  return m if m <= 1
  return memo[m] if memo.key?(m)

  memo[m] = fibonacci(m - 1, memo) + fibonacci(m-2, memo)
end
puts fibonacci(8)


def f(n, memo = {})
  return n if n <= 1
  return memo[n] if memo.key?(n)
  memo[n] = f(n - 1, memo) + f(n - 2, memo)
end

#tabulation approach
# bottom up approach
#
def fib(n)
  array = []
  array[0] = 0; array[1] = 1
  index = 2
  while index <= n
    array[index] = array[index - 1] + array[index - 2]
    index += 1
  end
  array[6]
end

puts fib(6)