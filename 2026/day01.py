from collections import defaultdict
from functools import reduce

import util

def sort_by_frequency(inputs):
    counts = histogram(inputs).items() # [(number, frequency)]
    return tuple(t[0] for t in sorted(counts, key=lambda t: -t[1]))

def histogram(inputs):
    result = defaultdict(int)
    for input in inputs:
        result[input] += 1
    return result

def multiply(values):
    return reduce(lambda x, y: x * y, values)

# Multiply the three numbers that appear most often
def part1(sorted):
    return multiply(sorted[0:3])

# Multiply the three numbers that appear least often
def part2(sorted):
    return multiply(sorted[-3:])

if __name__ == "__main__":
    numbers = sort_by_frequency(util.read_ints())
    print("Part 1: %s" % part1(numbers))
    print("Part 2: %s" % part2(numbers))
