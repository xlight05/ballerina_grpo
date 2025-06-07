import ballerina/test;

@test:Config { }
function testSortNumbers() {
    test:assertEquals(sortNumbers(""), "", msg = "Empty string test failed");
    test:assertEquals(sortNumbers("three"), "three", msg = "Single number test failed");
    test:assertEquals(sortNumbers("three five nine"), "three five nine", msg = "Already sorted test failed");
    test:assertEquals(sortNumbers("five zero four seven nine eight"), "zero four five seven eight nine", msg = "Mixed order test failed");
    test:assertEquals(sortNumbers("six five four three two one zero"), "zero one two three four five six", msg = "Reverse order test failed");
}