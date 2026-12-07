const SYMBOLS: Record<string, number> = {
    '☃': -2,
    '❄': -1,
    '0': 0,
    '*': 1,
    '✦': 2,
};

export function toDecimal(input: string): number {
    return [...input]
        .reverse()
        .map((char, index) => SYMBOLS[char] * Math.pow(5, index))
        .reduce((sum, value) => sum + value, 0);
}