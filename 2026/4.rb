# input = "rgbrgbrgbr\n?rv\no??v???y\n??bg?v??\n??b?????\n???"

lam = -> (window, bar) {
  (bar.size/window.size.to_f).ceil.times {
    offset = _1*window.size
    for i in 0..window.size-1 
      return 1 if offset+i >= bar.size
      next if bar[offset+i] == ??
      if window[i] != bar[offset+i]
        if window[i] == ??
          window[i] = bar[offset+i]
          p "updated window to " + window
        else
          p window + " doesnt fit " + bar[offset+i]
          return 0
        end
      else
      p window + " fits " + bar[offset+i]
    end
  end
  }
}
=begin
p `cat`.split.sum{
  window=??
  until lam.(window,_1)>0
    window = ?? * (window.size+1)
  end
  p window.size, window, _1
  window.size
}
=end

# Day 2
   window=??
   bar = STDIN.read.gsub(/\n/, "")
   until lam.(window,bar)>0
    window = ?? * (window.size+1)
    p "next window " + (window.size+1).to_s
  end
  p window.size

