import ballerina/test;

@test:Config { }
function testFizzBuzz() {
    test:assertEquals(fizzBuzz(50), 0);
    test:assertEquals(fizzBuzz(78), 2);
    test:assertEquals(fizzBuzz(79), 3);
    test:assertEquals(fizzBuzz(100), 3);
    test:assertEquals(fizzBuzz(200), 6);
    test:assertEquals(fizzBuzz(4000), 192);
    test:assertEquals(fizzBuzz(10000), 639);
    test:assertEquals(fizzBuzz(100000), 8026);
}