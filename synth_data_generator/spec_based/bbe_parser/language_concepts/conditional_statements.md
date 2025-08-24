# If statement

`if` statements are used for conditional execution. Conditions following `if` must be boolean and if the condition is true, then, the corresponding statement block is executed. If the condition of the `if` statement is false, then, one of the following `else if` blocks executes if the particular `else if` statement condition is true. If none of the conditions are true, then, the `else` block executes.


```ballerina
import ballerina/io;

function getGrades(int score) returns string {
    // Parentheses are optional in conditions.
    // However, curly braces are required in `if/else` statements.
    if 0 < score && score < 55 {
        return "F";
    } else if 55 <= score && score < 65 {
        return "C";
    } else if 65 <= score && score < 75  {
        return "B";
    } else if 75 <= score && score <= 100 {
        return "A";
    } else {
        return "Invalid grade";
    }
}

public function main() {
    int score = 66;
    string grade = getGrades(score);
    io:println(grade);

    int|string newScore = 77;

    // The `if` statement can be used for type narrowing.
    if newScore is int {
        io:println(getGrades(newScore));
    } else {
        io:println("Score is not an integer");
    }

}
```


Output:
$ bal run if_statement.bal
B
A

## Related links
- [Boolean](/learn/by-example/boolean/)


# Match statement

`match` statement is similar to `switch` statement in some other languages. It matches the value, not the type. `==` is used to test whether the left hand side matches the value being matched. The left hand side can be a simple literal (`nil`, `boolean`, `int`, `float`, `string`) identifier referring to a constant.

Left hand side of `_` matches if the value is of type `any`. You can use `|` to match more than one value.


```ballerina
import ballerina/io;

const SWITCH_STATUS = "ON";

function matchValue(any val) returns string {
    // The value of the `val` variable is matched against the given value match patterns.
    match val {
        1 => {
            return "Move forward";
        }
        // Use `|` to match more than one value.
        2|3 => {
            return "Turn";
        }
        "STOP" => {
            return "STOP";
        }
        SWITCH_STATUS => {
            return "Switch ON";
        }
        // Use `_` to match type `any`.
        _ => {
            return "Invalid instruction";
        }
    }

}

public function main() {
    io:println(matchValue(1));
    io:println(matchValue(2));
    io:println(matchValue("STOP"));
    io:println(matchValue(SWITCH_STATUS));
    io:println(matchValue("default"));
}
```


Output:
$ bal run match_statement.bal
Move forward
Turn
STOP
Switch ON
Invalid instruction

## Related links
- [If statement](/learn/by-example/if-statement/)


# Match guard in `match` statement

A match-guard is an expression that is used in a `match` clause to determine whether the clause should be executed. A `match` clause will only be executed if its match-guard evaluates to true.

A function call is only allowed with an expression in a match-guard when there is no possibility that it can mutate the value being matched.


```ballerina
import ballerina/io;

const switchStatus = "ON";

function matchValue(any val, boolean isObstructed, float powerPercentage) returns string {
    // The value of the `val` variable is matched against the given value match patterns.
    match val {
        // The `if !isObstructed` match guard is used.
        1 if !isObstructed => {
            // This block will execute if `!isObstructed` is true.
            return "Move forward";
        }
        // Use `|` to match more than one value.
        2|3 => {
            return "Turn";
        }
        //The `if 25.0 < powerPercentage` match guard is used.
        4 if 25.0 < powerPercentage => {
            // This block will execute if `25.0 < powerPercentage` is true.
            return  "Increase speed";
        }
        "STOP" => {
            return "STOP";
        }
        switchStatus => {
            return "Switch ON";
        }
        // Use `_` to match type `any`.
        _ => {
            return "Invalid instruction";
        }
    }
}

public function main() {
    io:println(matchValue(1, false, 36.0));
    io:println(matchValue(4, false, 36.0));
}
```


Output:
$ bal run match_guard_in_match_statement.bal
Move forward
Increase speed

## Related links
- [If statement](/learn/by-example/if-statement/)
- [Match statement](/learn/by-example/match-statement/)


# Binding patterns in the `match` statement

Binding patterns can be used in a match statement to bind parts of a successful match to variables.
You can use the rest binding pattern (`...r`) in a binding pattern of a `match` statement to bind the fields that are not explicitly bound in the binding pattern. This is particularly useful when working with open records.


```ballerina
import ballerina/io;

type Position record {
    int x;
    int y;
};

type PositionRecord record {
    Position p;
};

function matchFn1(Position position) {
    match position {
        // The binding pattern below matches mappings that contain at least the fields with the `x` and `y` keys.
        // The values of these fields can be accessed via the `x` and `y` variables within this block.
        var {x, y} => {
            io:println(x, ", ", y);
        }
    }
}

function matchFn2(Position position) {
    match position {
        // The binding pattern below also has a rest binding pattern to capture the additional fields
        // that may be specified in the open record value assigned to the `position` variable.
        // Type of the `rest` variable can be considered a map of `anydata`. However, it cannot contain the
        // `x` or `y` keys. This can be represented using the `never` type as explained in the example for
        // the `never` type.
        var {x, y, ...rest} => {
            io:println(x, ", ", y, ", ", rest);
        }
    }
}

function matchFn3(PositionRecord r) {
    match r {
        // The pattern below matches a mapping that has a field with the `p` key and a value that is another
        // mapping that contains at least the fields with `x` and `y` keys.
        var {p: {x, y}} => {
            io:println(x, ", ", y);
        }
    }
}

public function main() {
    Position position = {x: 1, y: 2, "u": 3 , "v": 4};
    matchFn1(position);
    matchFn2(position);

    PositionRecord r = {p: position};
    matchFn3(r);

}
```


Output:
$ bal run binding_patterns_in_match_statement.bal
1, 2
1, 2, {"u":3,"v":4}
1, 2

## Related links
- [Match statement](/learn/by-example/match-statement/)
- [If statement](/learn/by-example/if-statement/)
- [Typed binding pattern](/learn/by-example/typed-binding-pattern)

