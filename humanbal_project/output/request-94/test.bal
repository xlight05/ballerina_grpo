import ballerina/test;

@test:Config { }
function testMultiply1() {
    int result = multiply(148, 412);
    test:assertEquals(result, 16, msg = "multiply(148, 412) should return 16");
}

@test:Config { }
function testMultiply2() {
    int result = multiply(19, 28);
    test:assertEquals(result, 72, msg = "multiply(19, 28) should return 72");
}

@test:Config { }
function testMultiply3() {
    int result = multiply(2020, 1851);
    test:assertEquals(result, 0, msg = "multiply(2020, 1851) should return 0");
}

@test:Config { }
function testMultiply4() {
    int result = multiply(14, -15);
    test:assertEquals(result, 20, msg = "multiply(14, -15) should return 20");
}

@test:Config { }
function testMultiply5() {
    int result = multiply(76, 67);
    test:assertEquals(result, 42, msg = "multiply(76, 67) should return 42");
}

@test:Config { }
function testMultiply6() {
    int result = multiply(17, 27);
    test:assertEquals(result, 49, msg = "multiply(17, 27) should return 49");
}

@test:Config { }
function testMultiply7() {
    int result = multiply(0, 1);
    test:assertEquals(result, 0, msg = "multiply(0, 1) should return 0");
}

@test:Config { }
function testMultiply8() {
    int result = multiply(0, 0);
    test:assertEquals(result, 0, msg = "multiply(0, 0) should return 0");
}