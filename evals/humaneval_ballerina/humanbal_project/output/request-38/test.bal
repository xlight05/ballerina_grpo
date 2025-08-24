import ballerina/test;

@test:Config { }
function testTriplesSumToZero1() {
    test:assertEquals(triplesSumToZero([1, 3, 5, 0]), false, msg = "Test case 1 failed");
}

@test:Config { }
function testTriplesSumToZero2() {
    test:assertEquals(triplesSumToZero([1, 3, 5, -1]), false, msg = "Test case 2 failed");
}

@test:Config { }
function testTriplesSumToZero3() {
    test:assertEquals(triplesSumToZero([1, 3, -2, 1]), true, msg = "Test case 3 failed");
}

@test:Config { }
function testTriplesSumToZero4() {
    test:assertEquals(triplesSumToZero([1, 2, 3, 7]), false, msg = "Test case 4 failed");
}

@test:Config { }
function testTriplesSumToZero5() {
    test:assertEquals(triplesSumToZero([1, 2, 5, 7]), false, msg = "Test case 5 failed");
}

@test:Config { }
function testTriplesSumToZero6() {
    test:assertEquals(triplesSumToZero([2, 4, -5, 3, 9, 7]), true, msg = "Test case 6 failed");
}

@test:Config { }
function testTriplesSumToZero7() {
    test:assertEquals(triplesSumToZero([1]), false, msg = "Test case 7 failed");
}

@test:Config { }
function testTriplesSumToZero8() {
    test:assertEquals(triplesSumToZero([1, 3, 5, -100]), false, msg = "Test case 8 failed");
}

@test:Config { }
function testTriplesSumToZero9() {
    test:assertEquals(triplesSumToZero([100, 3, 5, -100]), false, msg = "Test case 9 failed");
}