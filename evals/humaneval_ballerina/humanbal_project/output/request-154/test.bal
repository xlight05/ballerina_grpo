import ballerina/test;

@test:Config { }
function testEat1() {
    int[] result = eat(5, 6, 10);
    int[] expected = [11, 4];
    test:assertEquals(result, expected, msg = "Test case 1 failed");
}

@test:Config { }
function testEat2() {
    int[] result = eat(4, 8, 9);
    int[] expected = [12, 1];
    test:assertEquals(result, expected, msg = "Test case 2 failed");
}

@test:Config { }
function testEat3() {
    int[] result = eat(1, 10, 10);
    int[] expected = [11, 0];
    test:assertEquals(result, expected, msg = "Test case 3 failed");
}

@test:Config { }
function testEat4() {
    int[] result = eat(2, 11, 5);
    int[] expected = [7, 0];
    test:assertEquals(result, expected, msg = "Test case 4 failed");
}

@test:Config { }
function testEat5() {
    int[] result = eat(4, 5, 7);
    int[] expected = [9, 2];
    test:assertEquals(result, expected, msg = "Test case 5 failed");
}

@test:Config { }
function testEat6() {
    int[] result = eat(4, 5, 1);
    int[] expected = [5, 0];
    test:assertEquals(result, expected, msg = "Test case 6 failed");
}