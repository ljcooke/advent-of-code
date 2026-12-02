namespace AOC2026;

class SolutionRunner(ISolution solution)
{
    public ISolution solution = solution;
    private string step = "";

    public void Run()
    {
        try
        {
            step = "Solution";
            solution.ReadInput();

            step = "Part 1";
            long result = solution.SolvePart1();
            Console.WriteLine($"{step}: {result}");

            step = "Part 2";
            result = solution.SolvePart2();
            Console.WriteLine($"{step}: {result}");
        }
        catch (NotImplementedException)
        {
            Console.Error.WriteLine($"{step} not implemented");
        }
    }
}
