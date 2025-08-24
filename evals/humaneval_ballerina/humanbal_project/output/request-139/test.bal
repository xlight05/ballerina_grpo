import ballerina/test;

@test:Config { }
function testWordsInSentence1() {
    string result = wordsInSentence("This is a test");
    test:assertEquals(result, "is", msg = "Test case 1 failed");
}

@test:Config { }
function testWordsInSentence2() {
    string result = wordsInSentence("lets go for swimming");
    test:assertEquals(result, "go for", msg = "Test case 2 failed");
}

@test:Config { }
function testWordsInSentence3() {
    string result = wordsInSentence("there is no place available here");
    test:assertEquals(result, "there is no place", msg = "Test case 3 failed");
}

@test:Config { }
function testWordsInSentence4() {
    string result = wordsInSentence("Hi I am Hussein");
    test:assertEquals(result, "Hi am Hussein", msg = "Test case 4 failed");
}

@test:Config { }
function testWordsInSentence5() {
    string result = wordsInSentence("go for it");
    test:assertEquals(result, "go for it", msg = "Test case 5 failed");
}

@test:Config { }
function testWordsInSentence6() {
    string result = wordsInSentence("here");
    test:assertEquals(result, "", msg = "Test case 6 failed");
}

@test:Config { }
function testWordsInSentence7() {
    string result = wordsInSentence("here is");
    test:assertEquals(result, "is", msg = "Test case 7 failed");
}