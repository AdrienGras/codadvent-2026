namespace Enfants.Tests;

public class ATests
{
    private static string Repeat(char c, int times) => new(c, times);

    public static TheoryData<string?, bool> ChildBehaviorTestCases => new()
    {
        { null, false },
        { "xA", false },
        { "", false },
        { "+", true },
        { "-", false },
        { "++", true },
        { "+-", false },
        { "++-", true },
        { "+--", false },
        { "----", false },
        { "++++", true },
        { "++--", false },
        { "+-+", true },
        { Repeat('+', 100) + Repeat('-', 50), true },
        { Repeat('+', 50) + Repeat('-', 100), false },
        { Repeat('+', 50) + Repeat('-', 50), false },
        { Repeat('+', 100) + Repeat('-', 100), false },
        { Repeat('+', 150) + Repeat('-', 140), true },
        { Repeat('+', 80) + Repeat('-', 120), false },
    };

    [Theory]
    [MemberData(nameof(ChildBehaviorTestCases))]
    public void ShouldEvaluateChildBehaviorCorrectly(string? input, bool expected) 
        => Assert.Equal(expected, A.B(input));
}