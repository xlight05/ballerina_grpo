# Lock statement

The `lock` statement allows mutable state to be safely accessed from multiple strands that are running on separate threads. Semantics are like an atomic section. The execution of the outermost `lock` block is not interleaved. Naive implementation uses single, global, recursive lock. Efficient implementation can do compile-time lock inference.


```ballerina
import ballerina/io;

int n = 0;

function inc() {
    // Locks the global variable `n` and increments it by 1.
    lock {
        n += 1;
    }

    io:println(n);
}

public function main() {
    inc();
}
```

Executing the above code gives the output below.


Output:
$ bal run lock_statement.bal
1


# Isolated functions

A call to an `isolated` function is concurrency-safe if it is called with arguments that are safe at least until the call returns. 

A function defined as `isolated`:

- has access to mutable state only through its parameters
- has unrestricted access to immutable state
- can only call functions that are `isolated`

Constraints are enforced at compile-time. `isolated` is a part of the function type. Weaker concept than pure function.


```ballerina
import ballerina/io;

type R record {
    int v;
};

final int N = getN();

function getN() returns int {
    return 100;
}

// Can access mutable state that is passed as a parameter.
isolated function set(R r) returns R {
    // Can access non-`isolated` module-level state only if the variable
    // is `final` and the type is a subtype of `readonly` or
    // `isolated object {}`.
    r.v = N;
    return r;
}

R r = {v: 0};

// This is not an `isolated` function.
function setGlobal(int n) {
    r.v = n;
}

public function main() {
    setGlobal(200);
    io:println(r);
    io:println(set(r));
}
```

By executing the above code, it can be seen that the value of `v` is changed to 100 by calling `set` function.


Output:
$ bal run isolated_functions.bal
{"v":200}
{"v":100}


# `readonly` type

The `readonly` type consists of values that are immutable. For structural type `T`, `T & readonly` means immutable `T`. `T & readonly` is a subtype of `T` and a subtype of `readonly`. Guaranteed that if declared type of a value is a subtype of `readonly`, then at runtime the value can never be mutated. It is enforced by runtime checks on the mutating structures. With `readonly` field, both the field and its value are immutable.


```ballerina
import ballerina/io;

// A `const` is immutable.
const s = "Anne";

type Row record {
    // Both the field and its value are immutable.
    readonly string k;
    int value;
};

table<Row> key(k) t = table [
    {k: "John", value: 17}
];

public function main() {
    // Can safely use `s` as a key.
    t.add({k: s, value: 18});
    io:println(t);
}
```

Executing the above code gives the output below.


Output:
$ bal run readonly_type.bal
[{"k":"John","value":17},{"k":"Anne","value":18}]


# Readonly and isolated

`isolated` functions can access `final` variables with `readonly` type without locking. It relies on the fact that immutability is deep. `isolated` for functions complements `readonly` for data.


```ballerina
import ballerina/io;

type Entry map<json>;

type RoMap readonly & map<Entry>;

final RoMap m = loadMap();

function loadMap() returns RoMap {
    readonly & Entry entry1 = {
        "munich": {latitude: "48.1351N", longitude: "11.5820E"},
        "berlin": {latitude: "52.5200N", longitude: "13.4050E"}
    };
    readonly & Entry entry2 = {
        "bordeaux": {latitude: "44.8378N", longitude: "0.5792W"},
        "paris": {latitude: "48.8566N", longitude: "2.3522E"}
    };
    RoMap roMap = {"germany": entry1, "france": entry2};
    return roMap;
}

isolated function lookup(string s) returns readonly & Entry? {
    // Accesses `m` directly without locking.
    return m[s];
}

public function main() {
    io:println(lookup("france"));
}
```

Executing the above code gives the output below.


Output:
$ bal run readonly_and_isolated.bal
{"bordeaux":{"latitude":"44.8378N","longitude":"0.5792W"},"paris":{"latitude":"48.8566N","longitude":"2.3522E"}}


# Readonly Objects and Classes

An object is `readonly` if all of its fields are `final` and are of types that are subtypes of the `readonly` type. Object `T` can be declared as readonly with `readonly & T`.
A class that belongs to the `readonly` type can be declared by prefixing the `readonly` keyword in the class declaration.


