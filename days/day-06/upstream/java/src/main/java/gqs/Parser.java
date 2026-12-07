package gqs;

import java.util.Map;
import java.util.stream.IntStream;

public class Parser {
    private static final Map<Character, Integer> SYMBOLS = Map.of(
            '☃', -2,
            '❄', -1,
            '0', 0,
            '*', 1,
            '✦', 2
    );

    private Parser() {
    }

    private static int parseToDecimal(String input) {
        return IntStream.range(0, input.length())
                .map(i -> {
                    int value = SYMBOLS.get(
                            input.charAt(input.length() - 1 - i)
                    );
                    return value * (int) Math.pow(5, i);
                }).sum();
    }

    public static int toDecimal(String input) {
        return parseToDecimal(input);
    }
}