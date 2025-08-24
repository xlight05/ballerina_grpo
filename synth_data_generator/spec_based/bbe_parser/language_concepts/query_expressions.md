# Query expressions

A query expression is similar to the `SQL` query syntax where you can construct a list, a mapping, a table, a stream, or a sequence by iterating over an iterable value.

A query expression consists of a sequence of clauses starting with a `from` clause and ending with a `select` clause.


```ballerina
import ballerina/io;
 
public function main() {
    int[] nums = [1, 2, 3, 4];
 
    // The `from` clause works similar to a `foreach` statement.
    int[] numsTimes10 = from var i in nums
                        // The `select` clause is evaluated for each iteration.
                        select i * 10;
    io:println(numsTimes10);
 
    // A `where` clause can be used to filter iterable values.
    // It can occur multiple times anywhere between a `from` and `select` clause.
    // This will pass the frame to the `select` clause only if `i % 2 == 0` is true.
    int[] evenNums = from int i in nums
                     where i % 2 == 0
                     select i;
    io:println(evenNums);
 
    // The `order by` clause can be used to sort the result in 
    // `ascending` or `descending` order.
    int[] numsReversed = from int i in nums
                         order by i descending
                         select i;
    io:println(numsReversed);
 
    // Iterating a string value using the query expression.
    string languageName = "Ballerina";
    string newName = from var char in languageName
                     select char + char;
 
    io:println(newName);
}
```


Output:
$ bal run query_expressions.bal
[10,20,30,40]
[2,4]
[4,3,2,1]
BBaalllleerriinnaa

## Related links
- [Query expressions](/learn/by-example/query-expressions)
- [Sort iterable objects using query](/learn/by-example/sort-iterable-objects)
- [Let clause in query expression](/learn/by-example/let-clause)
- [Limit clause in query expression](/learn/by-example/limit-clause)
- [Joining iterable objects using query](/learn/by-example/joining-iterable-objects)
- [Querying tables](/learn/by-example/querying-tables)
- [Create maps with query expression](/learn/by-example/create-maps-with-query)
- [Create tables with query expression](/learn/by-example/create-tables-with-query)
- [Create streams with query expression](/learn/by-example/create-streams-with-query)
- [On conflict clause in query expression](/learn/by-example/on-conflict-clause)
- [Nested query expressions](/learn/by-example/nested-query-expressions)


# Sort iterable objects

The `order by` clause in the query expression can be used to sort the elements in a collection. Ordering works consistently with the `<`, `<=`, `>`, `>=` operators. Some comparisons involving `()` and float `NaN` are considered unordered. Therefore, if these unordered types are encountered in the query, they will be returned as the last elements of the ordered collection.

The syntax to write an `order by` clause is `order by expression orderDirection`. The order direction can be `ascending` or `descending`.


```ballerina
import ballerina/io;

type Employee record {
    string firstName;
    string lastName;
    decimal salary;
};

public function main() {
    Employee[] employees = [
        {firstName: "Jones", lastName: "Welsh", salary: 1000.00},
        {firstName: "Anne", lastName: "Frank", salary: 5000.00},
        {firstName: "Rocky", lastName: "Irving", salary: 6000.00},
        {firstName: "Anne", lastName: "Perera", salary: 3000.00},
        {firstName: "Jermaine", lastName: "Perera", salary: 4000.00},
        {firstName: "Rocky", lastName: "Puckett", salary: 6000.00},
        {firstName: "Jermaine", lastName: "Kent", salary: 4000.00}
    ];

    Employee[] sorted = from var e in employees
                        // The `order by` clause sorts the output items based on the given 
                        // `order-key` and the `order-direction`.
                        // The `order-key` must be an ordered type.
                        // The `order-direction` is `ascending` if not specified explicitly.
                        order by e.firstName ascending, e.lastName descending
                        select e;

    foreach Employee e in sorted {
        io:println(e.firstName, " ", e.lastName);
    }
}
```


Output:
$ bal run sort_iterable_objects.bal
Anne Perera
Anne Frank
Jermaine Perera
Jermaine Kent
Jones Welsh
Rocky Puckett
Rocky Irving

