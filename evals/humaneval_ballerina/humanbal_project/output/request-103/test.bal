import ballerina/test;

@test:Config { }
function testF() {
    test:assertEquals(f(5), [1, 2, 6, 24, 15], msg = "Test case f(5) failed");
    test:assertEquals(f(7), [1, 2, 6, 24, 15, 720, 28], msg = "Test case f(7) failed");
    test:assertEquals(f(1), [1], msg = "Test case f(1) failed");
    test:assertEquals(f(3), [1, 2, 6], msg = "Test case f(3) failed");
}