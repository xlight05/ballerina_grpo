import ballerina/test;

@test:Config { }
function testMaximum1() {
    int[] result = maximum([-3, -4, 5], 3);
    test:assertEquals(result, [-4, -3, 5], msg = "Test case 1 failed");
}

@test:Config { }
function testMaximum2() {
    int[] result = maximum([4, -4, 4], 2);
    test:assertEquals(result, [4, 4], msg = "Test case 2 failed");
}

@test:Config { }
function testMaximum3() {
    int[] result = maximum([-3, 2, 1, 2, -1, -2, 1], 1);
    test:assertEquals(result, [2], msg = "Test case 3 failed");
}

@test:Config { }
function testMaximum4() {
    int[] result = maximum([123, -123, 20, 0, 1, 2, -3], 3);
    test:assertEquals(result, [2, 20, 123], msg = "Test case 4 failed");
}

@test:Config { }
function testMaximum5() {
    int[] result = maximum([-123, 20, 0, 1, 2, -3], 4);
    test:assertEquals(result, [0, 1, 2, 20], msg = "Test case 5 failed");
}

@test:Config { }
function testMaximum6() {
    int[] result = maximum([5, 15, 0, 3, -13, -8, 0], 7);
    test:assertEquals(result, [-13, -8, 0, 0, 3, 5, 15], msg = "Test case 6 failed");
}

@test:Config { }
function testMaximum7() {
    int[] result = maximum([-1, 0, 2, 5, 3, -10], 2);
    test:assertEquals(result, [3, 5], msg = "Test case 7 failed");
}

@test:Config { }
function testMaximum8() {
    int[] result = maximum([1, 0, 5, -7], 1);
    test:assertEquals(result, [5], msg = "Test case 8 failed");
}

@test:Config { }
function testMaximum9() {
    int[] result = maximum([4, -4], 2);
    test:assertEquals(result, [-4, 4], msg = "Test case 9 failed");
}

@test:Config { }
function testMaximum10() {
    int[] result = maximum([-10, 10], 2);
    test:assertEquals(result, [-10, 10], msg = "Test case 10 failed");
}

@test:Config { }
function testMaximum11() {
    int[] result = maximum([1, 2, 3, -23, 243, -400, 0], 0);
    test:assertEquals(result, [], msg = "Test case 11 failed");
}