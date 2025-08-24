import ballerina/test;

@test:Config { }
function testFib4() {
    test:assertEquals(fib4(5), 4, msg = "fib4(5) should return 4");
    test:assertEquals(fib4(8), 28, msg = "fib4(8) should return 28");
    test:assertEquals(fib4(10), 104, msg = "fib4(10) should return 104");
    test:assertEquals(fib4(12), 386, msg = "fib4(12) should return 386");
}