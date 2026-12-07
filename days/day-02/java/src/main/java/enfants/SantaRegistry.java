package enfants;

public final class SantaRegistry {
    public static boolean deservesGift(String childActions) {
        if (childActions == null || childActions.isEmpty())
            return false;

        int goodActionsCount = 0;
        int badActionsCount = 0;

        for (int i = 0; i < childActions.length(); i++) {
            char action = childActions.charAt(i);
            if (action == '+') goodActionsCount++;
            else if (action == '-') badActionsCount++;
            else return false;
        }

        return goodActionsCount > badActionsCount;
    }
}
