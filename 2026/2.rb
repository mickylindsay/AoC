# pattern is "roygbv" and index of next character with .index(character)
# current position is total distance % pattern length
# distance to move forward is next index - current position if current position < next index
# if it is greater or equal (or if diff is >0) add pattern length on as well

# original
=begin
input = "vvvvvv"
dist = 0
pattern = "roygbv"
input.each_char do |x|
  a = pattern.index(x) - dist%6
  if a <= 0 
    a += 6
  end
  dist += a
end
puts dist
=end

# (60) only works if no trailing /n \
d=0;$<.each_char{d+=(a="roygbv".index(_1)-d%6)>0?a:6+a};p d

# (67) need to find a better way to trim trailing new line
d=0;gets.chop.chars.each{d+=(a="roygbv".index(_1)-d%6)>0?a:6+a};p d

# Part 2
# (95) sort the input by reversed and shifted pattern to maximize distance moved
d=0;gets.chop.chars.sort_by{"rvbgyo".index(_1)}.each{d+=(a="roygbv".index(_1)-d%6)>0?a:6+a};p d


# After submission found alternative brute force solution that gets mine smaller not by bytes but by syntax "tokens".
# Kudos Valentin Slawicek and Michael Böiers https://golfcoder.org/2026/day/2
b="roygbv"*1000;d=0;$<.each_char{d+=1+(a=b[1+d..].index(_1));p a};p d


# Now we let AI take a stab and see if i can learn any eldrich ruby horrors. I wont submit any of this, just to learn some more golf
# Part 1 52 bytes
# - Can use regex scan for any character off gets and loop over the matches. Shorter than chars + chop + each. Also scan doesnt match \n here
# - Multiply the pattern string by scientific notation "9e3" because one byte shorter than 1000
# - I could have dropped the first parens for index call with _1, but since the regex match variable is $&, it doesnt even need space after index. Absolutely disgusting
d=0;gets.scan(/./){d=("roygbv"*9e3).index$&,d+1};p d

# Part 2 79 bytes
# Peep the horror. ai bruteforced a magic sort key that spits out the input in the proper sorting order because this key % ascii values of r/v/b/g/y/o return values that order in "rvbgyo" order
# example 49822 % 114 (ascii 'r') => 4 and 49882 % 118 (ascii 'v') => 26.
# This is 4 bytes shorter than `"rvbgyo".index _1`. Incredible
d=0;gets.scan(/./).sort_by{49822%_1.sum}.map{d=("roygbv"*9e3).index _1,d+1};p d
