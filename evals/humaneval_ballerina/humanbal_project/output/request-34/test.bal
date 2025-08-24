import ballerina/test;

@test:Config { }
function testMaxElement() {
    test:assertEquals(maxElement([1, 2, 3]), 3, msg = "Max element test failed");
    test:assertEquals(maxElement([5, 3, -5, 2, -3, 3, 9, 0, 124, 1, -10]), 124, msg = "Max element test failed");
}