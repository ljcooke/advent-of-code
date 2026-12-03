require_relative "util"

def sort_by_frequency(inputs)
  Util.histogram(inputs)
    .sort_by { |_num, freq| -freq }
    .map(&:first)
end

# Multiply the three numbers that appear most often
def part1(sorted)
  sorted[0...3].reduce(:*)
end

# Multiply the three numbers that appear least often
def part2(sorted)
  sorted[-3...].reduce(:*)
end

if __FILE__ == $0
  numbers = Util.read_ints.then { sort_by_frequency(_1) }
  puts "Part 1: #{part1(numbers)}"
  puts "Part 2: #{part2(numbers)}"
end
