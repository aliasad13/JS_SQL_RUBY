#check leap year

def leap_year?(year)
  (year % 4 == 0 and year % 100 != 0) || (year % 400 == 0)
end

puts leap_year?(2024)

#leap year between 2 years

def all_leap_years(lower, upper)
  result_array = []
  (lower..upper).each do |year|
    result_array << year if leap_year?(year)
  end
  result_array
end

puts all_leap_years(2000, 2040).inspect


#next leap year
require 'date'

def next_leap_year(current_year)
  if leap_year?(current_year)
    current_year + 4
  else
    (current_year..current_year + 4).each do |year|
      return year if leap_year?(year)
    end
  end
end

puts next_leap_year(2001).inspect

#number of leap years between 2 years

def no_of_leap_years(lower, upper)
  result_array = []
  (lower..upper).each do |year|
    result_array << year if leap_year?(year)
  end
  result_array.count
end

puts no_of_leap_years(2000, 2040).inspect

def nth_leap_year(n)
  counter = 1
  year = 2024
  while counter <= n
    year += 1
    counter += 1 if leap_year?(year)
  end
  year
end

puts "nth_leap_year: #{nth_leap_year(2).inspect}"