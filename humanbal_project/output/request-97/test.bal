import ballerina/test;

@test:Config { }
function testMakeAPile1() {
    int[] result = makeAPile(3);
    int[] expected = [3, 5, 7];
    test:assertEquals(result, expected, msg = "Test failed for n=3");
}

@test:Config { }
function testMakeAPile2() {
    int[] result = makeAPile(4);
    int[] expected = [4, 6, 8, 10];
    test:assertEquals(result, expected, msg = "Test failed for n=4");
}

@test:Config { }
function testMakeAPile3() {
    int[] result = makeAPile(5);
    int[] expected = [5, 7, 9, 11, 13];
    test:assertEquals(result, expected, msg = "Test failed for n=5");
}

@test:Config { }
function testMakeAPile4() {
    int[] result = makeAPile(6);
    int[] expected = [6, 8, 10, 12, 14, 16];
    test:assertEquals(result, expected, msg = "Test failed for n=6");
}

@test:Config { }
function testMakeAPile5() {
    int[] result = makeAPile(8);
    int[] expected = [8, 10, 12, 14, 16, 18, 20, 22];
    test:assertEquals(result, expected, msg = "Test failed for n=8");
}