## Related links
- [Query expressions](/learn/by-example/query-expressions)
- [Let clause in query expression](/learn/by-example/let-clause)
- [Limit clause in query expression](/learn/by-example/limit-clause)
- [Joining iterable objects using query](/learn/by-example/joining-iterable-objects)
- [Querying tables](/learn/by-example/querying-tables)
- [Create maps with query expression](/learn/by-example/create-maps-with-query)
- [Create tables with query expression](/learn/by-example/create-tables-with-query)
- [Create streams with query expression](/learn/by-example/create-streams-with-query)
- [On conflict clause in query expression](/learn/by-example/on-conflict-clause)
- [Nested query expressions](/learn/by-example/nested-query-expressions)


# `let` clause

The `let` clause can be used to define temporary variables inside a query expression. It can occur multiple times anywhere between the `from` and `select` clauses. The semantics are similar to `XQuery FLWOR`.


```ballerina
import ballerina/io;

type Student record {|
    string first;
    string last;
    int mathematics;
    int english;
|};

public function main() {
    Student[] students = [
        {first: "Melina", last: "Kodel", mathematics: 79, english: 83},
        {first: "Tom", last: "Riddle", mathematics: 69, english: 45}
    ];

    int[] names = from var student in students
                  // The `let` clause binds the variables.
                  let int sum = (student.mathematics + student.english)
                  where sum > 0
                  let int avg = sum / 2
                  select avg;

    io:println(names);

    // The `let` clause supports multiple variable declarations separated by `,`.
    names = from var student in students
                   let int sum = (student.mathematics + student.english), int avg = sum / 2
                   where sum > 0
                   select avg;

    io:println(names);
}
```


Output:
$ bal run let_clause.bal
[81,57]
[81,57]

## Related links
- [Query expressions](/learn/by-example/query-expressions)
- [Sort iterable objects using query](/learn/by-example/sort-iterable-objects)
- [Limit clause in query expression](/learn/by-example/limit-clause)
- [Joining iterable objects using query](/learn/by-example/joining-iterable-objects)
- [Querying tables](/learn/by-example/querying-tables)
- [Create maps with query expression](/learn/by-example/create-maps-with-query)
- [Create tables with query expression](/learn/by-example/create-tables-with-query)
- [Create streams with query expression](/learn/by-example/create-streams-with-query)
- [On conflict clause in query expression](/learn/by-example/on-conflict-clause)
- [Nested query expressions](/learn/by-example/nested-query-expressions)


# `limit` clause

The `limit` clause limits the number of results from the earlier clauses.


```ballerina
import ballerina/io;

type Employee record {
    string firstName;
    string lastName;
    decimal salary;
};

public function main() {
    Employee[] employees = [
        {firstName: "Jones", lastName: "Welsh", salary: 1000.00},
        {firstName: "Anne", lastName: "Frank", salary: 5000.00},
        {firstName: "Michael", lastName: "Cain", salary: 10000.00},
        {firstName: "Tom", lastName: "Hiddleston", salary: 2000.00}
    ];

    Employee[] top3 = from var e in employees
                      order by e.salary descending
                      // The `limit` clause limits the number of output items to 3.
                      limit 3
                      select e;

    foreach var emp in top3 {
        io:println(emp);
    }
}
```


Output:
$ bal run limit_clause.bal
{"firstName":"Michael","lastName":"Cain","salary":10000.00}
{"firstName":"Anne","lastName":"Frank","salary":5000.00}
{"firstName":"Tom","lastName":"Hiddleston","salary":2000.00}

## Related links
- [Query expressions](/learn/by-example/query-expressions)
- [Sort iterable objects using query](/learn/by-example/sort-iterable-objects)
- [Let clause in query expression](/learn/by-example/let-clause)
- [Limit clause in query expression](/learn/by-example/limit-clause)
- [Joining iterable objects using query](/learn/by-example/joining-iterable-objects)
- [Querying tables](/learn/by-example/querying-tables)
- [Create maps with query expression](/learn/by-example/create-maps-with-query)
- [Create tables with query expression](/learn/by-example/create-tables-with-query)
- [Create streams with query expression](/learn/by-example/create-streams-with-query)
- [On conflict clause in query expression](/learn/by-example/on-conflict-clause)
- [Nested query expressions](/learn/by-example/nested-query-expressions)


# Join iterable objects

A `join` clause performs an inner or left outer equi-join. The result is similar to using the nested `from` clauses and a `where` clause. Variables declared in the query expression before the join clause are accessible only on the left side of the join condition, while variables declared in the join clause are accessible only on the right side of the join condition.


