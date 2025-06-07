import ballerina/test;

@test:Config { }
function testWordsStringBasic() {
    string[] result = wordsString("Hi, my name is John");
    string[] expected = ["Hi", "my", "name", "is", "John"];
    test:assertEquals(result, expected, msg = "Basic test failed");
}

@test:Config { }
function testWordsStringWithCommas() {
    string[] result = wordsString("One, two, three, four, five, six");
    string[] expected = ["One", "two", "three", "four", "five", "six"];
    test:assertEquals(result, expected, msg = "Comma separated test failed");
}

@test:Config { }
function testWordsStringShort() {
    string[] result = wordsString("Hi, my name");
    string[] expected = ["Hi", "my", "name"];
    test:assertEquals(result, expected, msg = "Short string test failed");
}

@test:Config { }
function testWordsStringMultipleCommas() {
    string[] result = wordsString("One,, two, three, four, five, six,");
    string[] expected = ["One", "two", "three", "four", "five", "six"];
    test:assertEquals(result, expected, msg = "Multiple commas test failed");
}

@test:Config { }
function testWordsStringEmpty() {
    string[] result = wordsString("");
    string[] expected = [];
    test:assertEquals(result, expected, msg = "Empty string test failed");
}

@test:Config { }
function testWordsStringExtraSpaces() {
    string[] result = wordsString("ahmed     , gamal");
    string[] expected = ["ahmed", "gamal"];
    test:assertEquals(result, expected, msg = "Extra spaces test failed");
}