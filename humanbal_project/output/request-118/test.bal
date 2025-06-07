import ballerina/test;

@test:Config { }
function testSolution1() {
    int result = solution([5, 8, 7, 1]);
    test:assertEquals(result, 12, msg = "Failed for [5, 8, 7, 1]");
}

@test:Config { }
function testSolution2() {
    int result = solution([3, 3, 3, 3, 3]);
    test:assertEquals(result, 9, msg = "Failed for [3, 3, 3, 3, 3]");
}

@test:Config { }
function testSolution3() {
    int result = solution([30, 13, 24, 321]);
    test:assertEquals(result, 0, msg = "Failed for [30, 13, 24, 321]");
}

@test:Config { }
function testSolution4() {
    int result = solution([5, 9]);
    test:assertEquals(result, 5, msg = "Failed for [5, 9]");
}

@test:Config { }
function testSolution5() {
    int result = solution([2, 4, 8]);
    test:assertEquals(result, 0, msg = "Failed for [2, 4, 8]");
}

@test:Config { }
function testSolution6() {
    int result = solution([30, 13, 23, 32]);
    test:assertEquals(result, 23, msg = "Failed for [30, 13, 23, 32]");
}

@test:Config { }
function testSolution7() {
    int result = solution([3, 13, 2, 9]);
    test:assertEquals(result, 3, msg = "Failed for [3, 13, 2, 9]");
}