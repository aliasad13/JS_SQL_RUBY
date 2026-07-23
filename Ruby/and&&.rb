x = true && false
puts x # false
y = true and false
puts y # true

=begin
the difference between && and 'and' is that && has a higher precedence, even higher than =
x = true && false means, the part with && has higher precedence

x = true && false => x = (true && false)

'and' has a much lower precedence, lower than '='

x = true and false => (x = true) and false
=end

#SAME IS THE CASE OF OR AND ||

x = false || true # => x = (false || true)
puts x # false
y = false or true # => (x = false) or true
puts y # false