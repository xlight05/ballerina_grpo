import ballerina/test;

@test:Config { }
function testFlipCaseEmpty() {
    string result = flipCase("");
    test:assertEquals(result, "", msg = "Empty string test failed");
}

@test:Config { }
function testFlipCaseWithPunctuation() {
    string result = flipCase("Hello!");
    test:assertEquals(result, "hELLO!", msg = "String with punctuation test failed");
}

@test:Config { }
function testFlipCaseLongString() {
    string result = flipCase("These violent delights have violent ends");
    test:assertEquals(result, "tHESE VIOLENT DELIGHTS HAVE VIOLENT ENDS", msg = "Long string test failed");
}