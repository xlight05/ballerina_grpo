import ballerina/test;

@test:Config { }
function testCarRaceCollision() {
    test:assertEquals(carRaceCollision(2), 4, msg = "Failed for n=2");
}

@test:Config { }
function testCarRaceCollisionThree() {
    test:assertEquals(carRaceCollision(3), 9, msg = "Failed for n=3");
}

@test:Config { }
function testCarRaceCollisionFour() {
    test:assertEquals(carRaceCollision(4), 16, msg = "Failed for n=4");
}

@test:Config { }
function testCarRaceCollisionEight() {
    test:assertEquals(carRaceCollision(8), 64, msg = "Failed for n=8");
}

@test:Config { }
function testCarRaceCollisionTen() {
    test:assertEquals(carRaceCollision(10), 100, msg = "Failed for n=10");
}