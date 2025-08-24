# Array/map symmetry

Ballerina provides a fine symmetry between lists and mappings. Lists are indexed by integers and mappings are indexed by strings. In terms of the JSON format, lists are represented by arrays and mappings are represented by objects.

The constructor for lists uses square brackets and the constructor for mappings uses curly brackets. Both list and mappings types can be described in two ways using uniform member types and per-index member types. A list with a uniform  `T` member type is an array declared as `T[]`. A mapping with a uniform `T` type member is a map declared as `map<T>`. Similarly, a list with per-index member types `T0` and `T1` is a tuple, declared as `[T0, T1]`, and a mapping with per-index member types is a record declared as `record { Tx x; Ty y; }`. You can have an open type using the `...` notation. In the case of lists, an open type is declared as a tuple type as `[T0, Tr...]`. In the case of mappings, it is a record type declared as `record {| Tx x; Tr...; |}`.


```ballerina
import ballerina/io;

public function main() {
    // List constructors are used to construct list values.
    // Arrays are lists with a uniform member type.
    string[] list = ["foo", "bar"];

    // Mapping constructors are used to construct mapping values.
    // Maps are mappings with a uniform member type.
    map<int> mapping = {x: 1, y: 2};

    // Indexing is used with lists and mappings to access members.
    // Index type of lists is `int`.
    string listMember = list[0];
    io:println(listMember);

    // Index type of mappings is `string`.
    int? mapIndex = mapping["x"];
    io:println(mapIndex);

    // A tuple type can be used to define per-index member types in a list.
    [int, string, boolean] tuple = [1, "John", true];

    int firstTupleMember = tuple[0];
    string secondTupleMember = tuple[1];
    boolean thirdTupleMember = tuple[2];

    io:println(`Tuple [${firstTupleMember}, ${secondTupleMember}, ${thirdTupleMember}]`);

    // A record type can be used to define per-index member types in a mapping.
    record {
        int id;
        string name;
        boolean checked;
    } rec = {id: 1, name: "John", checked: true};

    int id = rec.id;
    string name = rec.name;
    boolean checked = rec.checked;

    io:println(`record {id: ${id}; name: ${name}; checked: ${checked}}`);

    // Declares a tuple type as an open type.
    // Tuple type with zero or more boolean values after the first two members.
    [int, string, boolean...] openList = [1, "John"];
    io:println(openList);

    [int, string, boolean...] openList2 = [1, "John", true, false];
    io:println(openList2);

    // Declares a record type as an open type.
    // Record type with zero or more boolean fileds after the first two fields.
    record {|
        int id;
        string name;
        boolean...;
    |} openRecord = {id: 1, name: "John"};
    io:println(openRecord);

    record {|
        int id;
        string name;
        boolean...;
    |} openRecord2 = {id: 1, name: "John", "checked": true};
    io:println(openRecord2);
}
```


Output:
$ bal run array_map_symmetry.bal
foo
1
Tuple [1, John, true]
record {id: 1; name: John; checked: true}
[1,"John"]
[1,"John",true,false]
{"id":1,"name":"John"}
{"id":1,"name":"John","checked":true}