```ballerina
import ballerina/io;

// The `Timezone` is a `readonly` object type.
type TimeZone readonly & object {
   function getOffset(decimal utc) returns decimal;
};

readonly class FixedTimeZone {
    // Include the `readonly` object type named `TypeZone` using object type inclusion.
   *TimeZone;

   // The `final decimal` field named offset is read-only because the `decimal` basic type is
   // inherently immutable. 
   final decimal offset;

   function init(decimal offset) {
      self.offset = offset;
   }

   function getOffset(decimal utc) returns decimal {
      return self.offset;
   }
}

public function main() {
    // Create a new class object.
    FixedTimeZone timeZone = new(+5.30);

    io:println(timeZone is FixedTimeZone);
    io:println(timeZone is readonly & FixedTimeZone);
}
```


Output:
$ bal run readonly_objects_and_classes.bal
true
true


# Combining isolated functions and lock

Combining `isolated` functions and `lock` allows `isolated` functions to use `lock` to access mutable module-level state. Key concept is `isolated` root. A value `r` is an `isolated` root if mutable state reachable from `r` cannot be reached from outside except through `r`. 

An expression is an `isolated` expression if it follows rules that guarantee that its value will be an `isolated` root. E.g.,

- an expression with a type that is a subtype of `readonly` is always `isolated`
- an expression `[E1, E2]` is isolated if `E1` and `E2` are `isolated`
- an expression `f(E1, E2)` is `isolated` if `E1` and `E1` are `isolated`, and the type of `f` is an `isolated` function.


```ballerina
import ballerina/io;

type R record {
    int v;
};

// The initialization expression of an `isolated` variable
// has to be an `isolated` expression, which itself will be
// an `isolated` root.
isolated R r = {v: 0};

isolated function setGlobal(int n) {
    // An `isolated` variable can be accessed within
    // a `lock` statement.
    lock {
        r.v = n;
    }
}

public function main() {
    setGlobal(200);
    // Accesses the `isolated` variable within a
    // `lock` statement.
    lock {
       io:println(r);
    }
}
```

Executing the above code changes the value of `V` to 200 as shown below.


Output:
$ bal run combining_isolated_functions_and_lock.bal
{"v":200}


# Isolated variables

When a variable is declared as `isolated`, the compiler guarantees that it is an `isolated` root and accessed only within a `lock` statement. An isolated variable declaration must be a non-public module-level variable declaration initialized with an `isolated` expression. A `lock` statement that accesses an `isolated` variable must maintain `isolated` root invariant:

- access only one `isolated` variable
- call only `isolated` functions
- transfers of values in and out must use `isolated` expressions

The `isolated` functions are allowed to access `isolated` module-level variables, provided they follow the above rules.


```ballerina
import ballerina/io;

// Initializes an `isolated` variable using
// an `isolated` expression.
isolated int[] stack = [];

isolated function push(int n) {
    // Accesses `isolated` variable within a
    // `lock` statement.
    lock {
        stack.push(n);
    }
}

isolated function pop() returns int {
    lock {
        return stack.pop();
    }
}

public function main() {
    push(10);
    push(20);
    io:println(pop());
}
```

Executing the above code gives the output below.


Output:
$ bal run isolated_variables.bal
20


# Isolated methods

Object methods can be `isolated`. An `isolated` method is same as an `isolated` function with `self` treated as a parameter. An `isolated` method call is concurrency-safe if both the object is safe and the arguments are safe. This is not quite enough for service concurrency. When a `listener` makes calls to a `remote` or `resource` method,

- it can ensure the safety of arguments it passes
- it has no way to ensure the safety of the object itself (since the object may have fields)


```ballerina
import ballerina/io;

class EvenNumber {
    int i = 1;

    // `isolated` method.
    isolated function generate() returns int {
        lock {
            // Uses `self` to access mutable field `i`
            // within a `lock` statement.
            return self.i * 2;
        }
    }
}

public function main() {
    EvenNumber e = new;
    int c = e.generate();
    io:println(c);
}
```

Executing the above code gives the output below.


Output:
$ bal run isolated_methods.bal
2


# Isolated objects

