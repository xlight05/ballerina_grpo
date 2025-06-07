import ballerina/test;

@test:Config { }
function testHowManyTimes() {
    test:assertEquals(howManyTimes("", "x"), 0, msg = "Empty string test failed");
    test:assertEquals(howManyTimes("xyxyxyx", "x"), 4, msg = "Multiple single char test failed");
    test:assertEquals(howManyTimes("cacacacac", "cac"), 4, msg = "Overlapping substring test failed");
    test:assertEquals(howManyTimes("john doe", "john"), 1, msg = "Single occurrence test failed");
}