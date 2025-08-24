import ballerina/test;

@test:Config { }
function testRightAngleTriangle1() {
    boolean result = rightAngleTriangle(3, 4, 5);
    test:assertTrue(result, msg = "rightAngleTriangle(3, 4, 5) should return true");
}

@test:Config { }
function testRightAngleTriangle2() {
    boolean result = rightAngleTriangle(1, 2, 3);
    test:assertFalse(result, msg = "rightAngleTriangle(1, 2, 3) should return false");
}

@test:Config { }
function testRightAngleTriangle3() {
    boolean result = rightAngleTriangle(10, 6, 8);
    test:assertTrue(result, msg = "rightAngleTriangle(10, 6, 8) should return true");
}

@test:Config { }
function testRightAngleTriangle4() {
    boolean result = rightAngleTriangle(2, 2, 2);
    test:assertFalse(result, msg = "rightAngleTriangle(2, 2, 2) should return false");
}

@test:Config { }
function testRightAngleTriangle5() {
    boolean result = rightAngleTriangle(7, 24, 25);
    test:assertTrue(result, msg = "rightAngleTriangle(7, 24, 25) should return true");
}

@test:Config { }
function testRightAngleTriangle6() {
    boolean result = rightAngleTriangle(10, 5, 7);
    test:assertFalse(result, msg = "rightAngleTriangle(10, 5, 7) should return false");
}

@test:Config { }
function testRightAngleTriangle7() {
    boolean result = rightAngleTriangle(5, 12, 13);
    test:assertTrue(result, msg = "rightAngleTriangle(5, 12, 13) should return true");
}

@test:Config { }
function testRightAngleTriangle8() {
    boolean result = rightAngleTriangle(15, 8, 17);
    test:assertTrue(result, msg = "rightAngleTriangle(15, 8, 17) should return true");
}

@test:Config { }
function testRightAngleTriangle9() {
    boolean result = rightAngleTriangle(48, 55, 73);
    test:assertTrue(result, msg = "rightAngleTriangle(48, 55, 73) should return true");
}

@test:Config { }
function testRightAngleTriangle10() {
    boolean result = rightAngleTriangle(1, 1, 1);
    test:assertFalse(result, msg = "rightAngleTriangle(1, 1, 1) should return false");
}

@test:Config { }
function testRightAngleTriangle11() {
    boolean result = rightAngleTriangle(2, 2, 10);
    test:assertFalse(result, msg = "rightAngleTriangle(2, 2, 10) should return false");
}