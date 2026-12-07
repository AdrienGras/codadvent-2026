package enfants;

public final class A {
    public static boolean B(String x) {
        if (x == null || x.isEmpty())
            return false;

        int y = 0;
        int z = 0;

        for (int i = 0; i < x.length(); i++) {
            char c = x.charAt(i);
            if (c == '+') y++;
            else if (c == '-') z++;
            else return false;
        }

        return y > z;
    }
}