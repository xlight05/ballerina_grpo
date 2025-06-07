import ballerina/test;

@test:Config { }
function testWillItFlyBalancedAndLightEnough() {
    boolean result = willItFly([3, 2, 3], 9);
    test:assertTrue(result, msg = "Should return true for balanced array with sum <= max weight");
}

@test:Config { }
function testWillItFlyUnbalanced() {
    boolean result = willItFly([1, 2], 5);
    test:assertFalse(result, msg = "Should return false for unbalanced array");
}

@test:Config { }
function testWillItFlySingleElement() {
    boolean result = willItFly([3], 5);
    test:assertTrue(result, msg = "Should return true for single element array");
}

@test:Config { }
function testWillItFlyBalancedButTooHeavy() {
    boolean result = willItFly([3, 2, 3], 1);
    test:assertFalse(result, msg = "Should return false for balanced array with sum > max weight");
}

@test:Config { }
function testWillItFlyUnbalancedThreeElements() {
    boolean result = willItFly([1, 2, 3], 6);
    test:assertFalse(result, msg = "Should return false for unbalanced array");
}

@test:Config { }
function testWillItFlySingleElementExactWeight() {
    boolean result = willItFly([5], 5);
    test:assertTrue(result, msg = "Should return true for single element array with exact weight");
}