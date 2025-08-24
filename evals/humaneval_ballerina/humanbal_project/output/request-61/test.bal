import ballerina/test;

@test:Config { }
function testVowelsCount1() {
    test:assertEquals(vowelsCount("abcde"), 2);
}

@test:Config { }
function testVowelsCount2() {
    test:assertEquals(vowelsCount("Alone"), 3);
}

@test:Config { }
function testVowelsCount3() {
    test:assertEquals(vowelsCount("key"), 2);
}

@test:Config { }
function testVowelsCount4() {
    test:assertEquals(vowelsCount("bye"), 1);
}

@test:Config { }
function testVowelsCount5() {
    test:assertEquals(vowelsCount("keY"), 2);
}

@test:Config { }
function testVowelsCount6() {
    test:assertEquals(vowelsCount("bYe"), 1);
}

@test:Config { }
function testVowelsCount7() {
    test:assertEquals(vowelsCount("ACEDY"), 3);
}