An object defined as `isolated` is similar to a module with `isolated` module-level variables. Mutable fields of an `isolated` object,

- must be `private` and so can only be accessed using `self`
- must be initialized with an `isolated` expression
- must only be accessed within a `lock` statement
- `lock` statement must follow the same rules for `self` as for an `isolated` variable
- a field is mutable unless it is `final` and has a type that is a subtype of `readonly`

Isolated root concept treats `isolated` objects as opaque. Isolated functions can access a `final` variable whose type is an `isolated` object.


```ballerina
import ballerina/io;

// An `isolated` object’s mutable state is `isolated` from the
// rest of the program.
isolated class Counter {
    // `n` is a mutable field.
    private int n = 0;

    isolated function get() returns int {
        lock {
            // `n` can only be accessed using `self`.
            return self.n;
        }
    }

    isolated function inc() {
        lock {
            self.n += 1;
        }
    }
}

public function main() {
    // The object’s mutable state is accessible only via the
    // object itself making it an “isolated root”.
    Counter c = new;
    c.inc();
    int v = c.get();
    io:println(v);
}
```

Executing the above code gives the output below.


Output:
$ bal run isolated_objects.bal
1


# Inferring isolated 

`isolated` is a complex feature, which would be a lot for an application developer to understand. A typical Ballerina application consists of a single module that imports multiple library modules. Within a single module, the compiler infers `isolated` qualifiers. An object without mutable fields is inherently `isolated`. It is the application developer's responsibility to use `lock` statements where needed. E.g.,

- accessing `self` in a `service` object with mutable state
- accessing mutable module-level variables

Compiler can inform developer where missing locks are preventing a `service` object or method from being `isolated`.


```ballerina
import ballerina/io;

public function main() {
    // function's default worker, worker `A` and `B` run concurrently.
    worker A {
        // It is safe to access the parameters of `sayHello` for the
        // duration of the function call.
        string a = sayHello("John");
        io:println(a);
    }

    worker B {
        string b = sayHello("Anne");
        io:println(b);
    }

    // `sayHello` is inferred to be an `isolated` function.
    boolean c = sayHello is isolated function (string str) returns string;
    io:println(c);
}

function sayHello(string name) returns string {
    return "Hello " + name;
}
```

Executing the above code gives the output below.


Output:
$ bal run inferring_isolated.bal
true
Hello Anne
Hello John


# Run strands safely on a separate thread based on isolation

The isolated feature in Ballerina supports identifying cases in which strands created by a start action, or a named worker can be run safely on separate threads.

A `start` action is isolated if the function or method it calls has a type that is isolated and the expression for every argument is an isolated expression. The object whose method is called by the method call or remote method call is treated as an argument. An isolated `start` action is allowed in an isolated function and the strand created by the `start` action will run on a separate thread from the current thread.

The strand created by a named worker can run on a separate thread from the default worker if the body of the worker satisfies the requirements for an isolated function.


```ballerina
import ballerina/io;

final int[] & readonly intArr = [4, 2, 10, 8, 6];

isolated function f1(int[] arr) returns int[] {
    return arr.sort();
}

function f2(int[] arr) returns int[] {
    return arr.sort();
}

isolated function f3() {
    // An isolated `start` action is allowed in an isolated function.
    // Here, the strand created by the `start` action will run on a separate thread.
    future<int[]> _ = start f1([4, 2, 8, 6]);
}

isolated function f4() {
    // A named worker is allowed in an isolated function.
    // Here, the strand created by a named worker can run on a separate thread
    // if the body of the worker satisfies the requirements for an isolated function.
    worker A {
        int[] _ = f1(intArr);
    }
}

function f5() {
    future<int[]> _ = start f1([4, 2, 8, 6]);
}

function f6() {
    worker A {
        int[] _ = f2(intArr);
    }
}

public function main() {
    // `f2` is inferred to be isolated.
    io:println(f2 is isolated function (int[]) returns int[]);
    // `f5` is inferred to be isolated.
    io:println(f5 is isolated function ());
    // `f6` is inferred to be isolated.
    io:println(f6 is isolated function ());
}
```


Output:
$ bal run_strands_safely_on_separate_threads.bal
true
true
true

