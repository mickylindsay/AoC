=begin
grid = "#.#.#\n.....\n#.#.#\n.....\n#.#.#"
grid = grid.split.split("")
final = 0
i = 0
l=grid.size
l.times.find_all{grid[i]==?#}
found = l.times.find_all{grid[i][_1]==?#}
combinations = found.combination(2)
combinations.count{b,c=_1;(a=grid[c][b]) == grid[c][c] && a==?# }


grid.sum { |i| l.times.find_all{grid[i][_1]==?#}.combination(2).count{l.times.find_all{grid[i][_1]==?#}.combination(2).count{b,c=_1;(d=c-b+i)<l && (a=grid[d][b])== grid[d][c] && a==?#}})

found = grid[i].index ?#
offset = found +1
check = (grid[i][offset..].index ?#) + offset
# add 1 if square
final += (a=grid[check][found]) == grid[check][check] && a==?# && 1 || 0
offset = check


# noted only need to check horizontally as long as there are still vertical rows left

=end
g=STDIN.read.split
l=g.size
p l.times.sum{|i|l.times.find_all{g[i][_1]==?#}.combination(2).count{b,c=_1;(d=c-b+i)<l&&(a=g[d][b])==g[d][c]&&a==?#}}
