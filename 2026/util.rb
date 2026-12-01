def read_list
  $stdin.readlines.map(&:chomp).reject(&:empty?)
end

def read_ints
  read_list.map do |str|
    Integer(str)
  rescue ArgumentError
    nil
  end.compact
end
