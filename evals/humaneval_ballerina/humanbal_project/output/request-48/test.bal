import ballerina/test;

@test:Config { }
function testRemoveVowelsEmpty() {
    test:assertEquals(removeVowels(""), "", msg = "Failed for empty string");
}

@test:Config { }
function testRemoveVowelsWithNewline() {
    test:assertEquals(removeVowels("abcdef\nghijklm"), "bcdf\nghjklm", msg = "Failed for string with newline");
}

@test:Config { }
function testRemoveVowelsReverse() {
    test:assertEquals(removeVowels("fedcba"), "fdcb", msg = "Failed for reversed string");
}

@test:Config { }
function testRemoveVowelsAllVowels() {
    test:assertEquals(removeVowels("eeeee"), "", msg = "Failed for all vowels string");
}

@test:Config { }
function testRemoveVowelsMixed() {
    test:assertEquals(removeVowels("acBAA"), "cB", msg = "Failed for mixed case string");
}

@test:Config { }
function testRemoveVowelsUppercase() {
    test:assertEquals(removeVowels("EcBOO"), "cB", msg = "Failed for uppercase vowels");
}

@test:Config { }
function testRemoveVowelsNoVowels() {
    test:assertEquals(removeVowels("ybcd"), "ybcd", msg = "Failed for string without vowels");
}