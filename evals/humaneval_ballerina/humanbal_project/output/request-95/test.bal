import ballerina/test;

@test:Config { }
function testCountUpper() {
    test:assertEquals(countUpper("aBCdEf"), 1);
    test:assertEquals(countUpper("abcdefg"), 0);
    test:assertEquals(countUpper("dBBE"), 0);
    test:assertEquals(countUpper("B"), 0);
    test:assertEquals(countUpper("U"), 1);
    test:assertEquals(countUpper(""), 0);
    test:assertEquals(countUpper("EEEE"), 2);
}