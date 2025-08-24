import ballerina/test;

@test:Config { }
function testFibfib() {
    test:assertEquals(fibfib(2), 1, msg = "fibfib(2) should return 1");
    test:assertEquals(fibfib(1), 0, msg = "fibfib(1) should return 0");
    test:assertEquals(fibfib(5), 4, msg = "fibfib(5) should return 4");
    test:assertEquals(fibfib(8), 24, msg = "fibfib(8) should return 24");
    test:assertEquals(fibfib(10), 81, msg = "fibfib(10) should return 81");
    test:assertEquals(fibfib(12), 274, msg = "fibfib(12) should return 274");
    test:assertEquals(fibfib(14), 927, msg = "fibfib(14) should return 927");
}