```ballerina
import ballerina/io;

type User record {|
    int id;
    string name;
|};

type Login record {|
    int userId;
    string time;
|};

public function main() {
    User[] users = [
        {id: 1234, name: "Keith"},
        {id: 6789, name: "Anne"}
    ];

    Login[] logins = [
        {userId: 6789, time: "20:10:23"},
        {userId: 1234, time: "10:30:02"},
        {userId: 3987, time: "12:05:00"}
    ];

    // Inner equijoin.
    string[] joinResult = from var login in logins
                          // The `join` clause iterates any iterable value similarly to the
                          // `from` clause.
                          join var user in users
                          // The `on` condition is used to match the `login` with the
                          // `user` based on the `userId`.
                          // The iteration is skipped when the condition is not satisfied.
                          on login.userId equals user.id
                          select string `${user.name} : ${login.time}`;

    io:println(joinResult);

    // Outer equijoin.
    string[] outerEquijoin = from var login in logins
                             outer join var user in users
                             // If there is no matching pair for all members in the `users`,
                             // then, the `user` will be `()`,
                             // and the join-on-condition will be skipped.
                             on login.userId equals user is () ? () : user.id
                             select string `${user is () ? "New user" : user.name} : ${login.time}`;

    io:println(outerEquijoin);
}
```


Output:
$ bal run joining_iterable_objects.bal
["Anne : 20:10:23","Keith : 10:30:02"]
["Anne : 20:10:23","Keith : 10:30:02","New user : 12:05:00"]

## Related links
- [Query expressions](/learn/by-example/query-expressions)
- [Sort iterable objects using query](/learn/by-example/sort-iterable-objects)
- [Let clause in query expression](/learn/by-example/let-clause)
- [Limit clause in query expression](/learn/by-example/limit-clause)
- [Querying tables](/learn/by-example/querying-tables)
- [Create maps with query expression](/learn/by-example/create-maps-with-query)
- [Create tables with query expression](/learn/by-example/create-tables-with-query)
- [Create streams with query expression](/learn/by-example/create-streams-with-query)
- [On conflict clause in query expression](/learn/by-example/on-conflict-clause)
- [Nested query expressions](/learn/by-example/nested-query-expressions)


# Outer join clause

The `outer join` clause performs a left outer equijoin. This join returns each element of the first collection regardless of whether it has any matching elements in the second collection. For the values for which there is no matching value on the second collection, the resulting value will contain `nil`.


```ballerina
import ballerina/io;

type Department record {|
   int id;
   string name;
|};

type Person record {|
   int id;
   string fname;
   string lname;
|};

type DeptPerson record {|
   string fname;
   string? dept;
|};

public function main() {
    Person p1 = {id: 1, fname: "Alex", lname: "George"};
    Person p2 = {id: 2, fname: "John", lname: "Fonseka"};
    Person p3 = {id: 3, fname: "Ted", lname: "Perera"};

    Department d1 = {id: 1, name:"HR"};
    Department d2 = {id: 2, name:"Operations"};

    Person[] personList = [p1, p2, p3];
    Department[] deptList = [d1, d2];

    DeptPerson[] deptPersonList =
       from Person person in personList
       // The `outer join` clause performs a left outer equijoin.
       // For the records for which there is no matching record
       // on the `deptList`, the resulting record will contain `nil` fields.
       outer join var dept in deptList
       on person.id equals dept?.id
       select {
           fname : person.fname,
           dept : dept?.name
       };

    io:println(deptPersonList);
}
```


Output:
$ bal run outer_join_clause.bal
[{"fname":"Alex","dept":"HR"},{"fname":"John","dept":"Operations"},{"fname":"Ted","dept":null}]


# Query tables

Tables can be combined with query expressions, unlike maps. The basic type of the output of a query expression is determined by the contextually expected type, and the input type.


```ballerina
import ballerina/io;

type Employee record {|
    readonly int id;
    string firstName;
    string lastName;
    int salary;
|};

public function main() {
    table<Employee> key(id) employees = table [
            {id: 1, firstName: "John", lastName: "Smith", salary: 100},
            {id: 2, firstName: "Jane", lastName: "Smith", salary: 150},
            {id: 4, firstName: "Fred", lastName: "Bloggs", salary: 200},
            {id: 7, firstName: "Bobby", lastName: "Clark", salary: 300},
            {id: 9, firstName: "Cassie", lastName: "Smith", salary: 250}
        ];

    // Since the contextually-expected type for the query expression is `int[]`,
    // the evaluation of the query expression will result in an integer array.
    int[] salaries = from var emp in employees
                     select emp.salary;
    io:println(salaries);

    // The query expression creates a table based on the contextually-expected type.
    table<Employee> highPaidEmployees = from Employee emp in employees
                             where emp.salary > 180
                             order by emp.firstName
                             select emp;

    foreach Employee emp in highPaidEmployees {
        io:println(emp.firstName, " ", emp.lastName);
    }
}
```


