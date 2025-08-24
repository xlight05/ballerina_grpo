# Documentation

Annotations would be inconvenient for specifying structured documentation. Ballerina-flavored Markdown (BFM) is an additional convention on top of Markdown, which makes it more convenient for documenting Ballerina code.


```ballerina
// Lines starting with `#` contain structured documentation in Markdown format.
# Adds two integers.
// Documents the parameters of the function.
# + x - an integer
# + y - another integer
// Documents the return parameter of the function.
# + return - the sum of `x` and `y`
public function add(int x, int y) returns int {
    return x + y;
}
```


Output:
$ bal run documentation.bal


# Annotations

Annotations start with `@tag` and they come before what they apply to. Unprefixed tags refer to standard platform-defined annotations and prefixed tags refer to annotations declared in modules. The `@tag` can be followed by a record constructor expression.


```ballerina
import ballerina/io;

// The `@display` annotation is applied to the `transform` function.
@display {
    label: "Transform",
    iconPath: "transform.png"
}
public function transform(string s) returns string {
    return s.toUpperAscii();
}

type AnnotRecord record {|
    string value;
|};

// Declares an annotation tag on the type.
annotation AnnotRecord annot on type;

// The `@annot` annotation applies to the `T1` record type.
@annot {
    value: "T1"
}
type T1 record {
    string name;
};

public function main() {
    T1 a = {name: "John"};

    typedesc<any> t = typeof a;
    // Access annotation.
    AnnotRecord? ann = t.@annot;

    io:println(ann);
}
```


Output:
$ bal run annotations.bal
{"value":"T1"}

