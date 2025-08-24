# Identity

`===` and `!==` operators test for identity. Values of mutable basic types are identical if and only if they are stored in the same address.

`==` and `!=` are not defined for objects. `-0.0` and `+0.0` are equal but not identical.


```ballerina
import ballerina/io;

class MyClass {
    int i = 0;
}

public function main() {
    MyClass obj1 = new MyClass();
    MyClass obj2 = new MyClass();
    
    // `b1` will be true.
    boolean b1 = (obj1 === obj1);
    io:println(b1);

    // `b2` will be false.
    boolean b2 = (obj1 === obj2);
    io:println(b2);

    // `b3` will be true.
    boolean b3 = ([1, 2, 3] == [1, 2, 3]);
    io:println(b3);

    // `b4` will be false.
    boolean b4 = ([1, 2, 3] === [1, 2, 3]);
    io:println(b4);

    // `b5` will be true.
    boolean b5 = (-0.0 == +0.0);
    io:println(b5);

    // `b6` will be false.
    boolean b6 = (-0.0 === +0.0);
    io:println(b6);
}
```


Output:
$ bal run identity.bal
true
false
true
false
true
false


# Const and final 

`const` means immutable and known at compile-time. Its type is singleton: a set containing a single value. A variable or a class field can be declared as `final`, which means it cannot be assigned after it has been initialized.


```ballerina
import ballerina/io;

const int MAX_VALUE = 1000;

// Constants can be defined without the type. Then, the type is inferred from the right-hand side.
const URL = "https://ballerina.io";

// Mapping and list constants can also be defined.
const HTTP_OK = {httpCode: 200, message: "OK"};
const ERROR_CODES = [200, 202, 400];

// The value for the `msg` variable can only be assigned once.
final string msg = loadMessage();

public function main() {
    io:println(MAX_VALUE);
    io:println(URL);
    io:println(HTTP_OK);
    io:println(ERROR_CODES);
    io:println(msg);
}

function loadMessage() returns string {
    return "Hello World";
}
```


Output:
$ bal run const_and_final
1000
https://ballerina.io
{"httpCode":200,"message":"OK"}
[200,202,400]
Hello World


# Enumerations

`Enumerations` are shorthand for unions of `string` constants. A `const` can be used as a singleton type. An `enum` is not a distinct type. You can specify the string constants explicitly.


```ballerina
import ballerina/io;

// This is shorthand for,
// const RED = "RED";
// const GREEN = "GREEN";
// const BLUE = "BLUE";
// type Color RED|GREEN|BLUE;
enum Color {
    RED,
    GREEN,
    BLUE
}

// An `enum` member can explicitly specify an associated expression.
enum Language {
    ENG = "English",
    TL = "Tamil",
    SI = "Sinhala"
}

public function main() {
    io:println(RED);
    io:println(ENG);
}
```


Output:
$ bal run enumerations.bal
RED
English


# Immutability

`anydata` values can be made immutable. Simple and `string` values are inherently immutable. A structural value can be constructed as mutable or immutable. A value includes an immutable flag.

The immutable flag is fixed at the time of construction. Attempting to mutate an immutable structure causes a panic at runtime. Immutability is deep: an immutable structure can only have immutable members. An immutable value is safe for concurrent access without locking.


```ballerina
import ballerina/io;

type Student record {|
    int grade;
    string name;
    map<int> marks;
|};

public function main() {
    // Creates an immutable `Student` value using an intersection type with `readonly`.
    Student & readonly student = {
        grade: 12,
        name: "John",
        // The applicable contextually-expected type for marks now is `map<int> & readonly`.
        // Thus, the value for marks will be constructed as an immutable map.
        marks: {
            "Maths": 75,
            "English": 90
        }
    };
    boolean x = student["marks"] is map<int> & readonly;
    io:println(x);
}
```


Output:
$ bal run immutability.bal
true

