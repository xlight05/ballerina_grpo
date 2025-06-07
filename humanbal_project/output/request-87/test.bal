import ballerina/test;

@test:Config { }
function testNextSmallest1() {
    int? result = nextSmallest([1, 2, 3, 4, 5]);
    test:assertEquals(result, 2, msg = "Failed for [1, 2, 3, 4, 5]");
}

@test:Config { }
function testNextSmallest2() {
    int? result = nextSmallest([5, 1, 4, 3, 2]);
    test:assertEquals(result, 2, msg = "Failed for [5, 1, 4, 3, 2]");
}

@test:Config { }
function testNextSmallestEmpty() {
    int? result = nextSmallest([]);
    test:assertEquals(result, (), msg = "Failed for empty array");
}

@test:Config { }
function testNextSmallestDuplicates() {
    int? result = nextSmallest([1, 1]);
    test:assertEquals(result, (), msg = "Failed for [1, 1]");
}

@test:Config { }
function testNextSmallestWithDuplicatesAndZero() {
    int? result = nextSmallest([1, 1, 1, 1, 0]);
    test:assertEquals(result, 1, msg = "Failed for [1, 1, 1, 1, 0]");
}

@test:Config { }
function testNextSmallestNegativeNumbers() {
    int? result = nextSmallest([-35, 34, 12, -45]);
    test:assertEquals(result, -35, msg = "Failed for [-35, 34, 12, -45]");
}