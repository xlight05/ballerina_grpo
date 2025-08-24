import ballerina/test;

@test:Config { }
function testLargestDivisor() {
    test:assertEquals(largestDivisor(3), 1, msg = "largestDivisor(3) should return 1");
    test:assertEquals(largestDivisor(7), 1, msg = "largestDivisor(7) should return 1");
    test:assertEquals(largestDivisor(10), 5, msg = "largestDivisor(10) should return 5");
    test:assertEquals(largestDivisor(100), 50, msg = "largestDivisor(100) should return 50");
    test:assertEquals(largestDivisor(49), 7, msg = "largestDivisor(49) should return 7");
}