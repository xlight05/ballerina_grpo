import ballerina/test;

@test:Config { }
function testPairsSumToZero1() {
    test:assertEquals(pairsSumToZero([1, 3, 5, 0]), false, msg = "Test case 1 failed");
}

@test:Config { }
function testPairsSumToZero2() {
    test:assertEquals(pairsSumToZero([1, 3, -2, 1]), false, msg = "Test case 2 failed");
}

@test:Config { }
function testPairsSumToZero3() {
    test:assertEquals(pairsSumToZero([1, 2, 3, 7]), false, msg = "Test case 3 failed");
}

@test:Config { }
function testPairsSumToZero4() {
    test:assertEquals(pairsSumToZero([2, 4, -5, 3, 5, 7]), true, msg = "Test case 4 failed");
}

@test:Config { }
function testPairsSumToZero5() {
    test:assertEquals(pairsSumToZero([1]), false, msg = "Test case 5 failed");
}

@test:Config { }
function testPairsSumToZero6() {
    test:assertEquals(pairsSumToZero([-3, 9, -1, 3, 2, 30]), true, msg = "Test case 6 failed");
}

@test:Config { }
function testPairsSumToZero7() {
    test:assertEquals(pairsSumToZero([-3, 9, -1, 3, 2, 31]), true, msg = "Test case 7 failed");
}

@test:Config { }
function testPairsSumToZero8() {
    test:assertEquals(pairsSumToZero([-3, 9, -1, 4, 2, 30]), false, msg = "Test case 8 failed");
}

@test:Config { }
function testPairsSumToZero9() {
    test:assertEquals(pairsSumToZero([-3, 9, -1, 4, 2, 31]), false, msg = "Test case 9 failed");
}