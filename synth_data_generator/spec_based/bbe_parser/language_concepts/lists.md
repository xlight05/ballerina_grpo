# Arrays

An array can be used to hold a set of values of the same type. The array type can be defined as `T[n]` in which `T` is the element type and `n` is the length of the array. `n` must be an integer literal or constant reference of type `int`. Optionally, you can create a variable-length array by defining an array without `n` as `T[]`.

The length of the array can be inferred from the context by defining the array as `T[*]`. The length of the array should be known in compile time.


```ballerina
import ballerina/io;
 
const LENGTH = 3;
 
public function main() {
    // Declare an int array of length 3.
    int[3] numbers = [1, 2, 3];
    io:println(numbers);
 
    // Use a constant reference as the array length.
    string[LENGTH] animals = ["cat", "dog", "mouse"];
    io:println(animals);
 
    // Declare a variable-length array.
    int[] indexes = [1, 2];
    indexes = [1, 2, 3, 4];
    io:println(indexes);
 
    // Length of the array can be inferred using `*`. The example below will declare an array of length 3.
    string[*] colors = ["red", "green", "blue"];
    io:println(colors);
 
    // Elements of an array can be accessed using member access expression.
    string firstColor = colors[0];
    io:println(firstColor);
 
    // Members of an array can be updated using member access expression in the LHS of an assignment.
    colors[0] = "pink";
    io:println(colors);
 
    string[] names = ["Mike", "Amy", "Korina"];
    // New members can be pushed to an open array by using the `array:push()` method.
    names.push("Peter");
    io:println(names);
 
    int length = names.length();
    // The `array:length()` method can be used to get the length of an array.
    io:println(length);
 
    // An element can be removed using the `array:remove(n)` method by passing the index.
    string secondPerson = names.remove(1);
    io:println(secondPerson);
    io:println(names.length());
 
    string[] fullNames = [];
    // Array can be iterated using a foreach statement.
    // There are other ways like query expressions for the same purpose.
    // This will iterate over the `names` array and create a new array by adding the surnames to each name.
    foreach string name in names {
        fullNames.push(string `${name} Johnson`);
    }

    io:println(fullNames);
}
```


Output:
$ bal run arrays.bal
[1,2,3]
["cat","dog","mouse"]
[1,2,3,4]
["red","green","blue"]
red
["pink","green","blue"]
["Mike","Amy","Korina","Peter"]
4
Amy
3
["Mike Johnson","Korina Johnson","Peter Johnson"]

