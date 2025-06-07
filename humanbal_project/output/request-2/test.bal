import ballerina/test;

@test:Config { }
function testTruncateNumber1() {
    float result = truncateNumber(3.5);
    test:assertEquals(result, 0.5, msg = "truncateNumber(3.5) should return 0.5");
}

@test:Config { }
function testTruncateNumber2() {
    float result = truncateNumber(1.25);
    test:assertEquals(result, 0.25, msg = "truncateNumber(1.25) should return 0.25");
}

@test:Config { }
function testTruncateNumber3() {
    float result = truncateNumber(123.0);
    test:assertEquals(result, 0.0, msg = "truncateNumber(123.0) should return 0.0");
}