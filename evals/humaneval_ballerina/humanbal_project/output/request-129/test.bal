import ballerina/test;

@test:Config { }
function testIsNested1() {
    test:assertTrue(isNested("[[]]"), msg = "Failed for [[]]");
}

@test:Config { }
function testIsNested2() {
    test:assertFalse(isNested("[]]]]]]][[[[[]"), msg = "Failed for []]]]]]][[[[[]");
}

@test:Config { }
function testIsNested3() {
    test:assertFalse(isNested("[][]"), msg = "Failed for [][]");
}

@test:Config { }
function testIsNested4() {
    test:assertFalse(isNested("[]"), msg = "Failed for []");
}

@test:Config { }
function testIsNested5() {
    test:assertTrue(isNested("[[[[]]]]"), msg = "Failed for [[[[]]]]");
}

@test:Config { }
function testIsNested6() {
    test:assertFalse(isNested("[]]]]]]]]]]"), msg = "Failed for []]]]]]]]]]");
}

@test:Config { }
function testIsNested7() {
    test:assertTrue(isNested("[][][[]]"), msg = "Failed for [][][[]]");
}

@test:Config { }
function testIsNested8() {
    test:assertFalse(isNested("[[]"), msg = "Failed for [[]");
}

@test:Config { }
function testIsNested9() {
    test:assertFalse(isNested("[]]"), msg = "Failed for []]");
}

@test:Config { }
function testIsNested10() {
    test:assertTrue(isNested("[[]][["), msg = "Failed for [[]][[");
}

@test:Config { }
function testIsNested11() {
    test:assertTrue(isNested("[[][]]"), msg = "Failed for [[][]]");
}

@test:Config { }
function testIsNested12() {
    test:assertFalse(isNested(""), msg = "Failed for empty string");
}

@test:Config { }
function testIsNested13() {
    test:assertFalse(isNested("[[[[[[[["), msg = "Failed for [[[[[[[[");
}

@test:Config { }
function testIsNested14() {
    test:assertFalse(isNested("]]]]]]]]"), msg = "Failed for ]]]]]]]]");
}