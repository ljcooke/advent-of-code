using System.Text.RegularExpressions;

namespace AOC2026;

public class SolutionInput
{
    public static IEnumerable<string> ReadLines()
    {
        string? line;
        while ((line = Console.ReadLine()) != null)
        {
            yield return line.TrimEnd();
        }
    }

    public static IEnumerable<string> ReadList()
    {
        foreach (string line in ReadLines())
        {
            if (line.Length > 0)
            {
                yield return line;
            }
        }
    }

    public static IEnumerable<long> ReadIntegers()
    {
        Regex pattern = new("^\\d+$");
        foreach (string line in ReadList())
        {
            if (pattern.IsMatch(line))
            {
                yield return long.Parse(line);
            }
        }
    }
}