## Related links
- [Manipulating an array `(lang.array)`](https://lib.ballerina.io/ballerina/lang.array)
- [Tuples](/learn/by-example/tuples)
- [Nested arrays](/learn/by-example/nested-arrays)
- [Filler values of a list](/learn/by-example/filler-values-of-a-list)
- [List sub typing](/learn/by-example/list-subtyping)
- [List equality](/learn/by-example/list-equality)


# Nested arrays

Ballerina supports nested arrays where the element type is also an array type `T[p][q][r]`. Specifically, `T[p][q][r]` is interpreted as `((T[r])[q])[p]`. Hence, `T[p][q]` will construct an array of size `p` where the element type is `T[q]`. This is to be aligned with the member access expression where `v[i][j]` will evaluate to a value of type `T` if and only if `0 ≤ i ≤ p` and `0 ≤ j ≤ q`.


```ballerina
import ballerina/io;

public function main() {
    // Declare an array of length 3, where the members are arrays of length 2.
    string[3][2] orderItems = [["carrot", "apple"], ["avocado", "egg"], ["fish", "banana"]];
    io:println(orderItems);

    // Declare an array of length 2, where the element type is an array of variable length.
    string[2][] orderItems2 = [["carrot", "apple"], ["avocado", "egg", "fish", "banana"]];
    io:println(orderItems2);

    // Inferring supported only for the first dimension of the array type descriptor
    string[*][] orderItems3 = [["carrot", "apple"], ["avocado", "egg", "fish", "banana"]];
    io:println(orderItems3);

    // Accessing a nested array.
    // This will access first item of the third order.
    string item = orderItems3[1][0];
    io:println(item);

    // Updating a nested array.
    // This will update first item of the third order.
    orderItems3[1][0] = "apple";
    io:println(orderItems3);
}
```


Output:
$ bal run nested_arrays.bal
[["carrot","apple"],["avocado","egg"],["fish","banana"]]
[["carrot","apple"],["avocado","egg","fish","banana"]]
[["carrot","apple"],["avocado","egg","fish","banana"]]
avocado
[["carrot","apple"],["apple","egg","fish","banana"]]

## Related links
- [Arrays](/learn/by-example/arrays)
- [Manipulating an array `(lang.array)`](https://lib.ballerina.io/ballerina/lang.array)
- [Tuples](/learn/by-example/tuples)
- [Filler values of a list](/learn/by-example/filler-values-of-a-list)
- [List sub typing](/learn/by-example/list-subtyping)
- [List equality](/learn/by-example/list-equality)


# Tuples

The tuple type is another structured type which creates a list of values like arrays. The main difference between the arrays and the tuples is that an array has only one type applicable to every member of its list. In contrast, in a tuple type, you can individually specify the types for each member. Tuples are most suitable for describing lists with multiple types. Tuples can be used to return multiple values from a function.

Tuple type can be declared as a comma separated list of types inside a square bracket `[ ]`.


```ballerina
import ballerina/io;
 
public function main() {
    // Declare a tuple of length 3 where the type of each members are `string`, `int`, `boolean` respectively.
    [string, int, boolean] person = ["Mike", 24, false];
    io:println(person);
 
    // Tuple with member type descriptors of same type is equivalent to array with a length.
    // This is equivalent to `int[3]``.
    [int, int, int] numbers = [1, 2, 3];
    io:println(numbers);
 
    // Members of a tuple can be accessed using member access expression.
    int age = person[1];
    io:println(age);
 
    // Members of a tuple can be updated using member access expression in LHS of a assignment
    person[1] = 25;
    io:println(person);
 
    int length = person.length();
    // `array:length()` method can be used to get the length of a tuple
    io:println(length);
 
    // Tuples can be used to return multiple values from a function.
    var personDetails = getPersonDetails();
    io:println(personDetails);
}
 
function getPersonDetails() returns [int, boolean] {
    return [30, true];
}
```


Output:
$ bal run tuples.bal
["Mike",24,false]
[1,2,3]
24
["Mike",25,false]
3
[30,true]

## Related links
- [Arrays](/learn/by-example/arrays)
- [Manipulating an array `(lang.array)`](https://lib.ballerina.io/ballerina/lang.array)
- [Filler values of a list](/learn/by-example/filler-values-of-a-list)
- [List sub typing](/learn/by-example/list-subtyping)
- [List equality](/learn/by-example/list-equality)


# Rest type in tuples

A Tuple type descriptor can optionally contain a tuple rest descriptor. It can be described as `[R...]`. This implies that the tuple can contain zero or more members after the `nth` member where the type of those members are `R`. Rest type descriptor should be the last member type descriptor in the tuple. Tuples are not open by default.


```ballerina
import ballerina/io;

public function main() {
    // declare a tuple with zero or more `int` members after the first member of type `string`.
    [string, int...] scoreList = ["John", 55, 43, 65, 65];
    io:println(scoreList);

    [string, int...] secondScoreList = ["Amy"];
    io:println(secondScoreList);

    // [T...] is equivalent to array T[].
    [int...] scores = [];
    io:println(scores);

    scores = [23, 53];
    io:println(scores);

    // New members can be pushed to a tuple with rest type by using `array:push()` method
    scores.push(43);
    io:println(scores);
}
```


Output:
$ bal run rest_type_in_tuples.bal
["John",55,43,65,65]
["Amy"]
[]
[23,53]
[23,53,43]

## Related links
- [Tuples](/learn/by-example/tuples)
- [Arrays](/learn/by-example/arrays)
- [Manipulating an array `(lang.array)`](https://lib.ballerina.io/ballerina/lang.array)
- [Filler values of a list](/learn/by-example/filler-values-of-a-list)
- [List sub typing](/learn/by-example/list-subtyping)
- [List equality](/learn/by-example/list-equality)


# Filler values of a list

Lists can be initialized with the help of filler values. These are the default values that a list member will be initialized with if you do not provide a value in the list constructor. This gives you the flexibility to assign the actual values later for lists.


```ballerina
import ballerina/io;
 
public function main() {
    // Since the filler value for int is `0`,
    // the `severity` array will be initialized as [0, 0, 0].
    int[3] severity = [];
    io:println(severity);
 
    // Since the filler value for `boolean` is `false` and the rest type can contain no members,
    // the `scores` will be initialized as `[false]`.
    [boolean, int...] scores = [];
    io:println(scores);
 
    // As the filler value for string is `""`,
    // the `names` array will be initialized as ["John", "Mike", ""].
    string[3] names = ["John", "Mike"];
    io:println(names);
 
    // As the filler value for the list is an empty list,
    // the `orderItems` tuple will be initialized as `[["carrot", "apple"], ["avacado", "egg"], ["", ""]]``.
    string[3][2] orderItems = [["carrot", "apple"], ["avocado", "egg"]];
    io:println(orderItems);
}
```


Output:
$ bal run filler_values_of_a_list.bal
[0,0,0]
[false]
["John","Mike",""]
[["carrot","apple"],["avocado","egg"],["",""]]

## Related links
- [Tuples](/learn/by-example/tuples)
- [Arrays](/learn/by-example/arrays)
- [Nested arrays](/learn/by-example/nested-arrays)


# List subtyping

An array with a length is a subtype of an array of same member type descriptor without a length. Two arrays with the same length or  without a length is a subtype of the other if the member type descriptor is a subtype of the other. Tuple type `T` is a subtype of  type `T1` if the set of values allowed in `T` is a sub set of values allowed in `T1`


```ballerina
import ballerina/io;

public function main() {
    int[3] numbers = [144, 232, 322];
    // `numbers`, of type `int[3]`, will be a subtype of `int[]`
    // since `T[n]` is a subtype of `T[]`
    io:println(numbers is int[]);

    byte[3] numbers2 = [1, 2, 3];
    // `numbers2`, of type byte[3], will be a subtype of `int[3]`
    // since `byte` is a subtype of `int` and lengths are the same
    io:println(numbers2 is int[3]);
    
    // `numbers2`, of type byte[3], will be a subtype of `int[]`
    // since `byte` is a subtype of `int` and `T[n]` is a subtype of `T[]`
    io:println(numbers2 is int[]);

    [byte, string] person = [1, "Mike"];
    // `[byte, string]` is a subtype of `[int, anydata]`
    io:println(person is [int, anydata]);
    
    // `[byte, string]` is a subtype of `[int, anydata...]`
    io:println(person is [int, anydata...]);
    
    // `int[3]` is a subtype of `[int, anydata...]`
    io:println(numbers is [int, anydata...]);
}
```


Output:
$ bal run list_subtyping.bal
true
true
true
true
true
true

## Related links
- [Tuples](/learn/by-example/tuples)
- [Arrays](/learn/by-example/arrays)
- [List equality](/learn/by-example/list-equality)


# List equality

You can use `==` and `!=` on lists to check the deep equality of two lists: two lists are deep equal if they have the same members in the same order. Deep equality only works for `anydata` lists. `===` and `!==` check for the exact equality, which matches the references of the lists.


```ballerina
import ballerina/io;

public function main() {
    int[] a = [1];
    int[1] b = [1];
    // Output will be `true` as the values are the same.
    io:println(a == b);
    
    // Output will be `false` as the references are different.
    io:println(a === b);
    
    // Output will be `true` as the references are the same.
    io:println(a === a);
    
    // This will assign the reference `a` to `c`.
    int[] c = a;
    // Output will be `true` as the references are the same.
    io:println(a === c);

    string[3][2] orderItems = [["carrot", "apple"], ["avacado", "egg"], ["fish", "banana"]];
    string[3][2] orderItems2 = [["carrot", "apple"], ["avacado", "egg"], ["fish", "banana"]];
    // Output will be `true` as the order items are the same.
    io:println(orderItems == orderItems2);
    
    // Output will be `false` as the order items are the same.
    io:println(orderItems != orderItems2);
    
    // Output will be `true` as the references are different.
    io:println(orderItems !== orderItems2);

    string[3][2] orderItems3 = [["avacado", "egg"], ["carrot", "apple"], ["fish", "banana"]];
    // Output will be `false` as the order of the items are different.
    io:println(orderItems == orderItems3);
}
```


Output:
$ bal run list_equality.bal
true
false
true
true
true
false
true
false

## Related links
- [Tuples](/learn/by-example/tuples)
- [Arrays](/learn/by-example/arrays)
- [Expression equality](/learn/by-example/expression-equality)
- [List sub typing](/learn/by-example/list-subtyping)


# Binary data

Binary data is represented by arrays of byte values. It is a special syntax for byte arrays in `Base16` and `Base64`. The encoding tables of both `Base16` and `Base64` are the same as `RFC 4648`. A byte is an int in the range `0` to `0xFF` and it is a subtype of `int`.


```ballerina
import ballerina/io;
 
public function main() {
    // Creates a `byte` array using the `base16` byte array literal.
    byte[] arr1 = base16 `55 EE 66 FF 77 AB`;
    io:println(arr1);
    
    // Creates a `byte` array using the `base64` byte array literal.
    byte[] arr2 = base64 `ABCD pqrs 5678 +/12`;
    io:println(arr2);
}
```


Output:
$ bal run binary_data.bal
[85,238,102,255,119,171]
[0,16,131,166,170,236,231,174,252,251,253,118]

## Related links
- [Arrays](/learn/by-example/arrays)
- [Byte type](/learn/by-example/byte-type)
- [Integers](/learn/by-example/integers)

