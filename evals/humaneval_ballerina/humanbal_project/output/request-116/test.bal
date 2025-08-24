import ballerina/test;

@test:Config { }
function testMatchParens1() {
    test:assertEquals(matchParens(["()(", ")"]), "Yes", msg = "Test case 1 failed");
}

@test:Config { }
function testMatchParens2() {
    test:assertEquals(matchParens([")", ")"]), "No", msg = "Test case 2 failed");
}

@test:Config { }
function testMatchParens3() {
    test:assertEquals(matchParens(["(()(())", "())())"]), "No", msg = "Test case 3 failed");
}

@test:Config { }
function testMatchParens4() {
    test:assertEquals(matchParens([")())", "(()()("])), "Yes", msg = "Test case 4 failed");
}

@test:Config { }
function testMatchParens5() {
    test:assertEquals(matchParens(["(())))", "(()())(("])), "Yes", msg = "Test case 5 failed");
}

@test:Config { }
function testMatchParens6() {
    test:assertEquals(matchParens(["()", "())"]), "No", msg = "Test case 6 failed");
}

@test:Config { }
function testMatchParens7() {
    test:assertEquals(matchParens(["(()(", "()))()"])), "Yes", msg = "Test case 7 failed");
}

@test:Config { }
function testMatchParens8() {
    test:assertEquals(matchParens(["((((", "((())"]), "No", msg = "Test case 8 failed");
}

@test:Config { }
function testMatchParens9() {
    test:assertEquals(matchParens([")(()", "(()("]), "No", msg = "Test case 9 failed");
}

@test:Config { }
function testMatchParens10() {
    test:assertEquals(matchParens([")(", ")("]), "No", msg = "Test case 10 failed");
}

@test:Config { }
function testMatchParens11() {
    test:assertEquals(matchParens(["(", ")"]), "Yes", msg = "Test case 11 failed");
}

@test:Config { }
function testMatchParens12() {
    test:assertEquals(matchParens([")", "("]), "Yes", msg = "Test case 12 failed");
}