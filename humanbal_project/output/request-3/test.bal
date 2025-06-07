import ballerina/test;

@test:Config { }
function testBelowZeroEmpty() {
    boolean result = belowZero([]);
    test:assertEquals(result, false, msg = "Empty array test failed");
}

@test:Config { }
function testBelowZeroBalanced() {
    boolean result = belowZero([1, 2, -3, 1, 2, -3]);
    test:assertEquals(result, false, msg = "Balanced operations test failed");
}

@test:Config { }
function testBelowZeroNegative() {
    boolean result = belowZero([1, 2, -4, 5, 6]);
    test:assertEquals(result, true, msg = "Goes negative test failed");
}

@test:Config { }
function testBelowZeroAlternatingBalanced() {
    boolean result = belowZero([1, -1, 2, -2, 5, -5, 4, -4]);
    test:assertEquals(result, false, msg = "Alternating balanced test failed");
}

@test:Config { }
function testBelowZeroAlternatingNegative() {
    boolean result = belowZero([1, -1, 2, -2, 5, -5, 4, -5]);
    test:assertEquals(result, true, msg = "Alternating negative test failed");
}

@test:Config { }
function testBelowZeroEarlyNegative() {
    boolean result = belowZero([1, -2, 2, -2, 5, -5, 4, -4]);
    test:assertEquals(result, true, msg = "Early negative test failed");
}