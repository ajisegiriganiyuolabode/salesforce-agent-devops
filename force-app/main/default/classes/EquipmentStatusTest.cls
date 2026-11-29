@IsTest
private class EquipmentStatusTest {
    @IsTest
    static void classifiesNormal() {
        Assert.areEqual('NORMAL', EquipmentStatus.classify(25));
    }

    @IsTest
    static void classifiesBoundaries() {
        Assert.areEqual('NORMAL', EquipmentStatus.classify(79.9));
        Assert.areEqual('WARNING', EquipmentStatus.classify(80));
        Assert.areEqual('WARNING', EquipmentStatus.classify(99.9));
        Assert.areEqual('CRITICAL', EquipmentStatus.classify(100));
    }

    @IsTest
    static void nullInputThrows() {
        try {
            EquipmentStatus.classify(null);
            Assert.fail('Expected an IllegalArgumentException');
        } catch (IllegalArgumentException e) {
            Assert.isTrue(e.getMessage().contains('required'));
        }
    }
}
