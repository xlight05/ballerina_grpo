import ballerina/test;

@test:Config { }
function testGreatestCommonDivisor1() {
    int result = greatestCommonDivisor(3, 7);
    test:assertEquals(result, 1, msg = "GCD of 3 and 7 should be 1");
}

@test:Config { }
function testGreatestCommonDivisor2() {
    int result = greatestCommonDivisor(10, 15);
    test:assertEquals(result, 5, msg = "GCD of 10 and 15 should be 5");
}

@test:Config { }
function testGreatestCommonDivisor3() {
    int result = greatestCommonDivisor(49, 14);
    test:assertEquals(result, 7, msg = "GCD of 49 and 14 should be 7");
}

@test:Config { }
function testGreatestCommonDivisor4() {
    int result = greatestCommonDivisor(144, 60);
    test:assertEquals(result, 12, msg = "GCD of 144 and 60 should be 12");
}