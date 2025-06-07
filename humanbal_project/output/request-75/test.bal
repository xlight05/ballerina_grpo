import ballerina/test;

@test:Config { }
function testHexKey1() {
    int result = hexKey("AB");
    test:assertEquals(result, 1, msg = "Expected 1 prime hex digit");
}

@test:Config { }
function testHexKey2() {
    int result = hexKey("1077E");
    test:assertEquals(result, 2, msg = "Expected 2 prime hex digits");
}

@test:Config { }
function testHexKey3() {
    int result = hexKey("ABED1A33");
    test:assertEquals(result, 4, msg = "Expected 4 prime hex digits");
}

@test:Config { }
function testHexKey4() {
    int result = hexKey("2020");
    test:assertEquals(result, 2, msg = "Expected 2 prime hex digits");
}

@test:Config { }
function testHexKey5() {
    int result = hexKey("123456789ABCDEF0");
    test:assertEquals(result, 6, msg = "Expected 6 prime hex digits");
}

@test:Config { }
function testHexKey6() {
    int result = hexKey("112233445566778899AABBCCDDEEFF00");
    test:assertEquals(result, 12, msg = "Expected 12 prime hex digits");
}