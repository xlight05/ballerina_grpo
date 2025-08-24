# Integers

The `int` type is 64-bit signed integers and supports the usual arithmetic operators: `+ - / %`. Integer overflow is a runtime error in Ballerina.


```ballerina
import ballerina/io;

public function main() {
    int m = 1;

    // Integer literals can be hexadecimal (but not octal).
    int n = 0xFFFF;

    // You can use compound assignment operations such as `+=` and `-=`. 
    n += m;

    io:println(n);
}
```


Output:
$ bal run integers.bal
65536


# Floating point numbers

The `float` type is IEEE 64-bit binary floating point and supports the same arithmetic operators as `int`.


```ballerina
import ballerina/io;

public function main() {
    float x = 1.0;

    int n = 5;

    // Numeric literals can use `f` or `F` suffix for them to be interpreted as `float` values.
    // (Similarly, the `d` or `D` suffix can be used for `decimal`).
    var f = 12345f;
    io:println(f is float);

    // No implicit conversions between integers and floating point values are allowed.
    // You can use `<T>` for explicit conversions.
    float y = x + <float>n;

    io:println(y);
}
```


Output:
$ bal run floating_point_numbers.bal 
true
6.0


# Decimal type

The `decimal` type is the third numeric type. It works like `int` and `float` types. It is a separate basic type and belongs to the `anydata` type.

There is no implicit conversions between `decimal` and other numeric types. It can represent `decimal` fractions exactly and it preserves precision. The `decimal` type does not include infinity, NaN, or negative zero. It supports floating-point precision to 34 decimal digits.


```ballerina
import ballerina/io;

// The `decimal` type represents the set of 128-bits IEEE 754R decimal floating point numbers.
decimal nanos = 1d/1000000000d;

function floatSurprise() {
    float f = 100.10 - 0.01;
    io:println(f);
}

public function main() {
    floatSurprise();
    io:println(nanos);

    // Numeric literals can use `d` or `D` suffix for them to be interpreted as `decimal` values.
    // (Similarly, the `f` or `F` suffix can be used for `float`).
    var d = 12345d;
    io:println(d is decimal);
}
```


Output:
$ bal run decimal_type.bal
100.08999999999999
1E-9
true


# Nil

Ballerina's version of `null` is called nil and written as `()`. Ballerina types do not implicitly allow nil. Type `T?` means `T` or nil. You can use `==` and `!=` to test whether a value is nil: no implicit conversion to `boolean`.


```ballerina
import ballerina/io;

// Here type `int?` indicates that the value of `v` can be an `int` or `()`.
int? v = ();

// Here the value of `n` cannot be `()`.
int? n = v == () ? 0 : v;

// Elvis operator `x ?: y` returns `x` if it is not `nil` and `y` otherwise.
int m = v ?: 0;

// Falling off the end of a function or `return` by itself is equivalent to `return ()`.
function foo() returns () {
    return ();
}

// Leaving off return type is equivalent to `returns ()`.
public function main() {
    io:println(v);
}
```


Output:
$ bal run nil.bal


# Boolean

The `boolean` type has two values: `true`, `false`. The `!` operator works on booleans only.  `&&` and `||` operators short-circuit - the second operand is not evaluated if the result of evaluating the first operand is sufficient to identify the result of the logical expression. Usual comparison operators (`==`, `!=`, `<`, `>`, `<=`, and `>=`) produce boolean values.


```ballerina
import ballerina/io;

public function main() {
    boolean flag = true;
    io:println(flag);

    int x1 = 3;
    int x2 = 2;

    // The example below will output `false`.
    io:println(x1 < x2);
}
```


Output:
$ bal run boolean.bal
true
false

## Related links
- [If statement](/learn/by-example/if-statement/)
- [Match guard in match statement](/learn/by-example/match-guard-in-match-statement/)


# Byte type

The byte type in Ballerina represents an 8-bit unsigned integer, with values ranging from 0 to 255.


```ballerina
import ballerina/io;

public function main() {
    // The `byte` type consists of integers ranging from `0` to `255`.
    byte b = 255;
    io:println(b);

    // Since the set of possible `byte` values is a subset of `int` values,
    // the `byte` type is a subtype of the `int` type.
    int i = b;
    io:println(i);
}
```


Output:
$ bal run byte_type.bal
255
255

## Related links
- [Built-in integer subtypes](/learn/by-example/built-in-integer-subtypes/)

