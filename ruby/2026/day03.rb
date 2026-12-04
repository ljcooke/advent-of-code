def parse_line(line)
  line.rstrip.chars.map do |c|
    case c
    when "#" then true
    when "." then false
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

  def count_squares(rotations: false)
    (0..(@height - 2)).sum do |y|
      (0..(@width - 2)).sum do |x|
        count_squares_from(x:, y:, rotations:)
      end
    end
  end

  private

  def count_squares_from(x:, y:, rotations:)
    limit = [ @width - x - 1, @height - y - 1 ].min
    (1..limit).sum do |i|
      rotations ? count_rotations(x:, y:, i:) : count_single(x:, y:, i:)
    end
  end

  def count_single(x:, y:, i:, r: 0)
    [
      @grid[y][x + r],          # top left
      @grid[y + r][x + i],      # top right
      @grid[y + i][x + i - r],  # bottom right
      @grid[y + i - r][x],      # bottom left
    ].all? ? 1 : 0
  end

  def count_rotations(x:, y:, i:)
    (0..(i - 1)).sum do |r|
      count_single(x:, y:, i:, r:)
    end
  end
end

def part1(fmaps)
  fmaps.sum { _1.count_squares }
end

def part2(fmaps)
  fmaps.sum { _1.count_squares(rotations: true) }
end

if __FILE__ == $0
  fmaps = $stdin.read.strip.split("\n\n").map { ForestMap.parse(_1) }
  puts "Day 1: #{part1(fmaps)}"
  puts "Day 2: #{part2(fmaps)}"
end
