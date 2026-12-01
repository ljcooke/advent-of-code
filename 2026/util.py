import re
import sys

RE_INT = re.compile(r"^\d+$")

def read_lines():
    return (line.rstrip() for line in sys.stdin)

def read_list():
    return filter(bool, read_lines())

def read_ints():
    return (int(s) for s in filter(RE_INT.match, read_list()))
