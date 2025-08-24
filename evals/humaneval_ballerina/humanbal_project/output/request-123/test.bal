import ballerina/test;

@test:Config { }
function testIsSorted1() {
    boolean result = isSorted([5]);
    test:assertTrue(result, msg = "Test failed for [5]");
}

@test:Config { }
function testIsSorted2() {
    boolean result = isSorted([1, 2, 3, 4, 5]);
    test:assertTrue(result, msg = "Test failed for [1, 2, 3, 4, 5]");
}

@test:Config { }
function testIsSorted3() {
    boolean result = isSorted([1, 3, 2, 4, 5]);
    test:assertFalse(result, msg = "Test failed for [1, 3, 2, 4, 5]");
}

@test:Config { }
function testIsSorted4() {
    boolean result = isSorted([1, 2, 3, 4, 5, 6]);
    test:assertTrue(result, msg = "Test failed for [1, 2, 3, 4, 5, 6]");
}

@test:Config { }
function testIsSorted5() {
    boolean result = isSorted([1, 2, 3, 4, 5, 6, 7]);
    test:assertTrue(result, msg = "Test failed for [1, 2, 3, 4, 5, 6, 7]");
}

@test:Config { }
function testIsSorted6() {
    boolean result = isSorted([1, 3, 2, 4, 5, 6, 7]);
    test:assertFalse(result, msg = "Test failed for [1, 3, 2, 4, 5, 6, 7]");
}

@test:Config { }
function testIsSorted7() {
    boolean result = isSorted([]);
    test:assertTrue(result, msg = "Test failed for []");
}

@test:Config { }
function testIsSorted8() {
    boolean result = isSorted([1]);
    test:assertTrue(result, msg = "Test failed for [1]");
}

@test:Config { }
function testIsSorted9() {
    boolean result = isSorted([3, 2, 1]);
    test:assertFalse(result, msg = "Test failed for [3, 2, 1]");
}

@test:Config { }
function testIsSorted10() {
    boolean result = isSorted([1, 2, 2, 2, 3, 4]);
    test:assertFalse(result, msg = "Test failed for [1, 2, 2, 2, 3, 4]");
}

@test:Config { }
function testIsSorted11() {
    boolean result = isSorted([1, 2, 3, 3, 3, 4]);
    test:assertFalse(result, msg = "Test failed for [1, 2, 3, 3, 3, 4]");
}

@test:Config { }
function testIsSorted12() {
    boolean result = isSorted([1, 2, 2, 3, 3, 4]);
    test:assertTrue(result, msg = "Test failed for [1, 2, 2, 3, 3, 4]");
}

@test:Config { }
function testIsSorted13() {
    boolean result = isSorted([1, 2, 3, 4]);
    test:assertTrue(result, msg = "Test failed for [1, 2, 3, 4]");
}