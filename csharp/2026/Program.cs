namespace AOC2026;

class Program
{
    [System.Diagnostics.CodeAnalysis.SuppressMessage("Performance", "CA1859:Use concrete types when possible for improved performance", Justification = "Only relevant on day 1")]
    static ISolution? SolutionForDay(string day)
    {
        return day switch
        {
            "1" => new Day01(),
            _ => null,
        };
    }

    static void Main(string[] args)
    {
        if (args.Length != 2 || !args[0].Equals("day", StringComparison.CurrentCultureIgnoreCase))
        {
            PrintUsage();
            return;
        }

        string dayArg = args[1];
        ISolution? solution = SolutionForDay(dayArg);

        if (solution == null)
        {
            Console.Error.WriteLine($"No solution found for day '{dayArg}'");
            return;
        }

        new SolutionRunner(solution).Run();
    }

    static void PrintUsage()
    {
        Console.Error.WriteLine("usage: dotnet run --project csharp/2026 day [DAY]");
    }
}
