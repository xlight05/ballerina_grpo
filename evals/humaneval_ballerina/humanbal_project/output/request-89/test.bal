import ballerina/test;

@test:Config { }
function testAnyInt1() {
    boolean result = anyInt(2, 3, 1);
    test:assertTrue(result, msg = "anyInt(2, 3, 1) should return true");
}

@test:Config { }
function testAnyInt2() {
    boolean result = anyInt(2.5, 2, 3);
    test:assertFalse(result, msg = "anyInt(2.5, 2, 3) should return false");
}

@test:Config { }
function testAnyInt3() {
    boolean result = anyInt(1.5, 5, 3.5);
    test:assertFalse(result, msg = "anyInt(1.5, 5, 3.5) should return false");
}

@test:Config { }
function testAnyInt4() {
    boolean result = anyInt(2, 6, 2);
    test:assertFalse(result, msg = "anyInt(2, 6, 2) should return false");
}

@test:Config { }
function testAnyInt5() {
    boolean result = anyInt(4, 2, 2);
    test:assertTrue(result, msg = "anyInt(4, 2, 2) should return true");
}

@test:Config { }
function testAnyInt6() {
    boolean result = anyInt(2.2, 2.2, 2.2);
    test:assertFalse(result, msg = "anyInt(2.2, 2.2, 2.2) should return false");
}

@test:Config { }
function testAnyInt7() {
    boolean result = anyInt(-4, 6, 2);
    test:assertTrue(result, msg = "anyInt(-4, 6, 2) should return true");
}

@test:Config { }
function testAnyInt8() {
    boolean result = anyInt(2, 1, 1);
    test:assertTrue(result, msg = "anyInt(2, 1, 1) should return true");
}

@test:Config { }
function testAnyInt9() {
    boolean result = anyInt(3, 4, 7);
    test:assertTrue(result, msg = "anyInt(3, 4, 7) should return true");
}

@test:Config { }
function testAnyInt10() {
    boolean result = anyInt(3.0, 4, 7);
    test:assertFalse(result, msg = "anyInt(3.0, 4, 7) should return false");
}