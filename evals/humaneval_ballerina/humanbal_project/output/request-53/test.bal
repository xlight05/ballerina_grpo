import ballerina/test;

@test:Config { }
function testCorrectBracketing1() {
    boolean result = correctBracketing("<>");
    test:assertTrue(result, msg = "correctBracketing failed for '<>'");
}

@test:Config { }
function testCorrectBracketing2() {
    boolean result = correctBracketing("<<><>>");
    test:assertTrue(result, msg = "correctBracketing failed for '<<><>>'");
}

@test:Config { }
function testCorrectBracketing3() {
    boolean result = correctBracketing("<><><<><>><>");
    test:assertTrue(result, msg = "correctBracketing failed for '<><><<><>><>'");
}

@test:Config { }
function testCorrectBracketing4() {
    boolean result = correctBracketing("<><><<<><><>><>><<><><<>>>");
    test:assertTrue(result, msg = "correctBracketing failed for '<><><<<><><>><>><<><><<>>>'");
}

@test:Config { }
function testCorrectBracketing5() {
    boolean result = correctBracketing("<<<><>>>>");
    test:assertFalse(result, msg = "correctBracketing failed for '<<<><>>>>'");
}

@test:Config { }
function testCorrectBracketing6() {
    boolean result = correctBracketing("><<>");
    test:assertFalse(result, msg = "correctBracketing failed for '><<>'");
}

@test:Config { }
function testCorrectBracketing7() {
    boolean result = correctBracketing("<");
    test:assertFalse(result, msg = "correctBracketing failed for '<'");
}

@test:Config { }
function testCorrectBracketing8() {
    boolean result = correctBracketing("<<<<");
    test:assertFalse(result, msg = "correctBracketing failed for '<<<<'");
}

@test:Config { }
function testCorrectBracketing9() {
    boolean result = correctBracketing(">");
    test:assertFalse(result, msg = "correctBracketing failed for '>'");
}

@test:Config { }
function testCorrectBracketing10() {
    boolean result = correctBracketing("<<>");
    test:assertFalse(result, msg = "correctBracketing failed for '<<>'");
}

@test:Config { }
function testCorrectBracketing11() {
    boolean result = correctBracketing("<><><<><>><>><<>");
    test:assertFalse(result, msg = "correctBracketing failed for '<><><<><>><>><<>'");
}

@test:Config { }
function testCorrectBracketing12() {
    boolean result = correctBracketing("<><><<><>><>>><>");
    test:assertFalse(result, msg = "correctBracketing failed for '<><><<><>><>>><>'");
}