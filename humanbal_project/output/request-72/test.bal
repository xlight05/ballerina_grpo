import ballerina/test;

@test:Config { }
function testIsMultiplyPrime() {
    test:assertEquals(isMultiplyPrime(5), false, msg = "5 should not be multiply of 3 primes");
    test:assertEquals(isMultiplyPrime(30), true, msg = "30 should be multiply of 3 primes");
    test:assertEquals(isMultiplyPrime(8), true, msg = "8 should be multiply of 3 primes");
    test:assertEquals(isMultiplyPrime(10), false, msg = "10 should not be multiply of 3 primes");
    test:assertEquals(isMultiplyPrime(125), true, msg = "125 should be multiply of 3 primes");
    test:assertEquals(isMultiplyPrime(105), true, msg = "105 should be multiply of 3 primes");
    test:assertEquals(isMultiplyPrime(126), false, msg = "126 should not be multiply of 3 primes");
    test:assertEquals(isMultiplyPrime(729), false, msg = "729 should not be multiply of 3 primes");
    test:assertEquals(isMultiplyPrime(891), false, msg = "891 should not be multiply of 3 primes");
    test:assertEquals(isMultiplyPrime(1001), true, msg = "1001 should be multiply of 3 primes");
}