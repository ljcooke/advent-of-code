a=Hash.new(0);while s=gets;/^\d+$/=~s&&a[s.to_i]+=1;end;a=a.sort_by{-_2}.map{_1[0]}
puts [..2,-3..].map{a[_1].reduce(:*)}
