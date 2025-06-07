import ballerina/test;

@test:Config { }
function testSumSquares1() {
    test:assertEquals(sumSquares([1.0, 2.0, 3.0]), 14);
}

@test:Config { }
function testSumSquares2() {
    test:assertEquals(sumSquares([1.0, 2.0, 3.0]), 14);
}

@test:Config { }
function testSumSquares3() {
    test:assertEquals(sumSquares([1.0, 3.0, 5.0, 7.0]), 84);
}

@test:Config { }
function testSumSquares4() {
    test:assertEquals(sumSquares([1.4, 4.2, 0.0]), 29);
}

@test:Config { }
function testSumSquares5() {
    test:assertEquals(sumSquares([-2.4, 1.0, 1.0]), 6);
}

@test:Config { }
function testSumSquares6() {
    test:assertEquals(sumSquares([100.0, 1.0, 15.0, 2.0]), 10230);
}

@test:Config { }
function testSumSquares7() {
    test:assertEquals(sumSquares([10000.0, 10000.0]), 200000000);
}

@test:Config { }
function testSumSquares8() {
    test:assertEquals(sumSquares([-1.4, 4.6, 6.3]), 75);
}

@test:Config { }
function testSumSquares9() {
    test:assertEquals(sumSquares([-1.4, 17.9, 18.9, 19.9]), 1086);
}

@test:Config { }
function testSumSquares10() {
    test:assertEquals(sumSquares([0.0]), 0);
}

@test:Config { }
function testSumSquares11() {
    test:assertEquals(sumSquares([-1.0]), 1);
}

@test:Config { }
function testSumSquares12() {
    test:assertEquals(sumSquares([-1.0, 1.0, 0.0]), 2);
}