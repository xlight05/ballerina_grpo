import ballerina/test;

@test:Config { }
function testRollingMaxEmpty() {
    int[] result = rollingMax([]);
    int[] expected = [];
    test:assertEquals(result, expected, msg = "Rolling max of empty array failed");
}

@test:Config { }
function testRollingMaxIncreasing() {
    int[] result = rollingMax([1, 2, 3, 4]);
    int[] expected = [1, 2, 3, 4];
    test:assertEquals(result, expected, msg = "Rolling max of increasing sequence failed");
}

@test:Config { }
function testRollingMaxDecreasing() {
    int[] result = rollingMax([4, 3, 2, 1]);
    int[] expected = [4, 4, 4, 4];
    test:assertEquals(result, expected, msg = "Rolling max of decreasing sequence failed");
}

@test:Config { }
function testRollingMaxMixed() {
    int[] result = rollingMax([3, 2, 3, 100, 3]);
    int[] expected = [3, 3, 3, 100, 100];
    test:assertEquals(result, expected, msg = "Rolling max of mixed sequence failed");
}