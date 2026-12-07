export class A {
    public static B(x: string | null | undefined): boolean {
        if (x === null || x === undefined || x.length === 0)
            return false;

        let y = 0;
        let z = 0;

        for (let i = 0; i < x.length; i++) {
            const c = x.charAt(i);
            if (c === '+') y++;
            else if (c === '-') z++;
            else return false;
        }

        return y > z;
    }
}