Output:
$ bal run querying_tables.bal
[100,150,200,300,250]
Bobby Clark
Cassie Smith
Fred Bloggs

## Related links
- [Query expressions](/learn/by-example/query-expressions)
- [Sort iterable objects using query](/learn/by-example/sort-iterable-objects)
- [Let clause in query expression](/learn/by-example/let-clause)
- [Limit clause in query expression](/learn/by-example/limit-clause)
- [Joining iterable objects using query](/learn/by-example/joining-iterable-objects)
- [Create maps with query expression](/learn/by-example/create-maps-with-query)
- [Create tables with query expression](/learn/by-example/create-tables-with-query)
- [Create streams with query expression](/learn/by-example/create-streams-with-query)
- [On conflict clause in query expression](/learn/by-example/on-conflict-clause)
- [Nested query expressions](/learn/by-example/nested-query-expressions)


# Create tables with a query

A query expressions can be used to create tables from an iterable value. One way of doing this is specifying `table` keyword as the query construct type before the query expression. The key of the created table can  be specified explicitly. Second way is to provide a contextually expected type. The `select` clause must emit values belonging to `map<any|error>`.


```ballerina
import ballerina/io;

type Employee record {|
    readonly int id;
    string firstName;
    string lastName;
    int salary;
|};

public function main() {
    table<Employee> key(id) employees = table [
            {id: 1, firstName: "John", lastName: "Smith", salary: 100},
            {id: 2, firstName: "Fred", lastName: "Bloggs", salary: 2000}
        ];

    // The `key(id)` key specifier specifies the key sequence of the constructed table.
    // `select` clause must emit values belonging to `map<any|error>`.
    var highPaidEmployees = table key(id) from var e in employees
                            where e.salary >= 1000
                            select e;
    io:println(highPaidEmployees);

    // A table can also be constructed by providing the contextually expected type.
    // `table<Employee>` is the contextually expected type.
    // `select` clause must emit values belonging to `Employee`.
    table<Employee> highPaidEmployees2 = from var e in employees
                                         where e.salary >= 1000
                                         select e;
    io:println(highPaidEmployees2);
}
```


Output:
$ bal run create_tables_with_query.bal
[{"id":2,"firstName":"Fred","lastName":"Bloggs","salary":2000}]
[{"id":2,"firstName":"Fred","lastName":"Bloggs","salary":2000}]

## Related links
- [Query expressions](/learn/by-example/query-expressions)
- [Sort iterable objects using query](/learn/by-example/sort-iterable-objects)
- [Let clause in query expression](/learn/by-example/let-clause)
- [Limit clause in query expression](/learn/by-example/limit-clause)
- [Joining iterable objects using query](/learn/by-example/joining-iterable-objects)
- [Querying tables](/learn/by-example/querying-tables)
- [Create maps with query expression](/learn/by-example/create-maps-with-query)
- [Create streams with query expression](/learn/by-example/create-streams-with-query)
- [On conflict clause in query expression](/learn/by-example/on-conflict-clause)
- [Nested query expressions](/learn/by-example/nested-query-expressions)


# Create maps with query expressions

A query expressions can be used to create a map from an iterable value. A query expression should be preceded by the `map` keyword in this case.

The type of the value in the `select` clause must belong to the tuple type `[string, T]`, where the type of the constructed value is `map<T>`.


```ballerina
import ballerina/io;

type Student record {|
    readonly int id;
    string firstName;
    string lastName;
    int score;
|};

public function main() returns error? {
    table<Student> key(id) students = table [
            {id: 1, firstName: "John", lastName: "Smith", score: 100},
            {id: 2, firstName: "Jane", lastName: "Smith", score: 150},
            {id: 4, firstName: "Fred", lastName: "Bloggs", score: 200},
            {id: 7, firstName: "Bobby", lastName: "Clark", score: 300},
            {id: 9, firstName: "Cassie", lastName: "Smith", score: 250}
        ];

    // The type of the value in the `select` clause must belong to the
    // `[string, T]` tuple type, where the type of the constructed value is `map<T>`. 
    map<int> studentScores = map from var student in students
                        select [student.firstName, student.score];
    io:println(studentScores);
}
```


