import ballerina/test;

@test:Config { }
function testStartsOneEnds() {
    test:assertEquals(startsOneEnds(1), 1, msg = "Test case 1 failed");
    test:assertEquals(startsOneEnds(2), 18, msg = "Test case 2 failed");
    test:assertEquals(startsOneEnds(3), 180, msg = "Test case 3 failed");
    test:assertEquals(startsOneEnds(4), 1800, msg = "Test case 4 failed");
    test:assertEquals(startsOneEnds(5), 18000, msg = "Test case 5 failed");
}