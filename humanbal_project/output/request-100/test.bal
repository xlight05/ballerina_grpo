import ballerina/test;

@test:Config { }
function testRoundedAvg() {
    test:assertEquals(roundedAvg(1, 5), "0b11", msg = "Test case 1 failed");
    test:assertEquals(roundedAvg(7, 13), "0b1010", msg = "Test case 2 failed");
    test:assertEquals(roundedAvg(964, 977), "0b1111001010", msg = "Test case 3 failed");
    test:assertEquals(roundedAvg(996, 997), "0b1111100100", msg = "Test case 4 failed");
    test:assertEquals(roundedAvg(560, 851), "0b1011000010", msg = "Test case 5 failed");
    test:assertEquals(roundedAvg(185, 546), "0b101101110", msg = "Test case 6 failed");
    test:assertEquals(roundedAvg(362, 496), "0b110101101", msg = "Test case 7 failed");
    test:assertEquals(roundedAvg(350, 902), "0b1001110010", msg = "Test case 8 failed");
    test:assertEquals(roundedAvg(197, 233), "0b11010111", msg = "Test case 9 failed");
    test:assertEquals(roundedAvg(7, 5), -1, msg = "Test case 10 failed");
    test:assertEquals(roundedAvg(5, 1), -1, msg = "Test case 11 failed");
    test:assertEquals(roundedAvg(5, 5), "0b101", msg = "Test case 12 failed");
}