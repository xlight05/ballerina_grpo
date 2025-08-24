import ballerina/test;

@test:Config { }
function testPrimeFib1() {
    int result = primeFib(1);
    test:assertEquals(result, 2, msg = "primeFib(1) should return 2");
}

@test:Config { }
function testPrimeFib2() {
    int result = primeFib(2);
    test:assertEquals(result, 3, msg = "primeFib(2) should return 3");
}

@test:Config { }
function testPrimeFib3() {
    int result = primeFib(3);
    test:assertEquals(result, 5, msg = "primeFib(3) should return 5");
}

@test:Config { }
function testPrimeFib4() {
    int result = primeFib(4);
    test:assertEquals(result, 13, msg = "primeFib(4) should return 13");
}

@test:Config { }
function testPrimeFib5() {
    int result = primeFib(5);
    test:assertEquals(result, 89, msg = "primeFib(5) should return 89");
}

@test:Config { }
function testPrimeFib6() {
    int result = primeFib(6);
    test:assertEquals(result, 233, msg = "primeFib(6) should return 233");
}

@test:Config { }
function testPrimeFib7() {
    int result = primeFib(7);
    test:assertEquals(result, 1597, msg = "primeFib(7) should return 1597");
}

@test:Config { }
function testPrimeFib8() {
    int result = primeFib(8);
    test:assertEquals(result, 28657, msg = "primeFib(8) should return 28657");
}

@test:Config { }
function testPrimeFib9() {
    int result = primeFib(9);
    test:assertEquals(result, 514229, msg = "primeFib(9) should return 514229");
}

@test:Config { }
function testPrimeFib10() {
    int result = primeFib(10);
    test:assertEquals(result, 433494437, msg = "primeFib(10) should return 433494437");
}