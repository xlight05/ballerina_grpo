import ballerina/test;

@test:Config { }
function testDigitSumEmpty() {
    int result = digitSum("");
    test:assertEquals(result, 0, msg = "Empty string should return 0");
}

@test:Config { }
function testDigitSumAbAB() {
    int result = digitSum("abAB");
    test:assertEquals(result, 131, msg = "digitSum(\"abAB\") should return 131");
}

@test:Config { }
function testDigitSumAbcCd() {
    int result = digitSum("abcCd");
    test:assertEquals(result, 67, msg = "digitSum(\"abcCd\") should return 67");
}

@test:Config { }
function testDigitSumHelloE() {
    int result = digitSum("helloE");
    test:assertEquals(result, 69, msg = "digitSum(\"helloE\") should return 69");
}

@test:Config { }
function testDigitSumWoArBld() {
    int result = digitSum("woArBld");
    test:assertEquals(result, 131, msg = "digitSum(\"woArBld\") should return 131");
}

@test:Config { }
function testDigitSumAAaaaXa() {
    int result = digitSum("aAaaaXa");
    test:assertEquals(result, 153, msg = "digitSum(\"aAaaaXa\") should return 153");
}

@test:Config { }
function testDigitSumHowAreYou() {
    int result = digitSum(" How are yOu?");
    test:assertEquals(result, 151, msg = "digitSum(\" How are yOu?\") should return 151");
}

@test:Config { }
function testDigitSumYouAreVerySmart() {
    int result = digitSum("You arE Very Smart");
    test:assertEquals(result, 327, msg = "digitSum(\"You arE Very Smart\") should return 327");
}