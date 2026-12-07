<?php

use Enfants\A;

function repeat(string $char, int $times): string {
    return str_repeat($char, max(0, $times));
}

dataset('childBehaviorCases', [
    [null, false],
    ['xA', false],
    ['', false],
    ['+', true],
    ['-', false],
    ['++', true],
    ['+-', false],
    ['++-', true],
    ['+--', false],
    ['----', false],
    ['++++', true],
    ['++--', false],
    ['+-+', true],
    [repeat('+', 100) . repeat('-', 50), true],
    [repeat('+', 50) . repeat('-', 100), false],
    [repeat('+', 50) . repeat('-', 50), false],
    [repeat('+', 100) . repeat('-', 100), false],
    [repeat('+', 150) . repeat('-', 140), true],
    [repeat('+', 80) . repeat('-', 120), false],
]);

it('should evaluate child behavior correctly', function ($input, $expected) {
    expect(A::B($input))->toBe($expected);
})->with('childBehaviorCases');