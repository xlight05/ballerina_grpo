import ballerina/test;

@test:Config { }
function testAntiShuffleHi() {
    test:assertEquals(antiShuffle("Hi"), "Hi", msg = "Failed for 'Hi'");
}

@test:Config { }
function testAntiShuffleHello() {
    test:assertEquals(antiShuffle("hello"), "ehllo", msg = "Failed for 'hello'");
}

@test:Config { }
function testAntiShuffleNumber() {
    test:assertEquals(antiShuffle("number"), "bemnru", msg = "Failed for 'number'");
}

@test:Config { }
function testAntiShuffleAbcd() {
    test:assertEquals(antiShuffle("abcd"), "abcd", msg = "Failed for 'abcd'");
}

@test:Config { }
function testAntiShuffleHelloWorld() {
    test:assertEquals(antiShuffle("Hello World!!!"), "Hello !!!Wdlor", msg = "Failed for 'Hello World!!!'");
}

@test:Config { }
function testAntiShuffleEmpty() {
    test:assertEquals(antiShuffle(""), "", msg = "Failed for empty string");
}

@test:Config { }
function testAntiShuffleLongSentence() {
    test:assertEquals(antiShuffle("Hi. My name is Mister Robot. How are you?"), ".Hi My aemn is Meirst .Rboot How aer ?ouy", msg = "Failed for long sentence");
}