require 'byebug'


def recursion(m)
  return if m <= 1
  puts m

  recursion(m - 1)

end

def hello
  a = []
  a << recursion(5)
end
hello
