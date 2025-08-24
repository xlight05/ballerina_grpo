import ballerina/test;

@test:Config { }
function testBelowThreshold1() {
    boolean result = belowThreshold([1, 2, 4, 10], 100);
    test:assertTrue(result, msg = "Test case 1 failed");
}

@test:Config { }
function testBelowThreshold2() {
    boolean result = belowThreshold([1, 20, 4, 10], 5);
    test:assertFalse(result, msg = "Test case 2 failed");
}

@test:Config { }
function testBelowThreshold3() {
    boolean result = belowThreshold([1, 20, 4, 10], 21);
    test:assertTrue(result, msg = "Test case 3 failed");
}

@test:Config { }
function testBelowThreshold4() {
    boolean result = belowThreshold([1, 20, 4, 10], 22);
    test:assertTrue(result, msg = "Test case 4 failed");
}

@test:Config { }
function testBelowThreshold5() {
    boolean result = belowThreshold([1, 8, 4, 10], 11);
    test:assertTrue(result, msg = "Test case 5 failed");
}

@test:Config { }
function testBelowThreshold6() {
    boolean result = belowThreshold([1, 8, 4, 10], 10);
    test:assertFalse(result, msg = "Test case 6 failed");
}