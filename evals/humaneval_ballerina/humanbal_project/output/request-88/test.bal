import ballerina/test;

@test:Config { }
function testIsBored1() {
    int result = isBored("Hello world");
    test:assertEquals(result, 0, msg = "Expected 0 boredoms");
}

@test:Config { }
function testIsBored2() {
    int result = isBored("Is the sky blue?");
    test:assertEquals(result, 0, msg = "Expected 0 boredoms");
}

@test:Config { }
function testIsBored3() {
    int result = isBored("I love It !");
    test:assertEquals(result, 1, msg = "Expected 1 boredom");
}

@test:Config { }
function testIsBored4() {
    int result = isBored("bIt");
    test:assertEquals(result, 0, msg = "Expected 0 boredoms");
}

@test:Config { }
function testIsBored5() {
    int result = isBored("I feel good today. I will be productive. will kill It");
    test:assertEquals(result, 2, msg = "Expected 2 boredoms");
}

@test:Config { }
function testIsBored6() {
    int result = isBored("You and I are going for a walk");
    test:assertEquals(result, 0, msg = "Expected 0 boredoms");
}