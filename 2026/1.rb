# (95) ruby allows numbered params in code blocks to reduce .map{|x|x} to .map{_1}
# p STDIN.read.split.group_by{_1}.map{[_1,_2.size]}.sort_by{_2}.last(3).map{_1[0].to_i}.reduce :*

# (70) tally takes care of group_by and map
# p STDIN.read.split.tally.sort_by{_2}.last(3).map{_1[0].to_i}.reduce :*

# (63) max_by is combinds sort + last, also dont need the space after reduce when using : symbol
# p STDIN.read.split.tally.max_by(3){_2}.map{_1[0].to_i}.reduce:*

# (57) the real fuckery, map returns an array and if you "multiply" it by a single character
# it will join them like "57*43*76". run eval on that and it will do the math 
# also single length string using ?X -> "X" for the astrick for multiply
# p eval STDIN.read.split.tally.max_by(3){_2}.map{_1[0]}*?*

# (56) to hash dot keys is one byte shorter than the map call
# p eval STDIN.read.split.tally.max_by(3){_2}.to_h.keys*?*

# (50) use backticks to run cat as a spearate process to read the input
# p eval`cat`.split.tally.max_by(3){_2}.to_h.keys*?*


# For day 1 part 2, just swap max for min.
p eval`cat`.split.tally.min_by(3){_2}.to_h.keys*?*
