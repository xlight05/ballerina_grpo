import ballerina/test;

@test:Config { }
function testSimplify1() {
    test:assertEquals(simplify("1/5", "5/1"), true);
}

@test:Config { }
function testSimplify2() {
    test:assertEquals(simplify("1/6", "2/1"), false);
}

@test:Config { }
function testSimplify3() {
    test:assertEquals(simplify("5/1", "3/1"), true);
}

@test:Config { }
function testSimplify4() {
    test:assertEquals(simplify("7/10", "10/2"), false);
}

@test:Config { }
function testSimplify5() {
    test:assertEquals(simplify("2/10", "50/10"), true);
}

@test:Config { }
function testSimplify6() {
    test:assertEquals(simplify("7/2", "4/2"), true);
}

@test:Config { }
function testSimplify7() {
    test:assertEquals(simplify("11/6", "6/1"), true);
}

@test:Config { }
function testSimplify8() {
    test:assertEquals(simplify("2/3", "5/2"), false);
}

@test:Config { }
function testSimplify9() {
    test:assertEquals(simplify("5/2", "3/5"), false);
}

@test:Config { }
function testSimplify10() {
    test:assertEquals(simplify("2/4", "8/4"), true);
}

@test:Config { }
function testSimplify11() {
    test:assertEquals(simplify("2/4", "4/2"), true);
}

@test:Config { }
function testSimplify12() {
    test:assertEquals(simplify("1/5", "5/1"), true);
}

@test:Config { }
function testSimplify13() {
    test:assertEquals(simplify("1/5", "1/5"), false);
}