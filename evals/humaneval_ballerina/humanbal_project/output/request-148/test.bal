import ballerina/test;

@test:Config { }
function testStrongestExtension1() {
    string result = strongestExtension("Watashi", ["tEN", "niNE", "eIGHt8OKe"]);
    test:assertEquals(result, "Watashi.eIGHt8OKe", msg = "Test case 1 failed");
}

@test:Config { }
function testStrongestExtension2() {
    string result = strongestExtension("Boku123", ["nani", "NazeDa", "YEs.WeCaNe", "32145tggg"]);
    test:assertEquals(result, "Boku123.YEs.WeCaNe", msg = "Test case 2 failed");
}

@test:Config { }
function testStrongestExtension3() {
    string result = strongestExtension("__YESIMHERE", ["t", "eMptY", "nothing", "zeR00", "NuLl__", "123NoooneB321"]);
    test:assertEquals(result, "__YESIMHERE.NuLl__", msg = "Test case 3 failed");
}

@test:Config { }
function testStrongestExtension4() {
    string result = strongestExtension("K", ["Ta", "TAR", "t234An", "cosSo"]);
    test:assertEquals(result, "K.TAR", msg = "Test case 4 failed");
}

@test:Config { }
function testStrongestExtension5() {
    string result = strongestExtension("__HAHA", ["Tab", "123", "781345", "-_-"]);
    test:assertEquals(result, "__HAHA.123", msg = "Test case 5 failed");
}

@test:Config { }
function testStrongestExtension6() {
    string result = strongestExtension("YameRore", ["HhAas", "okIWILL123", "WorkOut", "Fails", "-_-"]);
    test:assertEquals(result, "YameRore.okIWILL123", msg = "Test case 6 failed");
}

@test:Config { }
function testStrongestExtension7() {
    string result = strongestExtension("finNNalLLly", ["Die", "NowW", "Wow", "WoW"]);
    test:assertEquals(result, "finNNalLLly.WoW", msg = "Test case 7 failed");
}

@test:Config { }
function testStrongestExtension8() {
    string result = strongestExtension("_", ["Bb", "91245"]);
    test:assertEquals(result, "_.Bb", msg = "Test case 8 failed");
}

@test:Config { }
function testStrongestExtension9() {
    string result = strongestExtension("Sp", ["671235", "Bb"]);
    test:assertEquals(result, "Sp.671235", msg = "Test case 9 failed");
}