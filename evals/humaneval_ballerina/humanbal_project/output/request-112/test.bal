import ballerina/test;

@test:Config { }
function testMaxFill1() {
    int result = maxFill([[0, 0, 1, 0], [0, 1, 0, 0], [1, 1, 1, 1]], 1);
    test:assertEquals(result, 6, msg = "Test case 1 failed");
}

@test:Config { }
function testMaxFill2() {
    int result = maxFill([[0, 0, 1, 1], [0, 0, 0, 0], [1, 1, 1, 1], [0, 1, 1, 1]], 2);
    test:assertEquals(result, 5, msg = "Test case 2 failed");
}

@test:Config { }
function testMaxFill3() {
    int result = maxFill([[0, 0, 0], [0, 0, 0]], 5);
    test:assertEquals(result, 0, msg = "Test case 3 failed");
}

@test:Config { }
function testMaxFill4() {
    int result = maxFill([[1, 1, 1, 1], [1, 1, 1, 1]], 2);
    test:assertEquals(result, 4, msg = "Test case 4 failed");
}

@test:Config { }
function testMaxFill5() {
    int result = maxFill([[1, 1, 1, 1], [1, 1, 1, 1]], 9);
    test:assertEquals(result, 2, msg = "Test case 5 failed");
}