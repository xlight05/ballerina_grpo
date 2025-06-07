import ballerina/test;

@test:Config { }
function testStringSequenceZero() {
    string result = stringSequence(0);
    test:assertEquals(result, "0", msg = "Failed for n=0");
}

@test:Config { }
function testStringSequenceThree() {
    string result = stringSequence(3);
    test:assertEquals(result, "0 1 2 3", msg = "Failed for n=3");
}

@test:Config { }
function testStringSequenceTen() {
    string result = stringSequence(10);
    test:assertEquals(result, "0 1 2 3 4 5 6 7 8 9 10", msg = "Failed for n=10");
}