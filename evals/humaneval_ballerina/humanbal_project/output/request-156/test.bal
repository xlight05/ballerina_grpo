import ballerina/test;

@test:Config { }
function testSolve1() {
    string result = solve("AsDf");
    test:assertEquals(result, "aSdF", msg = "Failed for input 'AsDf'");
}

@test:Config { }
function testSolve2() {
    string result = solve("1234");
    test:assertEquals(result, "4321", msg = "Failed for input '1234'");
}

@test:Config { }
function testSolve3() {
    string result = solve("ab");
    test:assertEquals(result, "AB", msg = "Failed for input 'ab'");
}

@test:Config { }
function testSolve4() {
    string result = solve("#a@C");
    test:assertEquals(result, "#A@c", msg = "Failed for input '#a@C'");
}

@test:Config { }
function testSolve5() {
    string result = solve("#AsdfW^45");
    test:assertEquals(result, "#aSDFw^45", msg = "Failed for input '#AsdfW^45'");
}

@test:Config { }
function testSolve6() {
    string result = solve("#6@2");
    test:assertEquals(result, "2@6#", msg = "Failed for input '#6@2'");
}

@test:Config { }
function testSolve7() {
    string result = solve("#$a^D");
    test:assertEquals(result, "#$A^d", msg = "Failed for input '#$a^D'");
}

@test:Config { }
function testSolve8() {
    string result = solve("#ccc");
    test:assertEquals(result, "#CCC", msg = "Failed for input '#ccc'");
}