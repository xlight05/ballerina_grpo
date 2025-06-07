import ballerina/test;

@test:Config { }
function testIsCube1() {
    test:assertTrue(isCube(1), msg = "1 should be a cube");
}

@test:Config { }
function testIsCube2() {
    test:assertFalse(isCube(2), msg = "2 should not be a cube");
}

@test:Config { }
function testIsCubeNegative1() {
    test:assertTrue(isCube(-1), msg = "-1 should be a cube");
}

@test:Config { }
function testIsCube64() {
    test:assertTrue(isCube(64), msg = "64 should be a cube");
}

@test:Config { }
function testIsCube180() {
    test:assertFalse(isCube(180), msg = "180 should not be a cube");
}

@test:Config { }
function testIsCube1000() {
    test:assertTrue(isCube(1000), msg = "1000 should be a cube");
}

@test:Config { }
function testIsCube0() {
    test:assertTrue(isCube(0), msg = "0 should be a cube");
}

@test:Config { }
function testIsCube1729() {
    test:assertFalse(isCube(1729), msg = "1729 should not be a cube");
}