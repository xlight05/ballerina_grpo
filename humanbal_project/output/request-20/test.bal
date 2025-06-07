import ballerina/test;

@test:Config { }
function testFindClosestElements1() {
    [float, float] result = findClosestElements([1.0, 2.0, 3.9, 4.0, 5.0, 2.2]);
    test:assertEquals(result, [3.9, 4.0], msg = "Test case 1 failed");
}

@test:Config { }
function testFindClosestElements2() {
    [float, float] result = findClosestElements([1.0, 2.0, 5.9, 4.0, 5.0]);
    test:assertEquals(result, [5.0, 5.9], msg = "Test case 2 failed");
}

@test:Config { }
function testFindClosestElements3() {
    [float, float] result = findClosestElements([1.0, 2.0, 3.0, 4.0, 5.0, 2.2]);
    test:assertEquals(result, [2.0, 2.2], msg = "Test case 3 failed");
}

@test:Config { }
function testFindClosestElements4() {
    [float, float] result = findClosestElements([1.0, 2.0, 3.0, 4.0, 5.0, 2.0]);
    test:assertEquals(result, [2.0, 2.0], msg = "Test case 4 failed");
}

@test:Config { }
function testFindClosestElements5() {
    [float, float] result = findClosestElements([1.1, 2.2, 3.1, 4.1, 5.1]);
    test:assertEquals(result, [2.2, 3.1], msg = "Test case 5 failed");
}