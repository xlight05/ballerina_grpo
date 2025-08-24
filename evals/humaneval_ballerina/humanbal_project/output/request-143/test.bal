import ballerina/test;

@test:Config { }
function testGetMaxTriples1() {
    int result = getMaxTriples(5);
    test:assertEquals(result, 1, msg = "Test failed for n=5");
}

@test:Config { }
function testGetMaxTriples2() {
    int result = getMaxTriples(6);
    test:assertEquals(result, 4, msg = "Test failed for n=6");
}

@test:Config { }
function testGetMaxTriples3() {
    int result = getMaxTriples(10);
    test:assertEquals(result, 36, msg = "Test failed for n=10");
}

@test:Config { }
function testGetMaxTriples4() {
    int result = getMaxTriples(100);
    test:assertEquals(result, 53361, msg = "Test failed for n=100");
}