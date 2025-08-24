# Foreach statement

The `foreach` statement iterates over an `iterable` value such as arrays, tuples, maps, records, string, and tables etc. by executing a block of statements for each value in the iteration order. For a string value, it will iterate over each code point of the string.

The syntax contains a variable and an `in` keyword followed by an expression and a block of statements. The variable can also be in the form of a type binding pattern and the expression can be an action invocation, which should evaluate to an iterable value.


```ballerina
import ballerina/io;

public function main() {

    string[] names = ["Bob", "Jo", "Ann", "Tom"];
    // Loop through a list.
    foreach string name in names {
        io:println(name);
    }

    // Iterate a structure.
    map<int> grades = { Bob : 65, Jo : 70, Ann : 75, Tom : 60};
    int sum = 0;
    foreach int grade in grades {
      sum += grade;
    }

    io:println("Average :", sum/grades.length());

    // Binding patterns can be used with the `foreach` statement.
    // Values in `resultList` are assigned to `name`, `grade` variables in the binding pattern.
    [string, int][] resultList = [["Bob", 65], ["Jo", 70], ["Ann", 75], ["Tom", 60]];
    // Binding patterns (e.g., `[string, int]` and `[name, grade]`) are used with the `foreach` statement.
    foreach [string, int] [name, grade] in resultList {
        io:println("Name:", name, " ", "Grade:", grade);
    }

}
```


Output:
$ bal run foreach_statement.bal
Bob
Jo
Ann
Tom
Average :67
Name:Bob Grade:65
Name:Jo Grade:70
Name:Ann Grade:75
Name:Tom Grade:60

## Related links
- [Break statement](/learn/by-example/break-statement/)
- [Continue statement](/learn/by-example/continue-statement/)
- [While statement](/learn/by-example/while-statement/)


# While statement

The `while` statement can be used to repeat a block of statements until a boolean condition is true. The parentheses `( )` around the boolean expression are not required. However, it is required to enclose the statement block using curly braces `{ }`.


```ballerina
import ballerina/io;

public function main() {

    // Loop through a list
    string[] names = ["Bob", "Jo", "Ann", "Tom"];
    int i = 0;
    while i < names.length() {
        io:println(names[i]);
        i += 1;
    }
}
```


Output:
$ bal run while_statement.bal
Bob
Jo
Ann
Tom

## Related links
- [Break statement](/learn/by-example/break-statement/)
- [Continue statement](/learn/by-example/continue-statement/)
- [Foreach statement](/learn/by-example/foreach-statement/)


# Break statement

A `break` statement can be used to terminate the execution within the nearest enclosing `while` or `foreach` statement.


```ballerina
import ballerina/io;

public function main() {
    foreach int i in 0...9 {
        // Loop breaks when the condition is satisfied.
        if (i > 5) {
            break;
        }

        io:println(i);
    }

    int i = 0;
    while true {
        // Loop breaks when the condition is satisfied.
        if i > 5 {
            break;
        }

        io:println(i);
        i = i + 1;
    }
}
```


Output:
$ bal run break_statement.bal
0
1
2
3
4
5
0
1
2
3
4
5

## Related links
- [Continue statement](/learn/by-example/continue-statement/)
- [While statement](/learn/by-example/while-statement/)
- [Foreach statement](/learn/by-example/foreach-statement/)


# Continue statement

`continue` statements can be used to skip the current iteration within a nearest enclosing `while` and `foreach` statement.


```ballerina
import ballerina/io;

public function main() {
    foreach int i in 0...5 {
        if (i == 2) {
            // A `continue` statement can be used to skip the current iteration.
            continue;
        }

        io:println(i);
    }

    int i = 0;
    while i <= 5 {
        if i == 2 {
            i = i + 1;
            // A `continue` statement can be used to skip the current iteration.
            continue;
        }

        io:println(i);
        i = i + 1;
    }
}
```


Output:
$ bal run continue_statement.bal
0
1
3
4
5
0
1
3
4
5

## Related links
- [Break statement](/learn/by-example/break-statement/)
- [While statement](/learn/by-example/while-statement/)
- [Foreach statement](/learn/by-example/foreach-statement/)


# int:range function

The `int:range` lang library function returns an iterable object, which iterates over a range of integers.
This is particularly useful when creating a loop with a decrementing looping variable or increment/decrement with a step.


```ballerina
import ballerina/io;

public function main() {
    int[] loop1 = [];
    // Using `int:range(0, 5, 2)` in the `foreach` statement results in the iteration over a range of integers
    // from 0 to 5 (excluding) with a step of 2 between each integer (i.e., 0, 2, 4).
    foreach int i in int:range(0, 5, 2) {
        loop1.push(i);
    }

    io:println(loop1);

    int[] loop2 = [];
    // A negative step also can be used to get a descending set of integers (i.e., 5, 3, 1).
    foreach int i in int:range(5, 0, -2) {
        loop2.push(i);
    }

    io:println(loop2);
}
```


Output:
$ bal run int_range.bal
[0,2,4]
[5,3,1]

## Related links
- [Langlib functions](/learn/by-example/langlib-functions)
- [Foreach statement](/learn/by-example/foreach-statement)

