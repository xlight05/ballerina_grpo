import ballerina/test;

@test:Config { }
function testIsEqualToSumEven() {
    test:assertEquals(isEqualToSumEven(4), false);
    test:assertEquals(isEqualToSumEven(6), false);
    test:assertEquals(isEqualToSumEven(8), true);
    test:assertEquals(isEqualToSumEven(10), true);
    test:assertEquals(isEqualToSumEven(11), false);
    test:assertEquals(isEqualToSumEven(12), true);
    test:assertEquals(isEqualToSumEven(13), false);
    test:assertEquals(isEqualToSumEven(16), true);
}