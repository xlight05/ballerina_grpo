import ballerina/test;

@test:Config { }
function testIsHappy1() {
    boolean result = isHappy("a");
    test:assertFalse(result, msg = "String 'a' should not be happy");
}

@test:Config { }
function testIsHappy2() {
    boolean result = isHappy("aa");
    test:assertFalse(result, msg = "String 'aa' should not be happy");
}

@test:Config { }
function testIsHappy3() {
    boolean result = isHappy("abcd");
    test:assertTrue(result, msg = "String 'abcd' should be happy");
}

@test:Config { }
function testIsHappy4() {
    boolean result = isHappy("aabb");
    test:assertFalse(result, msg = "String 'aabb' should not be happy");
}

@test:Config { }
function testIsHappy5() {
    boolean result = isHappy("adb");
    test:assertTrue(result, msg = "String 'adb' should be happy");
}

@test:Config { }
function testIsHappy6() {
    boolean result = isHappy("xyy");
    test:assertFalse(result, msg = "String 'xyy' should not be happy");
}

@test:Config { }
function testIsHappy7() {
    boolean result = isHappy("iopaxpoi");
    test:assertTrue(result, msg = "String 'iopaxpoi' should be happy");
}

@test:Config { }
function testIsHappy8() {
    boolean result = isHappy("iopaxioi");
    test:assertFalse(result, msg = "String 'iopaxioi' should not be happy");
}