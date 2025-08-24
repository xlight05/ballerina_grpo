import ballerina/test;

@test:Config { }
function testSolve1() {
    string result = solve(1000);
    test:assertEquals(result, "1", msg = "Failed for N=1000");
}

@test:Config { }
function testSolve2() {
    string result = solve(150);
    test:assertEquals(result, "110", msg = "Failed for N=150");
}

@test:Config { }
function testSolve3() {
    string result = solve(147);
    test:assertEquals(result, "1100", msg = "Failed for N=147");
}

@test:Config { }
function testSolve4() {
    string result = solve(333);
    test:assertEquals(result, "1001", msg = "Failed for N=333");
}

@test:Config { }
function testSolve5() {
    string result = solve(963);
    test:assertEquals(result, "10010", msg = "Failed for N=963");
}