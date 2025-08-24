import ballerina/test;

@test:Config { }
function testBrazilianFactorial4() {
    test:assertEquals(brazilianFactorial(4), 288, msg = "Brazilian factorial of 4 should be 288");
}

@test:Config { }
function testBrazilianFactorial5() {
    test:assertEquals(brazilianFactorial(5), 34560, msg = "Brazilian factorial of 5 should be 34560");
}

@test:Config { }
function testBrazilianFactorial7() {
    test:assertEquals(brazilianFactorial(7), 125411328000, msg = "Brazilian factorial of 7 should be 125411328000");
}

@test:Config { }
function testBrazilianFactorial1() {
    test:assertEquals(brazilianFactorial(1), 1, msg = "Brazilian factorial of 1 should be 1");
}