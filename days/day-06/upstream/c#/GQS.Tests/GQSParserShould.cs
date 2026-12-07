using NFluent;

namespace GQS.Tests;

public class GqsParserShould
{
    [Theory]
    [InlineData("☃", -2)]
    [InlineData("❄", -1)]
    [InlineData("0", 0)]
    [InlineData("*", 1)]
    [InlineData("✦", 2)]
    [InlineData("✦*0❄", 274)]
    [InlineData("✦**", 56)]
    [InlineData("✦00*0❄✦", 31372)]
    public void Parse_GQS_Returns_Its_Decimal_Representation(string gqs, int expectedValue)
        => Check.That(gqs.ToDecimal())
            .IsEqualTo(expectedValue);
}