require_relative "util"

class Robot
  ALPHABET = "roygbv"
  CHARMAP = ALPHABET.chars.each_with_index.to_h.freeze
  SIZE = CHARMAP.size

  attr_reader :distance

  def self.decode(string)
    string.chars.map { CHARMAP[_1] }.compact.freeze
  end

  def initialize
    @distance = 0
    @current = 0
  end

  def walk(program)
    program.each { step(_1) }
    self
  end

  def rearrange_and_walk(program)
    hist = Util.histogram(program)
    until hist.empty?
      value = furthest(hist)
      step(value, times: hist.fetch(value))
      hist.delete(value)
    end
    self
  end

  def furthest(values)
    (0..5).each do |i|
      value = (@current - i + SIZE) % SIZE
      return value if values.include?(value)
    end
    raise ArgumentError
  end

  def step(value, times: 1)
    @distance += (value - @current - 1) % SIZE + 1
    @distance += SIZE * (times - 1) if times > 1
    @current = @distance % SIZE
    nil
  end
end

def part1(program)
  Robot.new.walk(program).distance
end

def part2(program)
  Robot.new.rearrange_and_walk(program).distance
end

if __FILE__ == $0
  program = Robot.decode(gets)
  puts "Part 1: #{part1(program)}"
  puts "Part 2: #{part2(program)}"
end
