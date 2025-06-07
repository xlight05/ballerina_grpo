import ballerina/test;

@test:Config { }
function testSplitWordsWithWhitespace() {
    string[]|int result = splitWords("Hello world!");
    test:assertEquals(result, ["Hello", "world!"], msg = "Failed to split on whitespace");
}

@test:Config { }
function testSplitWordsWithComma() {
    string[]|int result = splitWords("Hello,world!");
    test:assertEquals(result, ["Hello", "world!"], msg = "Failed to split on comma");
}

@test:Config { }
function testSplitWordsWithWhitespaceAndComma() {
    string[]|int result = splitWords("Hello world,!");
    test:assertEquals(result, ["Hello", "world,!"], msg = "Failed to prioritize whitespace over comma");
}

@test:Config { }
function testSplitWordsMultipleDelimiters() {
    string[]|int result = splitWords("Hello,Hello,world !");
    test:assertEquals(result, ["Hello,Hello,world", "!"], msg = "Failed to split correctly with multiple delimiters");
}

@test:Config { }
function testCountOddLetters() {
    string[]|int result = splitWords("abcdef");
    test:assertEquals(result, 3, msg = "Failed to count odd position letters");
}

@test:Config { }
function testCountOddLettersCase2() {
    string[]|int result = splitWords("aaabb");
    test:assertEquals(result, 2, msg = "Failed to count odd position letters with repeated chars");
}

@test:Config { }
function testCountOddLettersWithUppercase() {
    string[]|int result = splitWords("aaaBb");
    test:assertEquals(result, 1, msg = "Failed to count only lowercase odd position letters");
}

@test:Config { }
function testEmptyString() {
    string[]|int result = splitWords("");
    test:assertEquals(result, 0, msg = "Failed to handle empty string");
}