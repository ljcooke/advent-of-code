require_relative "util"

def sort_by_frequency(inputs)
  histogram(inputs)
    .sort_by { |_num, freq| -freq }
    .map(&:first)
end

def histogram(inputs)
  Hash.new(0).tap do |result|
    inputs.each { result[_1] += 1 }
  end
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
  numbers = read_ints.then { sort_by_frequency(_1) }
  puts "Part 1: #{part1(numbers)}"
  puts "Part 2: #{part2(numbers)}"
end
