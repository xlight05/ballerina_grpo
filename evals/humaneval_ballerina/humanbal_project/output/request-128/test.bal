import ballerina/test;

@test:Config { }
function testDigits() {
    test:assertEquals(digits(5), 5);
    test:assertEquals(digits(54), 5);
    test:assertEquals(digits(120), 1);
    test:assertEquals(digits(5014), 5);
    test:assertEquals(digits(98765), 315);
    test:assertEquals(digits(5576543), 2625);
    test:assertEquals(digits(2468), 0);
}