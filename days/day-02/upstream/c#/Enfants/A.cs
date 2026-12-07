namespace Enfants;

public static class A
{
    public static bool B(string? x)
    {
        if (string.IsNullOrEmpty(x))
            return false;

        int y = 0;
        int z = 0;

        foreach (char c in x)
        {
            if (c == '+') y++;
            else if (c == '-') z++;
            else return false;
        }

        return y > z;
    }
}