Output:
$ bal run create_maps_with_query.bal
{"John":100,"Jane":150,"Fred":200,"Bobby":300,"Cassie":250}

## Related links
- [Query expressions](/learn/by-example/query-expressions)
- [Sort iterable objects using query](/learn/by-example/sort-iterable-objects)
- [Let clause in query expression](/learn/by-example/let-clause)
- [Limit clause in query expression](/learn/by-example/limit-clause)
- [Joining iterable objects using query](/learn/by-example/joining-iterable-objects)
- [Querying tables](/learn/by-example/querying-tables)
- [Create tables with query expression](/learn/by-example/create-tables-with-query)
- [Create streams with query expression](/learn/by-example/create-streams-with-query)
- [On conflict clause in query expression](/learn/by-example/on-conflict-clause)
- [Nested query expressions](/learn/by-example/nested-query-expressions)


# Create stream with query

A query expression can be used to create streams. The query expression should be preceded by the `stream` keyword in this case. If the expected stream type is `stream<T>`, then, the `select` clause must return values belonging to `T`.

When constructing a stream from a query expression, clauses in the query expression are executed lazily that are called as a result of the next operations being performed on the constructed stream. The failure of the `check` within the query will cause the stream to produce an error termination value.


```ballerina
import ballerina/io;

string[] students = ["John", "Mike", "Mia"];
 
public function main() {
    int[] studentIds = [0, 1, 2];
    // The `getStudentAPI()` is not invoked at the time of the stream creation.
    var studentsStream = stream from var id in studentIds
                            select getStudentAPI(id);
 
    // The `getStudentAPI()` is invoked when calling the `next()` method of the constructed stream.
    var student = studentsStream.next();
    // The `next()` will return an error if an evaluation of a query clause results in an error.
    while (student !is error?) {
        io:println(student.value);
        student = studentsStream.next();
    }
}
 
function getStudentAPI(int studentId) returns string {
    io:println("request to get student name API");
    return students[studentId];
}
```


Output:
$ bal run create_streams_with_query.bal
request to get student name API
John
request to get student name API
Mike
request to get student name API
Mia

## Related links
- [Query expressions](/learn/by-example/query-expressions)
- [Sort iterable objects using query](/learn/by-example/sort-iterable-objects)
- [Let clause in query expression](/learn/by-example/let-clause)
- [Limit clause in query expression](/learn/by-example/limit-clause)
- [Joining iterable objects using query](/learn/by-example/joining-iterable-objects)
- [Querying tables](/learn/by-example/querying-tables)
- [Create maps with query expression](/learn/by-example/create-maps-with-query)
- [Create tables with query expression](/learn/by-example/create-tables-with-query)
- [On conflict clause in query expression](/learn/by-example/on-conflict-clause)
- [Nested query expressions](/learn/by-example/nested-query-expressions)


# `on conflict` clause

When constructing a map or a table with a key sequence using a query expression, there can be conflicting keys. The `on conflict` clause can be specified after the `select` clause to handle these cases.

The `on conflict` clause uses the syntax `on conflict <expression>`, where the expression must be of type `error?`. If a conflicting key is found, and the expression evaluates to an error, that error becomes the result of the query expression. If it evaluates to `null` or the `on conflict` clause is absent, the old value is replaced by the new value.


```ballerina
import ballerina/io;

type Student record {|
    readonly int id;
    string name;
    int score;
|};

public function main() {
    error onConflictError = error("Key Conflict", message = "record with same key exists.");

    table<Student> students = table [
            {id: 1, name: "John", score: 100},
            {id: 2, name: "Jane", score: 150},
            {id: 1, name: "John", score: 200}
        ];

    // The result of the following will be an error since the key `John` is duplicated.
    map<int>|error studentScores = map from var {name, score} in students
                                   select [name, score]
                                   on conflict onConflictError;

    io:println(studentScores);

    // The value `100` of the key `John` will be replaced by the second occurrence value `200`.
    map<int> lastRoundScore = map from var student in students
                              select [student.name, student.score]
                              on conflict ();

    io:println(lastRoundScore);

    // The result of the following will be an error since the key `1` is duplicated.
    table<Student> key(id)|error studentScoresTable = table key(id) from var student in students
                                                      select student
                                                      on conflict onConflictError;

    io:println(studentScoresTable);
}
```


Output:
$ bal run on_conflict_clause.bal
error("Key Conflict",message="record with same key exists.")
{"John":200,"Jane":150}
error("Key Conflict",message="record with same key exists.")

