import ballerina/test;

@test:Config { }
function testFib() {
    test:assertEquals(fib(10), 55, msg = "fib(10) should return 55");
    test:assertEquals(fib(1), 1, msg = "fib(1) should return 1");
    test:assertEquals(fib(8), 21, msg = "fib(8) should return 21");
    test:assertEquals(fib(11), 89, msg = "fib(11) should return 89");
    test:assertEquals(fib(12), 144, msg = "fib(12) should return 144");
}