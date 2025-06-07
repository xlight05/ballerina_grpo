import ballerina/test;

@test:Config { }
function testChooseNum1() {
    test:assertEquals(chooseNum(12, 15), 14, msg = "Failed for range [12, 15]");
}

@test:Config { }
function testChooseNum2() {
    test:assertEquals(chooseNum(13, 12), -1, msg = "Failed for invalid range [13, 12]");
}

@test:Config { }
function testChooseNum3() {
    test:assertEquals(chooseNum(33, 12354), 12354, msg = "Failed for range [33, 12354]");
}

@test:Config { }
function testChooseNum4() {
    test:assertEquals(chooseNum(5234, 5233), -1, msg = "Failed for invalid range [5234, 5233]");
}

@test:Config { }
function testChooseNum5() {
    test:assertEquals(chooseNum(6, 29), 28, msg = "Failed for range [6, 29]");
}

@test:Config { }
function testChooseNum6() {
    test:assertEquals(chooseNum(27, 10), -1, msg = "Failed for invalid range [27, 10]");
}

@test:Config { }
function testChooseNum7() {
    test:assertEquals(chooseNum(7, 7), -1, msg = "Failed for range [7, 7]");
}

@test:Config { }
function testChooseNum8() {
    test:assertEquals(chooseNum(546, 546), 546, msg = "Failed for range [546, 546]");
}