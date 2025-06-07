import ballerina/test;

@test:Config { }
function testAdd() {
    test:assertEquals(add(0, 1), 1, msg = "Addition failed for 0 + 1");
    test:assertEquals(add(1, 0), 1, msg = "Addition failed for 1 + 0");
    test:assertEquals(add(2, 3), 5, msg = "Addition failed for 2 + 3");
    test:assertEquals(add(5, 7), 12, msg = "Addition failed for 5 + 7");
    test:assertEquals(add(7, 5), 12, msg = "Addition failed for 7 + 5");
}