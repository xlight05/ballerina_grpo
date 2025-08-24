import ballerina/test;

@test:Config { }
function testHasCloseElements1() {
    boolean result = hasCloseElements([1.0, 2.0, 3.9, 4.0, 5.0, 2.2], 0.3);
    test:assertTrue(result, msg = "Expected true for numbers with close elements");
}

@test:Config { }
function testHasCloseElements2() {
    boolean result = hasCloseElements([1.0, 2.0, 3.9, 4.0, 5.0, 2.2], 0.05);
    test:assertFalse(result, msg = "Expected false for numbers without close elements");
}

@test:Config { }
function testHasCloseElements3() {
    boolean result = hasCloseElements([1.0, 2.0, 5.9, 4.0, 5.0], 0.95);
    test:assertTrue(result, msg = "Expected true for numbers with close elements");
}

@test:Config { }
function testHasCloseElements4() {
    boolean result = hasCloseElements([1.0, 2.0, 5.9, 4.0, 5.0], 0.8);
    test:assertFalse(result, msg = "Expected false for numbers without close elements");
}

@test:Config { }
function testHasCloseElements5() {
    boolean result = hasCloseElements([1.0, 2.0, 3.0, 4.0, 5.0, 2.0], 0.1);
    test:assertTrue(result, msg = "Expected true for numbers with close elements");
}

@test:Config { }
function testHasCloseElements6() {
    boolean result = hasCloseElements([1.1, 2.2, 3.1, 4.1, 5.1], 1.0);
    test:assertTrue(result, msg = "Expected true for numbers with close elements");
}

@test:Config { }
function testHasCloseElements7() {
    boolean result = hasCloseElements([1.1, 2.2, 3.1, 4.1, 5.1], 0.5);
    test:assertFalse(result, msg = "Expected false for numbers without close elements");
}