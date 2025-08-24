import ballerina/test;

@test:Config { }
function testLargestSmallestIntegers1() {
    [int?, int?] result = largestSmallestIntegers([2, 4, 1, 3, 5, 7]);
    test:assertEquals(result, [(), 1], msg = "Test case 1 failed");
}

@test:Config { }
function testLargestSmallestIntegers2() {
    [int?, int?] result = largestSmallestIntegers([2, 4, 1, 3, 5, 7, 0]);
    test:assertEquals(result, [(), 1], msg = "Test case 2 failed");
}

@test:Config { }
function testLargestSmallestIntegers3() {
    [int?, int?] result = largestSmallestIntegers([1, 3, 2, 4, 5, 6, -2]);
    test:assertEquals(result, [-2, 1], msg = "Test case 3 failed");
}

@test:Config { }
function testLargestSmallestIntegers4() {
    [int?, int?] result = largestSmallestIntegers([4, 5, 3, 6, 2, 7, -7]);
    test:assertEquals(result, [-7, 2], msg = "Test case 4 failed");
}

@test:Config { }
function testLargestSmallestIntegers5() {
    [int?, int?] result = largestSmallestIntegers([7, 3, 8, 4, 9, 2, 5, -9]);
    test:assertEquals(result, [-9, 2], msg = "Test case 5 failed");
}

@test:Config { }
function testLargestSmallestIntegers6() {
    [int?, int?] result = largestSmallestIntegers([]);
    test:assertEquals(result, [(), ()], msg = "Test case 6 failed");
}

@test:Config { }
function testLargestSmallestIntegers7() {
    [int?, int?] result = largestSmallestIntegers([0]);
    test:assertEquals(result, [(), ()], msg = "Test case 7 failed");
}

@test:Config { }
function testLargestSmallestIntegers8() {
    [int?, int?] result = largestSmallestIntegers([-1, -3, -5, -6]);
    test:assertEquals(result, [-1, ()], msg = "Test case 8 failed");
}

@test:Config { }
function testLargestSmallestIntegers9() {
    [int?, int?] result = largestSmallestIntegers([-1, -3, -5, -6, 0]);
    test:assertEquals(result, [-1, ()], msg = "Test case 9 failed");
}

@test:Config { }
function testLargestSmallestIntegers10() {
    [int?, int?] result = largestSmallestIntegers([-6, -4, -4, -3, 1]);
    test:assertEquals(result, [-3, 1], msg = "Test case 10 failed");
}

@test:Config { }
function testLargestSmallestIntegers11() {
    [int?, int?] result = largestSmallestIntegers([-6, -4, -4, -3, -100, 1]);
    test:assertEquals(result, [-3, 1], msg = "Test case 11 failed");
}