## Related links
- [Advanced conflict handling](/learn/by-example/advanced-conflict-handling)
- [Query expressions](/learn/by-example/query-expressions)
- [Sort iterable objects using query](/learn/by-example/sort-iterable-objects)
- [Let clause in query expression](/learn/by-example/let-clause)
- [Limit clause in query expression](/learn/by-example/limit-clause)
- [Joining iterable objects using query](/learn/by-example/joining-iterable-objects)
- [Querying tables](/learn/by-example/querying-tables)
- [Create maps with query expression](/learn/by-example/create-maps-with-query)
- [Create tables with query expression](/learn/by-example/create-tables-with-query)
- [Create streams with query expression](/learn/by-example/create-streams-with-query)
- [Nested query expressions](/learn/by-example/nested-query-expressions)


# Advanced conflict handling

We can implement a custom conflict-handling policy to determine whether to replace a value or throw an error in the event of conflicting keys when constructing a map or table.


```ballerina
import ballerina/io;

type Student record {|
    string name;
    int score;
|};

public function main() {
    Student[] students = [
        {name: "John", score: 100},
        {name: "Jane", score: 150},
        {name: "John", score: 200}
    ];

    // Create a map of the student `name` and the `score` where we replace the value of the duplicate key if the new `score` is even.
    // The old `score` `100` of `John` will be replaced by the new `score` 200` since `replaceIfSafe()`returns `nil` for even scores.
    map<int>|error studentScores = map from var {name, score} in students
                                   select [name, score]
                                   on conflict replaceIfSafe(score);
    io:println(studentScores);

    students = [
        {name: "John", score: 100},
        {name: "Jane", score: 150},
        {name: "John", score: 211}
    ];

    // The result of this will be an error since the key `John` is duplicated and the `replaceIfSafe()`returns an error for odd `score` `211`.
    map<int>|error studentScores2 = map from var {name, score} in students
                                    select [name, score]
                                    on conflict replaceIfSafe(score);
    io:println(studentScores2);
}

function replaceIfSafe(int score) returns error? {
    if score % 2 != 0 {
        return error("Key Conflict", message = "Duplicate key has an odd score");
    }
}

```


Output:
$ bal run advanced_conflict_handling.bal
{"John":200,"Jane":150}
error("Key Conflict",message="Duplicate key has an odd score")

## Related links
- [On conflict clause](/learn/by-example/on-conflict-clause)
- [Query expressions](/learn/by-example/query-expressions)
- [Sort iterable objects using query](/learn/by-example/sort-iterable-objects)
- [Let clause in query expression](/learn/by-example/let-clause)
- [Limit clause in query expression](/learn/by-example/limit-clause)
- [Joining iterable objects using query](/learn/by-example/joining-iterable-objects)
- [Querying tables](/learn/by-example/querying-tables)
- [Create maps with query expression](/learn/by-example/create-maps-with-query)
- [Create tables with query expression](/learn/by-example/create-tables-with-query)
- [Create streams with query expression](/learn/by-example/create-streams-with-query)
- [Nested query expressions](/learn/by-example/nested-query-expressions)


# Iterate over XML with query

An `XML` value can be iterated by using a query expression. A query expression will iterate over each sequence item.


```ballerina
import ballerina/io;

type Book record {|
    string id;
    string name;
|};

public function main() {
    xml categories = xml `<categories>
                       <category>
                           <id>1</id>
                           <name>cooking</name>
                       </category>
                       <category>
                           <id>2</id>
                           <name>children</name>
                       </category>
                       <category>
                           <id>3</id>
                           <name>fantasy</name>
                       </category>
                   </categories>`;

    // Iterates through the `categories` XML sequence, constructs the `Book` records,
    // and collects them into a table.
    table<Book> books = from var category in categories/<category>
                        select {
                            id: (category/<id>).toString(),
                            name: (category/<name>).toString()
                        };

    io:println(books);
}
```


Output:
$ bal run iterating_over_xml_with_query.bal
[{"id":"<id>1</id>","name":"<name>cooking</name>"},{"id":"<id>2</id>","name":"<name>children</name>"},{"id":"<id>3</id>","name":"<name>fantasy</name>"}]

## Related links
- [Query expressions](/learn/by-example/query-expressions)
- [Sort iterable objects using query](/learn/by-example/sort-iterable-objects)
- [Let clause in query expression](/learn/by-example/let-clause)
- [Limit clause in query expression](/learn/by-example/limit-clause)
- [Joining iterable objects using query](/learn/by-example/joining-iterable-objects)
- [Querying tables](/learn/by-example/querying-tables)
- [Create maps with query expression](/learn/by-example/create-maps-with-query)
- [Create tables with query expression](/learn/by-example/create-tables-with-query)
- [Create streams with query expression](/learn/by-example/create-streams-with-query)
- [On conflict clause in query expression](/learn/by-example/on-conflict-clause)
- [Nested query expressions](/learn/by-example/nested-query-expressions)


# Nested query expressions

Intermediate clauses of a query expression can contain another query expression and there is no limit to the amount of such nested query expressions. This is similar to nested `foreach` statements. Nested query expressions are useful to create complex query expressions. Execution will happen according to the respective clauses.


```ballerina
import ballerina/io;

