import ballerina/test;

@test:Config { }
function testFactorize() {
    test:assertEquals(factorize(2), [2], msg = "Factorization of 2 failed");
    test:assertEquals(factorize(4), [2, 2], msg = "Factorization of 4 failed");
    test:assertEquals(factorize(8), [2, 2, 2], msg = "Factorization of 8 failed");
    test:assertEquals(factorize(57), [3, 19], msg = "Factorization of 57 failed");
    test:assertEquals(factorize(3249), [3, 3, 19, 19], msg = "Factorization of 3249 failed");
    test:assertEquals(factorize(185193), [3, 3, 3, 19, 19, 19], msg = "Factorization of 185193 failed");
    test:assertEquals(factorize(20577), [3, 19, 19, 19], msg = "Factorization of 20577 failed");
    test:assertEquals(factorize(18), [2, 3, 3], msg = "Factorization of 18 failed");
}