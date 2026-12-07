<?php

use GQS\Parser;

it('returns the decimal representation of a GQS string', function (string $gqs, int $expected) {
    expect(Parser::toDecimal($gqs))->toBe($expected);
})->with([
    ['☃', -2],
    ['❄', -1],
    ['0', 0],
    ['*', 1],
    ['✦', 2],
    ['✦*0❄', 274],
    ['✦**', 56],
    ['✦00*0❄✦', 31372],
]);