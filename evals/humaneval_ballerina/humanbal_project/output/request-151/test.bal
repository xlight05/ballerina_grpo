import ballerina/test;

@test:Config { }
function testIntToMiniRoman() {
    test:assertEquals(intToMiniRoman(19), "xix");
    test:assertEquals(intToMiniRoman(152), "clii");
    test:assertEquals(intToMiniRoman(251), "ccli");
    test:assertEquals(intToMiniRoman(426), "cdxxvi");
    test:assertEquals(intToMiniRoman(500), "d");
    test:assertEquals(intToMiniRoman(1), "i");
    test:assertEquals(intToMiniRoman(4), "iv");
    test:assertEquals(intToMiniRoman(43), "xliii");
    test:assertEquals(intToMiniRoman(90), "xc");
    test:assertEquals(intToMiniRoman(94), "xciv");
    test:assertEquals(intToMiniRoman(532), "dxxxii");
    test:assertEquals(intToMiniRoman(900), "cm");
    test:assertEquals(intToMiniRoman(994), "cmxciv");
    test:assertEquals(intToMiniRoman(1000), "m");
}