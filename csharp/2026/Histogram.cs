using System.Collections.Frozen;

namespace AOC2026;

public class Histogram<T> where T : notnull
{
    public FrozenDictionary<T, long> data;

    public Histogram(IEnumerable<T> items)
    {
        Dictionary<T, long> counts = [];
        foreach (T item in items)
        {
            if (counts.ContainsKey(item))
            {
                counts[item] += 1;
            }
            else
            {
                counts[item] = 1;
            }
        }
        data = counts.ToFrozenDictionary();
    }

    public IEnumerable<T> ValuesByFrequencyDescending()
    {
        return from pair in data orderby pair.Value descending select pair.Key;
    }
}
