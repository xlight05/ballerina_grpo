import ballerina/test;

@test:Config { }
function testLargestPrimeFactor() {
    test:assertEquals(largestPrimeFactor(15), 5, msg = "Failed for input 15");
    test:assertEquals(largestPrimeFactor(27), 3, msg = "Failed for input 27");
    test:assertEquals(largestPrimeFactor(63), 7, msg = "Failed for input 63");
    test:assertEquals(largestPrimeFactor(330), 11, msg = "Failed for input 330");
    test:assertEquals(largestPrimeFactor(13195), 29, msg = "Failed for input 13195");
}