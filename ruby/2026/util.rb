RE_INT = /\A\d+\z/

module Util
  def self.read_list
    $stdin.readlines.map(&:chomp).reject(&:empty?)
  end

  def self.read_ints
    read_list
      .select { RE_INT.match?(_1) }
      .map(&:to_i)
  end

  def self.histogram(inputs)
    Hash.new(0).tap do |result|
      inputs.each { result[_1] += 1 }
    end
  end
end
