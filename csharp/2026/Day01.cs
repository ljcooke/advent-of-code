namespace AOC2026;

public class Day01 : ISolution
{
    private long[]? sortedNumbers;

    void ISolution.ReadInput()
    {
        var numbers = SolutionInput.ReadIntegers();
        var hist = new Histogram<long>(numbers);
        sortedNumbers = [.. hist.ValuesByFrequencyDescending()];
    }

    long ISolution.SolvePart1()
    {
        return Multiply(sortedNumbers![0..3]);
    }

    long ISolution.SolvePart2()
    {
        return Multiply(sortedNumbers![^3..]);
    }

    private static long Multiply(long[] values)
    {
        return values.Aggregate((long)1, (acc, x) => acc * x);
    }
}
