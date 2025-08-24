import ballerina/test;

@test:Config { }
function testGetClosestVowel() {
    test:assertEquals(getClosestVowel("yogurt"), "u", msg = "Failed for yogurt");
    test:assertEquals(getClosestVowel("full"), "u", msg = "Failed for full");
    test:assertEquals(getClosestVowel("easy"), "", msg = "Failed for easy");
    test:assertEquals(getClosestVowel("eAsy"), "", msg = "Failed for eAsy");
    test:assertEquals(getClosestVowel("ali"), "", msg = "Failed for ali");
    test:assertEquals(getClosestVowel("bad"), "a", msg = "Failed for bad");
    test:assertEquals(getClosestVowel("most"), "o", msg = "Failed for most");
    test:assertEquals(getClosestVowel("ab"), "", msg = "Failed for ab");
    test:assertEquals(getClosestVowel("ba"), "", msg = "Failed for ba");
    test:assertEquals(getClosestVowel("quick"), "", msg = "Failed for quick");
    test:assertEquals(getClosestVowel("anime"), "i", msg = "Failed for anime");
    test:assertEquals(getClosestVowel("Asia"), "", msg = "Failed for Asia");
    test:assertEquals(getClosestVowel("Above"), "o", msg = "Failed for Above");
}