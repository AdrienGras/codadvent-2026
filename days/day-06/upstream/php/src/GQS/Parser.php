<?php
declare(strict_types=1);

namespace GQS;

final class Parser
{
    private const SYMBOLS = [
        '☃' => -2,
        '❄' => -1,
        '0' => 0,
        '*' => 1,
        '✦' => 2,
    ];

    public static function toDecimal(string $input): int
    {
        $length = mb_strlen($input);
        $decimal = 0;

        for ($i = 0; $i < $length; $i++) {
            $char = mb_substr($input, $length - 1 - $i, 1);
            $decimal += self::SYMBOLS[$char] * (int) pow(5, $i);
        }

        return $decimal;
    }
}

