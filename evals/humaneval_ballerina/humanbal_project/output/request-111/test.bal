import ballerina/test;

@test:Config { }
function testMinSubArraySum() {
    test:assertEquals(minSubArraySum([2, 3, 4, 1, 2, 4]), 1);
    test:assertEquals(minSubArraySum([-1, -2, -3]), -6);
    test:assertEquals(minSubArraySum([-1, -2, -3, 2, -10]), -14);
    test:assertEquals(minSubArraySum([-9999999999999999]), -9999999999999999);
    test:assertEquals(minSubArraySum([0, 10, 20, 1000000]), 0);
    test:assertEquals(minSubArraySum([-1, -2, -3, 10, -5]), -6);
    test:assertEquals(minSubArraySum([100, -1, -2, -3, 10, -5]), -6);
    test:assertEquals(minSubArraySum([10, 11, 13, 8, 3, 4]), 3);
    test:assertEquals(minSubArraySum([100, -33, 32, -1, 0, -2]), -33);
    test:assertEquals(minSubArraySum([-10]), -10);
    test:assertEquals(minSubArraySum([7]), 7);
    test:assertEquals(minSubArraySum([1, -1]), -1);
}