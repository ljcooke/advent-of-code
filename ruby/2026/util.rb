RE_INT = /\A\d+\z/

def read_list
  $stdin.readlines.map(&:chomp).reject(&:empty?)
end

def read_ints
  read_list
    .select { RE_INT.match?(_1) }
    .map(&:to_i)
end
