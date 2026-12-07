<?php

declare(strict_types=1);

namespace Enfants;

final class A
{
    public static function B(?string $x): bool
    {
        if ($x === null || $x === '') {
            return false;
        }

        $y = 0;
        $z = 0;

        for ($i = 0; $i < strlen($x); $i++) {
            $c = $x[$i];
            if ($c === '+') {
                $y++;
            } elseif ($c === '-') {
                $z++;
            } else {
                return false;
            }
        }

        return $y > $z;
    }
}
