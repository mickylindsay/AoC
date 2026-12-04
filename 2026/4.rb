#input = "rgbrgbrgbr\n?rv\no??v???y\n??bg?v??\n??b?????\n???"

l=->(w,b){
  (b.size/w.size.to_f).ceil.times{|f|
    w.size.times{|i| 
      c=b[f*w.size+i]
      break if !c 
      next if c == ??
      if w[i] != c
        if w[i] == ??
          w[i] = c
        else
          return
        end
      end
    }
  }
}
p STDIN.read.split.sum{
  i=0
  until l.(??*(i+=1),_1)
  end
  i
}

# Day 2
=begin
w=??
b = STDIN.read.gsub(/\n/, "")
until l.(w,b)>0
  w = ?? * (w.size+1)
  p "next w " + (w.size+1).to_s
end
p w.size
=end
