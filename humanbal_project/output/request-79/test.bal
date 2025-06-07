import ballerina/test;

@test:Config { }
function testPrimeLength1() {
    boolean result = primeLength("Hello");
    test:assertTrue(result, msg = "Expected true for 'Hello'");
}

@test:Config { }
function testPrimeLength2() {
    boolean result = primeLength("abcdcba");
    test:assertTrue(result, msg = "Expected true for 'abcdcba'");
}

@test:Config { }
function testPrimeLength3() {
    boolean result = primeLength("kittens");
    test:assertTrue(result, msg = "Expected true for 'kittens'");
}

@test:Config { }
function testPrimeLength4() {
    boolean result = primeLength("orange");
    test:assertFalse(result, msg = "Expected false for 'orange'");
}

@test:Config { }
function testPrimeLength5() {
    boolean result = primeLength("wow");
    test:assertTrue(result, msg = "Expected true for 'wow'");
}

@test:Config { }
function testPrimeLength6() {
    boolean result = primeLength("world");
    test:assertTrue(result, msg = "Expected true for 'world'");
}

@test:Config { }
function testPrimeLength7() {
    boolean result = primeLength("MadaM");
    test:assertTrue(result, msg = "Expected true for 'MadaM'");
}

@test:Config { }
function testPrimeLength8() {
    boolean result = primeLength("Wow");
    test:assertTrue(result, msg = "Expected true for 'Wow'");
}

@test:Config { }
function testPrimeLength9() {
    boolean result = primeLength("");
    test:assertFalse(result, msg = "Expected false for empty string");
}

@test:Config { }
function testPrimeLength10() {
    boolean result = primeLength("HI");
    test:assertTrue(result, msg = "Expected true for 'HI'");
}

@test:Config { }
function testPrimeLength11() {
    boolean result = primeLength("go");
    test:assertTrue(result, msg = "Expected true for 'go'");
}

@test:Config { }
function testPrimeLength12() {
    boolean result = primeLength("gogo");
    test:assertFalse(result, msg = "Expected false for 'gogo'");
}

@test:Config { }
function testPrimeLength13() {
    boolean result = primeLength("aaaaaaaaaaaaaaa");
    test:assertFalse(result, msg = "Expected false for 'aaaaaaaaaaaaaaa'");
}

@test:Config { }
function testPrimeLength14() {
    boolean result = primeLength("Madam");
    test:assertTrue(result, msg = "Expected true for 'Madam'");
}

@test:Config { }
function testPrimeLength15() {
    boolean result = primeLength("M");
    test:assertFalse(result, msg = "Expected false for 'M'");
}

@test:Config { }
function testPrimeLength16() {
    boolean result = primeLength("0");
    test:assertFalse(result, msg = "Expected false for '0'");
}