import ballerina/test;

@test:Config { }
function testClosestInteger1() {
    int result = closestInteger("10");
    test:assertEquals(result, 10, msg = "Failed for input '10'");
}

@test:Config { }
function testClosestInteger2() {
    int result = closestInteger("14.5");
    test:assertEquals(result, 15, msg = "Failed for input '14.5'");
}

@test:Config { }
function testClosestInteger3() {
    int result = closestInteger("-15.5");
    test:assertEquals(result, -16, msg = "Failed for input '-15.5'");
}

@test:Config { }
function testClosestInteger4() {
    int result = closestInteger("15.3");
    test:assertEquals(result, 15, msg = "Failed for input '15.3'");
}

@test:Config { }
function testClosestInteger5() {
    int result = closestInteger("0");
    test:assertEquals(result, 0, msg = "Failed for input '0'");
}