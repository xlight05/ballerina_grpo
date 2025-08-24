import ballerina/test;

@test:Config { }
function testSumToN() {
    test:assertEquals(sumToN(1), 1, msg = "Sum to 1 should be 1");
    test:assertEquals(sumToN(6), 21, msg = "Sum to 6 should be 21");
    test:assertEquals(sumToN(11), 66, msg = "Sum to 11 should be 66");
    test:assertEquals(sumToN(30), 465, msg = "Sum to 30 should be 465");
    test:assertEquals(sumToN(100), 5050, msg = "Sum to 100 should be 5050");
}