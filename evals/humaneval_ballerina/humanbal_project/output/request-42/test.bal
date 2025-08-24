import ballerina/test;

@test:Config { }
function testChangeBase1() {
    test:assertEquals(changeBase(8, 3), "22", msg = "changeBase(8, 3) failed");
}

@test:Config { }
function testChangeBase2() {
    test:assertEquals(changeBase(9, 3), "100", msg = "changeBase(9, 3) failed");
}

@test:Config { }
function testChangeBase3() {
    test:assertEquals(changeBase(234, 2), "11101010", msg = "changeBase(234, 2) failed");
}

@test:Config { }
function testChangeBase4() {
    test:assertEquals(changeBase(16, 2), "10000", msg = "changeBase(16, 2) failed");
}

@test:Config { }
function testChangeBase5() {
    test:assertEquals(changeBase(8, 2), "1000", msg = "changeBase(8, 2) failed");
}

@test:Config { }
function testChangeBase6() {
    test:assertEquals(changeBase(7, 2), "111", msg = "changeBase(7, 2) failed");
}

@test:Config { }
function testChangeBase7() {
    test:assertEquals(changeBase(2, 3), "2", msg = "changeBase(2, 3) failed");
}

@test:Config { }
function testChangeBase8() {
    test:assertEquals(changeBase(3, 4), "3", msg = "changeBase(3, 4) failed");
}

@test:Config { }
function testChangeBase9() {
    test:assertEquals(changeBase(4, 5), "4", msg = "changeBase(4, 5) failed");
}

@test:Config { }
function testChangeBase10() {
    test:assertEquals(changeBase(5, 6), "5", msg = "changeBase(5, 6) failed");
}

@test:Config { }
function testChangeBase11() {
    test:assertEquals(changeBase(6, 7), "6", msg = "changeBase(6, 7) failed");
}

@test:Config { }
function testChangeBase12() {
    test:assertEquals(changeBase(7, 8), "7", msg = "changeBase(7, 8) failed");
}