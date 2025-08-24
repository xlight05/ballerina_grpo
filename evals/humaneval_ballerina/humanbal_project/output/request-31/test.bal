import ballerina/test;

@test:Config { }
function testIsPrime() {
    test:assertEquals(isPrime(6), false, msg = "isPrime(6) should return false");
    test:assertEquals(isPrime(101), true, msg = "isPrime(101) should return true");
    test:assertEquals(isPrime(11), true, msg = "isPrime(11) should return true");
    test:assertEquals(isPrime(13441), true, msg = "isPrime(13441) should return true");
    test:assertEquals(isPrime(61), true, msg = "isPrime(61) should return true");
    test:assertEquals(isPrime(4), false, msg = "isPrime(4) should return false");
    test:assertEquals(isPrime(1), false, msg = "isPrime(1) should return false");
    test:assertEquals(isPrime(5), true, msg = "isPrime(5) should return true");
    test:assertEquals(isPrime(17), true, msg = "isPrime(17) should return true");
    test:assertEquals(isPrime(85), false, msg = "isPrime(85) should return false");
    test:assertEquals(isPrime(77), false, msg = "isPrime(77) should return false");
    test:assertEquals(isPrime(255379), false, msg = "isPrime(255379) should return false");
}