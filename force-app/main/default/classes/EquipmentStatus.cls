public with sharing class EquipmentStatus {
    public static final Decimal WARNING_C = 80;
    public static final Decimal CRITICAL_C = 100;

    public static String classify(Decimal temperatureC) {
        if (temperatureC == null) {
            throw new IllegalArgumentException('temperatureC is required');
        }
        if (temperatureC >= CRITICAL_C) {
            return 'CRITICAL';
        }
        if (temperatureC >= WARNING_C) {
            return 'WARNING';
        }
        return 'NORMAL';
    }
}
