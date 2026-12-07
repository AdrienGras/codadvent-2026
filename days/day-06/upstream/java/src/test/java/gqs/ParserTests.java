package gqs;

import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.Arguments;
import org.junit.jupiter.params.provider.MethodSource;

import java.util.stream.Stream;

import static org.assertj.core.api.Assertions.assertThat;

class ParserTests {
    private static Stream<Arguments> provideGQSAndExpectedValues() {
        return Stream.of(
                Arguments.of("☃", -2),
                Arguments.of("❄", -1),
                Arguments.of("0", 0),
                Arguments.of("*", 1),
                Arguments.of("✦", 2),
                Arguments.of("✦*0❄", 274),
                Arguments.of("✦**", 56),
                Arguments.of("✦00*0❄✦", 31372)
        );
    }

    @ParameterizedTest
    @MethodSource("provideGQSAndExpectedValues")
    void parse_GQS_Returns_Its_Decimal_Representation(String gqs, int expectedValue) {
        assertThat(Parser.toDecimal(gqs))
                .isEqualTo(expectedValue);
    }
}
