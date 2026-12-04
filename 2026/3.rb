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
# Part 1
#g=STDIN.read.split
#l=g.size
#p l.times.sum{|i|l.times.find_all{g[i][_1]==?#}.combination(2).count{b,c=_1;(d=c-b+i)<l&&(a=g[d][b])==g[d][c]&&a==?#}}

# Part 2
# part 1 approach is no good because it relies on axis aligned, it only checks second points being on the same row. Moving to list of vertices
#input = "..#....\n....#..\n.#....#\n...#...\n#....#.\n..#....\n....#.."

=begin
#find all '#' vertecies
pts=[]
STDIN.read.split.each_with_index { |row, y|
  row.chars.each_with_index {pts << [_2,y] if _1 == ?#}
}
set = pts.to_set
p pts.combination(2).count {|(x,y),(x2,y2)|
  # calc x&y diff between two points
  dx, dy = x2-x, y2-y
  # cehck if other two points are in the set of points
  set.include?([x2-dy,y2 + dx]) && set.include?([x-dy, y+dx])
} / 2 # divide by two because pairs are double counted
=end

# Part 2 golfed
=begin
p=[]
STDIN.read.split.each_with_index{|r,y|r.chars.each_with_index{p<<[_2,y] if _1==?#}}
s=p.to_set # could use array includes, but its so slow
p p.combination(2).count{|(x,y),(a,b)|u,v=a-x,b-y;s.include?([a-v,b+u])&&s.include?([x-v,y+u])}/2
=end

# Read STDIN from ARG
# a = int array counting up to size of grid, and product itself to get all [x,y] points
# then filter points that arnt '#'
g=*$<;a=*0...g.size;p=a.product(a).select{|x,y|g[y][x]==?#}
s=p.to_set
p p.combination(2).count{|(x,y),(a,b)|u,v=a-x,b-y;s.include?([a-v,b+u])&&s.include?([x-v,y+u])}/2
