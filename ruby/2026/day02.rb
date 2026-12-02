class Robot
  ALPHABET = "roygbv"

  attr_reader :distance

  def initialize(alphabet: ALPHABET)
    @values = alphabet.chars.each_with_index.to_h
    @size = @values.size
    @distance = 0
    @current = 0
  end

  def step(char)
    return unless value = @values[char]

    @distance += (value - @current - 1) % @size + 1
    @current = @distance % @size
    nil
  end
end

def part1(chars)
  robot = Robot.new
  chars.each { robot.step(_1) }
  robot.distance
end

if __FILE__ == $0
  chars = gets.chars
  puts "Part 1: #{part1(chars)}"
end
