import ballerina/test;

@test:Config { }
function testSumSquares1() {
    test:assertEquals(sumSquares([1, 2, 3]), 6, msg = "Failed for [1, 2, 3]");
}

@test:Config { }
function testSumSquares2() {
    test:assertEquals(sumSquares([1, 4, 9]), 14, msg = "Failed for [1, 4, 9]");
}

@test:Config { }
function testSumSquares3() {
    test:assertEquals(sumSquares([]), 0, msg = "Failed for empty array");
}

@test:Config { }
function testSumSquares4() {
    test:assertEquals(sumSquares([1, 1, 1, 1, 1, 1, 1, 1, 1]), 9, msg = "Failed for [1, 1, 1, 1, 1, 1, 1, 1, 1]");
}

@test:Config { }
function testSumSquares5() {
    test:assertEquals(sumSquares([-1, -1, -1, -1, -1, -1, -1, -1, -1]), -3, msg = "Failed for [-1, -1, -1, -1, -1, -1, -1, -1, -1]");
}

@test:Config { }
function testSumSquares6() {
    test:assertEquals(sumSquares([0]), 0, msg = "Failed for [0]");
}

@test:Config { }
function testSumSquares7() {
    test:assertEquals(sumSquares([-1, -5, 2, -1, -5]), -126, msg = "Failed for [-1, -5, 2, -1, -5]");
}

@test:Config { }
function testSumSquares8() {
    test:assertEquals(sumSquares([-56, -99, 1, 0, -2]), 3030, msg = "Failed for [-56, -99, 1, 0, -2]");
}

@test:Config { }
function testSumSquares9() {
    test:assertEquals(sumSquares([-1, 0, 0, 0, 0, 0, 0, 0, -1]), 0, msg = "Failed for [-1, 0, 0, 0, 0, 0, 0, 0, -1]");
}

@test:Config { }
function testSumSquares10() {
    test:assertEquals(sumSquares([-16, -9, -2, 36, 36, 26, -20, 25, -40, 20, -4, 12, -26, 35, 37]), -14196, msg = "Failed for large array test case 1");
}

@test:Config { }
function testSumSquares11() {
    test:assertEquals(sumSquares([-1, -3, 17, -1, -15, 13, -1, 14, -14, -12, -5, 14, -14, 6, 13, 11, 16, 16, 4, 10]), -1448, msg = "Failed for large array test case 2");
}