type Person record {|
    string name;
    int age;
|};

public function main() {
    Person[] teamA = [{name: "Alex", age: 23}, {name: "John", age: 24}];
    Person[] teamB = [{name: "Ranjan", age: 30}, {name: "Bob", age: 28}];

    var battles = from var personA in teamA
                  from var personB in teamB
                  select string `${personA.name} vs ${personB.name}`;
    io:println(battles);
}
```


Output:
$ bal run nested_query_expressions.bal
["Alex vs Ranjan","Alex vs Bob","John vs Ranjan","John vs Bob"]

## Related links
- [Query expressions](/learn/by-example/query-expressions)
- [Sort iterable objects using query](/learn/by-example/sort-iterable-objects)
- [Let clause in query expression](/learn/by-example/let-clause)
- [Limit clause in query expression](/learn/by-example/limit-clause)
- [Joining iterable objects using query](/learn/by-example/joining-iterable-objects)
- [Querying tables](/learn/by-example/querying-tables)
- [Create maps with query expression](/learn/by-example/create-maps-with-query)
- [Create tables with query expression](/learn/by-example/create-tables-with-query)
- [Create streams with query expression](/learn/by-example/create-streams-with-query)
- [On conflict clause in query expression](/learn/by-example/on-conflict-clause)


# Destructure records using queries

Destructuring records is particularly useful with the query expressions. But works anywhere you can have `var`. `var` is followed by a binding pattern. You can also specify the type explicitly before the binding pattern without using `var`.

`{x}` is short for `{x: x}` in both binding patterns and record constructors.


```ballerina
import ballerina/io;

type Person record {|
    string first;
    string last;
    anydata...;
|};

public function main() {
    Person[] persons = [
        {first: "Melina", last: "Kodel", "yearOfBirth": 1994},
        {first: "Tom", last: "Riddle", "yearOfBirth": 1926}
    ];

    // A `Person` record is destructured here as a projection with the `first` and `last` fields.
    // `{first, last}` is the mapping binding pattern. It is the same as `{first:first, last:last}`.
    var names = from var {first, last} in persons
                select {first, last};
    io:println(names);

    // Specify the type explicitly before the binding pattern instead of `var`.
    names = from Person {first, last} in persons
                 select {first, last};
    io:println(names);

    // This maps all the remaining fields of the `Person` record other than the field `first`
    // using the rest binding pattern.
    var lastNameAndDOB = from var {first: _, ...restDetail} in persons
                         select restDetail;
    io:println(lastNameAndDOB);
}
```


Output:
$ bal run destructuring_records_with_query.bal
[{"first":"Melina","last":"Kodel"},{"first":"Tom","last":"Riddle"}]
[{"first":"Melina","last":"Kodel"},{"first":"Tom","last":"Riddle"}]
[{"last":"Kodel","yearOfBirth":1994},{"last":"Riddle","yearOfBirth":1926}]

## Related links
- [Query expressions](/learn/by-example/query-expressions)
- [Sort iterable objects using query](/learn/by-example/sort-iterable-objects)
- [Let clause in query expression](/learn/by-example/let-clause)
- [Limit clause in query expression](/learn/by-example/limit-clause)
- [Joining iterable objects using query](/learn/by-example/joining-iterable-objects)
- [Querying tables](/learn/by-example/querying-tables)
- [Create maps with query expression](/learn/by-example/create-maps-with-query)
- [Create tables with query expression](/learn/by-example/create-tables-with-query)
- [Create streams with query expression](/learn/by-example/create-streams-with-query)
- [On conflict clause in query expression](/learn/by-example/on-conflict-clause)
- [Nested query expressions](/learn/by-example/nested-query-expressions)


# Query streams

A query expression can be used to call the `next()` method of a stream iteratively. A binding pattern in a query expression will bind the value of the result from the `next()` operation on the stream. If the stream terminates with an error, result of the query expression will be the error.


```ballerina
import ballerina/io;

