import ballerina/test;

@test:Config { }
function testCycpatternCheck1() {
    boolean result = cycpatternCheck("xyzw", "xyw");
    test:assertFalse(result, msg = "Expected false for cycpatternCheck(\"xyzw\", \"xyw\")");
}

@test:Config { }
function testCycpatternCheck2() {
    boolean result = cycpatternCheck("yello", "ell");
    test:assertTrue(result, msg = "Expected true for cycpatternCheck(\"yello\", \"ell\")");
}

@test:Config { }
function testCycpatternCheck3() {
    boolean result = cycpatternCheck("whattup", "ptut");
    test:assertFalse(result, msg = "Expected false for cycpatternCheck(\"whattup\", \"ptut\")");
}

@test:Config { }
function testCycpatternCheck4() {
    boolean result = cycpatternCheck("efef", "fee");
    test:assertTrue(result, msg = "Expected true for cycpatternCheck(\"efef\", \"fee\")");
}

@test:Config { }
function testCycpatternCheck5() {
    boolean result = cycpatternCheck("abab", "aabb");
    test:assertFalse(result, msg = "Expected false for cycpatternCheck(\"abab\", \"aabb\")");
}

@test:Config { }
function testCycpatternCheck6() {
    boolean result = cycpatternCheck("winemtt", "tinem");
    test:assertTrue(result, msg = "Expected true for cycpatternCheck(\"winemtt\", \"tinem\")");
}