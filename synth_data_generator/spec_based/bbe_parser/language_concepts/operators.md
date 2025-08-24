# Binary operators

Ballerina provides several binary operators to perform operations on values of various types such as integers, floats, booleans, and strings. Binary arithmetic operators (`+`, `-`, `*`, `/`, and `%`) allow basic mathematical calculations between two values. The operators to compare values (`<`, `>`, `<=`, and `>=`) produce a boolean result.

Ballerina also supports binary logical operators (`&&` and `||`) to perform logical operations on boolean values and bitwise operators (`&`, `|`, `^`, `<<`, `>>`, and `>>>`) to manipulate bits in integer values.


```ballerina
import ballerina/io;

public function main() {
    int a = 10;
    int b = 20;

    // Perform integer addition.
    int sum = a + b;
    io:println(sum);

    // Perform integer subtraction.
    int difference = a - b;
    io:println(difference);

    // Perform integer multiplication.
    int product = a * b;
    io:println(product);

    // Perform integer division.
    int quotient = b / a;
    io:println(quotient);

    // Perform integer remainder.
    int remainder = b % a;
    io:println(remainder);

    // `>`, `<`, `>=` and `<=` are used to test the relative order of two values.
    // Check if `a` is less than `b`.
    boolean isLessThan = a < b;
    io:println(isLessThan);

    // Check if `a` is greater than or equal to `b`.
    boolean isGreaterThanOrEqual = a >= b;
    io:println(isGreaterThanOrEqual);

    float e = 10.5;
    float f = 20.5;

    // Perform floating-point addition.
    float floatSum = e + f;
    io:println(floatSum);

    // Perform floating-point subtraction.
    float floatDifference = e - f;
    io:println(floatDifference);

    // Perform floating-point multiplication.
    float floatProduct = e * f;
    io:println(floatProduct);

    // Perform floating-point division.
    float floatQuotient = e / f;
    io:println(floatQuotient);

    // Check if `e` is less than or equal to `f`.
    boolean isLessOrEqual = e <= f;
    io:println(isLessOrEqual);

    // Check if `e` is greater than `f`.
    boolean isGreaterThan = e > f;
    io:println(isGreaterThan);

    boolean c = true;
    boolean d = false;

    // Perform the logical AND operation between two boolean values.
    boolean logicalAnd = c && d;
    io:println(logicalAnd);

    // Perform logical OR between two boolean values.
    boolean logicalOr = c || d;
    io:println(logicalOr);

    // For the `<` operator, `d < c` evaluates to `true` when `d` is `false` and `c` is `true`.
    boolean isLessThanBoolean = d < c;
    io:println(isLessThanBoolean);

    int g = 10;
    int h = 20;

    // Perform bitwise AND between two integers.
    int bitwiseAnd = g & h;
    io:println(bitwiseAnd);

    // Perform bitwise OR between two integers.
    int bitwiseOr = g | h;
    io:println(bitwiseOr);

    // Perform bitwise XOR between two integers.
    int bitwiseXor = g ^ h;
    io:println(bitwiseXor);

    // Left shift an integer by 2 bits.
    int leftShift = g << 2;
    io:println(leftShift);

    // Right shift an integer by 2 bits (signed).
    int signedRightShift = g >> 2;
    io:println(signedRightShift);

    // Right shift an integer by 2 bits (unsigned).
    int unsignedRightShift = g >>> 2;
    io:println(unsignedRightShift);

    string i = "Hello";
    string j = "Ballerina";

    // Concatenate two strings.
    string concatenatedString = i + " " + j;
    io:println(concatenatedString);

    // Check if `i` is lexicographically greater than `j` in Unicode code point order.
    boolean isGreaterThanString = i > j;
    io:println(isGreaterThanString);
}
```


Output:
$ bal run binary_operators.bal
30
-10
200
2
0
true
false
31.0
-10.0
215.25
0.5121951219512195
true
false
false
true
true
0
30
30
40
2
2
Hello Ballerina
true


# Unary operators

Ballerina supports unary operators that perform operations on a single operand. The unary `-` operator negates the value of a numeric type by changing its sign. The unary `+` operator returns the value of its numeric operand. The `~` operator inverts the bits of an integer, flipping each 0 to 1 and each 1 to 0.

For boolean values, the `!` operator inverts the boolean value, changing `true` to `false` and `false` to `true`.


```ballerina
import ballerina/io;

public function main() {
    int a = 10;

    // Negate the value of `a`.
    int negatedInt = -a;
    io:println(negatedInt);
    
    // Invert the bits of `a`.
    int bitwiseInvertedInt = ~a;
    io:println(bitwiseInvertedInt);

    int:Signed8 b = 127;

    // Negate the value of `b`.
    int negatedSigned8Int = -b;
    io:println(negatedSigned8Int);

    float c = -10.5;

    // Negate the value of `c`.
    float negatedFloat = -c;
    io:println(negatedFloat);
    
    // Using the `+` operator returns the value of its operand expression.
    float unchangedFloat = +c;
    io:println(unchangedFloat);

    boolean d = true;

    // Invert the boolean value of `d`.
    boolean negatedBoolean = !d;
    io:println(negatedBoolean);
}
```


Output:
$ bal run unary_operators.bal
-10
-11
-127
10.5
-10.5
false

