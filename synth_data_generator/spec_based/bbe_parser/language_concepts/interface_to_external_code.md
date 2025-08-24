# Interface to external code

Ballerina supports interfacing to external code. This can be done by using the `external` keyword, instead of implementing the function body. The implementation figures out how to map to the external implementation. As part of interfacing to an external implementation, Ballerina supports another basic type called `handle`. The `handle` type is basically an opaque handle that can be passed to and from external functions. There is no typing for `handle` and it can be added as a private member of a Ballerina class for better type safety.


```ballerina
import ballerina/jballerina.java;

// Returns the `out` field in the `java.lang.System` class.
// `java.lang.System#out` is of the `java.io.PrintStream` type.
public function getStdOut() returns handle = @java:FieldGet {
    name: "out",
    'class: "java/lang/System"
} external;

// Invoke the `println` method on `java.lang.System#out`, 
// which accepts a `java.lang.String` parameter.
public function printInternal(handle receiver, handle strValue) = @java:Method {
    name: "println",
    'class: "java/io/PrintStream",
    paramTypes: ["java.lang.String"]
} external;

public function main() {
    handle stdOut = getStdOut();
    handle str = java:fromString("Hello World");
    printInternal(stdOut, str);
}
```


Output:
$ bal run interface_to_external_code.bal
Hello World

