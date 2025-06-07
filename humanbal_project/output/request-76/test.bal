import ballerina/test;

@test:Config { }
function testDecimalToBinary1() {
    string result = decimalToBinary(0);
    test:assertEquals(result, "db0db", msg = "Failed for input 0");
}

@test:Config { }
function testDecimalToBinary2() {
    string result = decimalToBinary(32);
    test:assertEquals(result, "db100000db", msg = "Failed for input 32");
}

@test:Config { }
function testDecimalToBinary3() {
    string result = decimalToBinary(103);
    test:assertEquals(result, "db1100111db", msg = "Failed for input 103");
}

@test:Config { }
function testDecimalToBinary4() {
    string result = decimalToBinary(15);
    test:assertEquals(result, "db1111db", msg = "Failed for input 15");
}