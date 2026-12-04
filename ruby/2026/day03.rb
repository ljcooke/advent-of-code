def parse_line(line)
  line.rstrip.chars.map do |c|
    case c
    when "#" then :tree
    when "." then nil
    else raise ArgumentError, "Unexpected character: #{c.inspect}"
    end
  end
end

class ForestMap
  def self.parse(str)
    grid = str.strip.split("\n").map { parse_line(_1) }
    new(grid:)
  end

  def initialize(grid:)
    raise ArgumentError, "Mixed line lengths" if grid.map(&:size).uniq.size > 1
    @grid = grid
    @width = @grid.first.size
    @height = @grid.size
  end

  def count_squares(of: :tree)
    (0..(@height - 2)).sum do |y|
      (0..(@width - 2)).sum do |x|
        count_squares_from(x:, y:, of:)
      end
    end
  end

  private

  def count_squares_from(x:, y:, of:)
    limit = [ @width - x - 1, @height - y - 1 ].min
    (1..limit).sum do |i|
      # puts "#{@width}x#{@height} : x=#{x} y=#{y} i=#{i} limit=#{limit}"
      positions = [ @grid[y][x], @grid[y + i][x], @grid[y + i][x + i], @grid[y][x + i] ]
      positions.all? { _1 == of } ? 1 : 0
    end
  end
end

def part1(fmaps)
  fmaps.sum { _1.count_squares }
end

def part2(fmaps)
  "TODO"
end

if __FILE__ == $0
  fmaps = $stdin.read.split("\n\n").map { ForestMap.parse(_1) }
  puts "Day 1: #{part1(fmaps)}"
  puts "Day 2: #{part2(fmaps)}"
end
