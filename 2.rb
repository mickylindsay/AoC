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


