import ballerina/test;

@test:Config { }
function testIsSimplePower1() {
    test:assertEquals(isSimplePower(16, 2), true, msg = "16 should be a simple power of 2");
}

@test:Config { }
function testIsSimplePower2() {
    test:assertEquals(isSimplePower(143214, 16), false, msg = "143214 should not be a simple power of 16");
}

@test:Config { }
function testIsSimplePower3() {
    test:assertEquals(isSimplePower(4, 2), true, msg = "4 should be a simple power of 2");
}

@test:Config { }
function testIsSimplePower4() {
    test:assertEquals(isSimplePower(9, 3), true, msg = "9 should be a simple power of 3");
}

@test:Config { }
function testIsSimplePower5() {
    test:assertEquals(isSimplePower(16, 4), true, msg = "16 should be a simple power of 4");
}

@test:Config { }
function testIsSimplePower6() {
    test:assertEquals(isSimplePower(24, 2), false, msg = "24 should not be a simple power of 2");
}

@test:Config { }
function testIsSimplePower7() {
    test:assertEquals(isSimplePower(128, 4), false, msg = "128 should not be a simple power of 4");
}

@test:Config { }
function testIsSimplePower8() {
    test:assertEquals(isSimplePower(12, 6), false, msg = "12 should not be a simple power of 6");
}

@test:Config { }
function testIsSimplePower9() {
    test:assertEquals(isSimplePower(1, 1), true, msg = "1 should be a simple power of 1");
}

@test:Config { }
function testIsSimplePower10() {
    test:assertEquals(isSimplePower(1, 12), true, msg = "1 should be a simple power of 12");
}