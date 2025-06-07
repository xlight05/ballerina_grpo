import ballerina/test;

@test:Config { }
function testCorrectBracketing1() {
    test:assertEquals(correctBracketing("()"), true);
}

@test:Config { }
function testCorrectBracketing2() {
    test:assertEquals(correctBracketing("(()())"), true);
}

@test:Config { }
function testCorrectBracketing3() {
    test:assertEquals(correctBracketing("()()(()())()"), true);
}

@test:Config { }
function testCorrectBracketing4() {
    test:assertEquals(correctBracketing("()()((()()())())(()()(()))"), true);
}

@test:Config { }
function testCorrectBracketing5() {
    test:assertEquals(correctBracketing("((()())))"), false);
}

@test:Config { }
function testCorrectBracketing6() {
    test:assertEquals(correctBracketing(")(()"), false);
}

@test:Config { }
function testCorrectBracketing7() {
    test:assertEquals(correctBracketing("("), false);
}

@test:Config { }
function testCorrectBracketing8() {
    test:assertEquals(correctBracketing("(((("), false);
}

@test:Config { }
function testCorrectBracketing9() {
    test:assertEquals(correctBracketing(")"), false);
}

@test:Config { }
function testCorrectBracketing10() {
    test:assertEquals(correctBracketing("(()"), false);
}

@test:Config { }
function testCorrectBracketing11() {
    test:assertEquals(correctBracketing("()()(()())())(()"), false);
}

@test:Config { }
function testCorrectBracketing12() {
    test:assertEquals(correctBracketing("()()(()())()))()"), false);
}