class EvenNumberGenerator {
    int i = 0;
    public isolated function next() returns record {|int value;|}|error? {
        self.i += 2;
        if self.i > 10 {
            return ();
        }

        return {value: self.i};
    }
}

public function main() returns error? {
    EvenNumberGenerator evenGen = new ();

    // Creates a `stream` passing an `EvenNumberGenerator` object to the `stream` constructor.
    stream<int, error?> evenNumberStream = new (evenGen);

    // Iterates the `evenNumberStream` until it returns `()`.
    // If the stream terminates with an error, the result of the query expression will be the error.
    int[] evenNumbers = check from var number in evenNumberStream
                        select number;

    io:println(evenNumbers);
}
```


Output:
$ bal run querying_with_streams.bal
[2,4,6,8,10]

## Related links
- [Query expressions](/learn/by-example/query-expressions)
- [Sort iterable objects using query](/learn/by-example/sort-iterable-objects)
- [Let clause in query expression](/learn/by-example/let-clause)
- [Limit clause in query expression](/learn/by-example/limit-clause)
- [Joining iterable objects using query](/learn/by-example/joining-iterable-objects)
- [Querying tables](/learn/by-example/querying-tables)
- [Create maps with query expression](/learn/by-example/create-maps-with-query)
- [Create tables with query expression](/learn/by-example/create-tables-with-query)
- [Create streams with query expression](/learn/by-example/create-streams-with-query)
- [On conflict clause in query expression](/learn/by-example/on-conflict-clause)
- [Nested query expressions](/learn/by-example/nested-query-expressions)


# Aggregation

The `group by` clause in the query expression can group the elements in a collection. Grouping happens based on the grouping keys provided in `group by` clause. For each group, grouping keys are unique. All other variables other than grouping keys are called non-grouping keys. For each group, non-grouping keys become sequence variables. Those variables can be used as a list or an argument to a rest parameter of a langlib function.

The `collect` clause collects the collection into one group. All the variables become aggregated variables and those variables can be used as a list or an argument to a rest parameter of a langlib function same as in `group by`.


```ballerina
import ballerina/io;

public function main() returns error? {
    var orders = [
        {orderId: 1, itemName: "A", price: 23.4, quantity: 2},
        {orderId: 1, itemName: "A", price: 20.4, quantity: 1},
        {orderId: 2, itemName: "B", price: 21.5, quantity: 3},
        {orderId: 1, itemName: "B", price: 21.5, quantity: 3}
    ];

    var items = from var {orderId, itemName} in orders
        // The `group by` clause create groups for each `orderId`.
        // The `itemName` is a non-grouping key and it becomes a sequence variable.
        group by orderId
        select [itemName];
    
    // List of items per `orderId`
    io:println(items);

    var quantities = from var {itemName, quantity} in orders
        // The `group by` clause create groups for each `itemName`.
        // The `quantity` is a non-grouping key and it becomes a sequence variable.
        group by itemName
        select {itemName, quantity: sum(quantity)};

    // List of quantity per item
    io:println(quantities);

    var income = from var {price, quantity} in orders
        let var totPrice = price*quantity
        // The `collect` clause creates a single group and all variables become
        // non-grouping keys
        collect sum(totPrice);
    
    // Total Income from orders
    io:println(income);
}
```


Output:
$ bal run aggregation.bal
[["A","A","B"],["B"]]
[{"itemName":"A","quantity":3},{"itemName":"B","quantity":6}]
196.2

## Related links
- [Query expressions](/learn/by-example/query-expressions)
- [Let clause in query expression](/learn/by-example/let-clause)
- [Limit clause in query expression](/learn/by-example/limit-clause)
- [Joining iterable objects using query](/learn/by-example/joining-iterable-objects)
- [Querying tables](/learn/by-example/querying-tables)
- [Create maps with query expression](/learn/by-example/create-maps-with-query)
- [Create tables with query expression](/learn/by-example/create-tables-with-query)
- [Create streams with query expression](/learn/by-example/create-streams-with-query)
- [On conflict clause in query expression](/learn/by-example/on-conflict-clause)
- [Nested query expressions](/learn/by-example/nested-query-expressions)

