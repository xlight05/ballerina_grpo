# Query actions

A query action allows you to use the functionalities of a query expression to iteratively execute a code block like a `foreach` statement. A Query action starts with a `from` clause and ends with a `do` clause. It can contain all the intermediate clauses in a query expression.

The clauses in a query action are executed in the same way as the clauses in a query expression. If a clause completes early with an error `e`, the result of the query action is `e`. Otherwise, the result is `null`.


```ballerina
import ballerina/io;
 
public function main() returns error? {
    int[] nums = [1, 2, 3, 4];
    int[] numsTimes10 = [];
 
    // The `from` clause works similar to a `foreach` statement.
    check from var i in nums
        // The `do` statement block is evaluated in each iteration.
        do {
            numsTimes10.push(i * 10);
        };
 
    io:println(numsTimes10);
 
    // Print only the even numbers in the `nums` array.
    // Intermediate clauses such as `let` clause, `join` clause, `order by` clause,
    // `where clause`, and `limit` clause can also be used.
    check from var i in nums
        where i % 2 == 0
        do {
            io:println(i);
        };
}
```


Output:
$ bal run query_actions.bal
[10,20,30,40]
2
4

## Related links
- [Query expressions](/learn/by-example/query-expressions)

