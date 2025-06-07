import ballerina/test;

@test:Config { }
function testStringXor1() {
    string result = stringXor("111000", "101010");
    test:assertEquals(result, "010010", msg = "XOR operation failed for test case 1");
}

@test:Config { }
function testStringXor2() {
    string result = stringXor("1", "1");
    test:assertEquals(result, "0", msg = "XOR operation failed for test case 2");
}

@test:Config { }
function testStringXor3() {
    string result = stringXor("0101", "0000");
    test:assertEquals(result, "0101", msg = "XOR operation failed for test case 3");
}