import ballerina/test;

@test:Config { }
function testMoveOneBall1() {
    boolean result = moveOneBall([3, 4, 5, 1, 2]);
    test:assertTrue(result, msg = "moveOneBall([3, 4, 5, 1, 2]) should return true");
}

@test:Config { }
function testMoveOneBall2() {
    boolean result = moveOneBall([3, 5, 10, 1, 2]);
    test:assertTrue(result, msg = "moveOneBall([3, 5, 10, 1, 2]) should return true");
}

@test:Config { }
function testMoveOneBall3() {
    boolean result = moveOneBall([4, 3, 1, 2]);
    test:assertFalse(result, msg = "moveOneBall([4, 3, 1, 2]) should return false");
}

@test:Config { }
function testMoveOneBall4() {
    boolean result = moveOneBall([3, 5, 4, 1, 2]);
    test:assertFalse(result, msg = "moveOneBall([3, 5, 4, 1, 2]) should return false");
}

@test:Config { }
function testMoveOneBall5() {
    boolean result = moveOneBall([]);
    test:assertTrue(result, msg = "moveOneBall([]) should return true");
}