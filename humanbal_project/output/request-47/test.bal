import ballerina/test;

@test:Config { }
function testModp1() {
    int result = modp(3, 5);
    test:assertEquals(result, 3, msg = "modp(3, 5) should return 3");
}

@test:Config { }
function testModp2() {
    int result = modp(1101, 101);
    test:assertEquals(result, 2, msg = "modp(1101, 101) should return 2");
}

@test:Config { }
function testModp3() {
    int result = modp(0, 101);
    test:assertEquals(result, 1, msg = "modp(0, 101) should return 1");
}

@test:Config { }
function testModp4() {
    int result = modp(3, 11);
    test:assertEquals(result, 8, msg = "modp(3, 11) should return 8");
}

@test:Config { }
function testModp5() {
    int result = modp(100, 101);
    test:assertEquals(result, 1, msg = "modp(100, 101) should return 1");
}

@test:Config { }
function testModp6() {
    int result = modp(30, 5);
    test:assertEquals(result, 4, msg = "modp(30, 5) should return 4");
}

@test:Config { }
function testModp7() {
    int result = modp(31, 5);
    test:assertEquals(result, 3, msg = "modp(31, 5) should return 3");
}