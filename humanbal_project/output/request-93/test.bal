import ballerina/test;

@test:Config { }
function testCountUpTo() {
    test:assertEquals(countUpTo(5), [2, 3], msg = "Failed for n=5");
    test:assertEquals(countUpTo(6), [2, 3, 5], msg = "Failed for n=6");
    test:assertEquals(countUpTo(7), [2, 3, 5], msg = "Failed for n=7");
    test:assertEquals(countUpTo(10), [2, 3, 5, 7], msg = "Failed for n=10");
    test:assertEquals(countUpTo(0), [], msg = "Failed for n=0");
    test:assertEquals(countUpTo(22), [2, 3, 5, 7, 11, 13, 17, 19], msg = "Failed for n=22");
    test:assertEquals(countUpTo(1), [], msg = "Failed for n=1");
    test:assertEquals(countUpTo(18), [2, 3, 5, 7, 11, 13, 17], msg = "Failed for n=18");
    test:assertEquals(countUpTo(47), [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43], msg = "Failed for n=47");
    test:assertEquals(countUpTo(101), [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53, 59, 61, 67, 71, 73, 79, 83, 89, 97], msg = "Failed for n=101");
}