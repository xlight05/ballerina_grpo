import ballerina/test;

@test:Config { }
function testEvenOddCount1() {
    int[] result = evenOddCount(7);
    int[] expected = [0, 1];
    test:assertEquals(result, expected);
}

@test:Config { }
function testEvenOddCount2() {
    int[] result = evenOddCount(-78);
    int[] expected = [1, 1];
    test:assertEquals(result, expected);
}

@test:Config { }
function testEvenOddCount3() {
    int[] result = evenOddCount(3452);
    int[] expected = [2, 2];
    test:assertEquals(result, expected);
}

@test:Config { }
function testEvenOddCount4() {
    int[] result = evenOddCount(346211);
    int[] expected = [3, 3];
    test:assertEquals(result, expected);
}

@test:Config { }
function testEvenOddCount5() {
    int[] result = evenOddCount(-345821);
    int[] expected = [3, 3];
    test:assertEquals(result, expected);
}

@test:Config { }
function testEvenOddCount6() {
    int[] result = evenOddCount(-2);
    int[] expected = [1, 0];
    test:assertEquals(result, expected);
}

@test:Config { }
function testEvenOddCount7() {
    int[] result = evenOddCount(-45347);
    int[] expected = [2, 3];
    test:assertEquals(result, expected);
}

@test:Config { }
function testEvenOddCount8() {
    int[] result = evenOddCount(0);
    int[] expected = [1, 0];
    test:assertEquals(result, expected);
}