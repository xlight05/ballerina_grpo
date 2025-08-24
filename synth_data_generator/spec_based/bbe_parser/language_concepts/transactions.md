# Transaction statement

Ballerina provides support for interacting with a transaction manager. Compile-time guarantees that transactions are bracketed with begin and `commit` or `rollback`.

The region in the middle is typed as being a transactional context. Ballerina does not have a transactional memory and includes a transaction manager. The current transaction is a part of the execution context of a strand.


```ballerina
import ballerina/io;

public function main() returns error? {
    // The transaction statement begins a new transaction and executes a block.
    transaction {
        doStage1();
        doStage2();

        // Commit of a transaction must be done explicitly using commit.
        // A commit must be lexically within a transaction statement and may return an error;
        check commit;

    }
    return;
}

function doStage1() {
    io:println("Stage1 completed");
}

function doStage2() {
    io:println("Stage2 completed");
}
```


Output:
$ bal run transaction_statement.bal
Stage1 completed
Stage2 completed


# Check semantics

`check` semantics is not to simply return on an `error` value. When `check` gets an `error` value, it fails. The enclosing block decides how to handle the failure. Most blocks pass the failure up to the enclosing block.

Function definition handles the failure by returning the error. `on fail` can catch the error. `fail` statement is like `check`, but it always fails. Differs from exceptions in that control flow is explicit.


```ballerina
import ballerina/io;

public function main() returns error? {
    do {
        // If  `check` gets an error from either `foo()` or `bar()` invocations, the error will be caught at the `on fail`
        check foo();
        check bar();

        if !isOK() {
            // Fails explicitly with an error.
            fail error("not OK");

        }
    }
    // Failure with the respective error is caught by the `on fail` block.
    on fail var e {
        io:println(e.toString());
        return e;
    }

    return;
}

function foo() returns error? {
    io:println("OK");
    return;
}

function bar() returns error? {
    io:println("OK");
    return;
}

function isOK() returns boolean {
    // Returns `false`.
    return false;

}
```


Output:
$ bal run check_semantics.bal
OK
OK
error("not OK")
error: not OK


# Rollback

If there is a fail or panic in the execution of the block, then the transaction is rolled back. Transaction statement can also contain a rollback statement. Every possible exit from a transaction block must be either `commit`, `rollback`, fail exit (e.g., from `check`), or panic exit.

Rollback does not automatically restore Ballerina variables to values before the transaction.


```ballerina
import ballerina/io;

// Defines the `Update` record type.
type Update record {
    int updateIndex;
    int stockMnt;
};

public function main() returns error? {
    // Creates an array of `Update` records.
    Update[] updates = [
        {updateIndex: 0, stockMnt: 2000},
        {updateIndex: 1, stockMnt: -1000},
        {updateIndex: 2, stockMnt: 1500},
        {updateIndex: 3, stockMnt: -1000},
        {updateIndex: 4, stockMnt: -2000}
    ];
    // This transfer will be rolled back.
    io:println(transfer(updates));

    // Creates an array of employee salaries.
    int[] salaryList = [100, 200, 300, 100];

    // This salary increment will be rolled back.
    check incrementSalary(salaryList);

    int[] salaryList2 = [100, 200, 100, 100];

    // This salary increment will be successful.
    check incrementSalary(salaryList2);
}

function transfer(Update[] updates) returns error? {

    transaction {
        // Inside the transaction, call `doUpdate` on each `update` record.
        foreach var u in updates {
            // If an error is returned, the `transfer` function returns with
            // that error and the transaction is rolled back.
            check doUpdate(u);
        }
        // `commit` will not be called because of an implicit rollback.
        check commit;
    }
    return;
}

function doUpdate(Update u) returns error? {
    // If the stock amount is less than `-1500`, an error is returned.
    if (u.stockMnt < -1500) {
        return error("Not enough stocks: ", stockIndex = u.updateIndex);
    }

    return;
}

function incrementSalary(int[] salaryList) returns error? {
    transaction {
        foreach int index in 0 ..< salaryList.length() {
            salaryList[index] += 100;
        }

        // If the new total salary exceeds `1000`, then, the rollback statement performs 
        // rollback on the transaction.
        int salarySum = int:sum(...salaryList);
        if (salarySum > 1000) {
            io:println("Budget exceeded");
            rollback;
        } else {
            io:println("Salary increment successful");
            check commit;
        }
    }
}
```


Output:
$ bal run rollback.bal
error("Not enough stocks: ",stockIndex=4)
Budget exceeded
Salary increment successful


# Retry transaction statement

Transactional errors are often transient: retrying will fix them. This works by creating a  RetryManager object `r`, before executing the transaction. If the block fails with error `e`, it calls `r.shouldRetry(e)`. If that returns `true`, then it executes the block again.

`retry` has an optional type parameter giving class of `RetryManager` to create, and optional arguments to new `DefaultRetryManager` tries `n` times. `retry` can be used without `transaction`.


```ballerina
import ballerina/io;

public function main() returns error? {
    // Short for `retry<DefaultRetryManager>(3)`.
    // If any of the `doStage1` and `doStage2` returns `error:Retriable`, the program will retry execution
    // until execution succeeds without an `error:Retriable` error.
    // By default, it will retry 3 times with the `DefaultRetryManager`.
    retry transaction {
        check doStage1();
        check doStage2();
        check commit;
    }

    return;
}

function doStage1() returns error? {
    io:println("Stage1 completed");
    return;
}

function doStage2() returns error? {
    // Returns an `error:Retriable` error for retrying.
    // To support custom errors, a custom implementation of the `RetryManager` is required.
    return error 'error:Retriable("Stage2 failed");
}
```


Output:
$ bal run retry_transaction_statement.bal
Stage1 completed
Stage1 completed
Stage1 completed
Stage1 completed
error: Stage2 failed


# Transactional qualifier

At compile-time, regions of code are typed as being a transactional context. Ballerina guarantees that, whenever that region is executed, there will be a current transaction.

A function with a `transactional` qualifier can only be called from a transactional context; function  body will be a transactional context. `transactional` is also a boolean expression that tests at runtime whether there is a current transaction: used in a condition results in a transactional context.


```ballerina
import ballerina/io;

type Update record {
    int updateIndex;
    int stockMnt;
};

public function main() returns error? {
    Update updates = {updateIndex: 0, stockMnt: 100};
    transaction {
        check doUpdate(updates);
        check commit;
    }
    return;
}

// Called within the transaction statement.
transactional function doUpdate(Update u) returns error? {
    // Calls `foo()` non-transactional function.
    foo(u);
    // Calls `bar()` transactional function.
    bar(u);
    return;
}

function foo(Update u) {
    if transactional {
        // This is in the transactional context.
        bar(u);
    }
}

transactional function bar(Update u) {
    io:println("Calling from a transactional context");
}
```


Output:
$ bal run transactional_qualifier.bal
Calling from a transactional context
Calling from a transactional context


# Transactional named workers

A named worker within a transactional function can be declared as `transactional`. This will start a new transaction branch for the named worker, as with a distributed transaction.


```ballerina
import ballerina/io;

type Update record {
    int updateIndex;
    int stockMnt;
};

public function main() returns error? {
    Update newUpdate = {
        updateIndex: 132,
        stockMnt: 3500
    };
    transaction {
        check exec(newUpdate);
        check commit;
    }
}

// A `transactional` function can only be called from a `transactional` context
transactional function exec(Update u) returns error? {
    // A `transactional` named worker starts a transaction branch in the current transaction.
    transactional worker A {
        bar();
    }
}

transactional function bar() {
    io:println("bar() invoked");
}
```


Output:
$ bal run transactional_named_workers.bal
bar() invoked


# Commit/rollback handlers

Often code needs to get executed depending on whether a transaction is committed. Testing the result of the `commit` within the transaction statement works. However, it is inconvenient from a modularity perspective, particularly, when you want to undo changes on `rollback`.

This seems much worse in a distributed transaction when the transaction statement is in another program. Ballerina provides `commit`/`rollback` handlers, which are functions that get executed when the decision whether to commit is known.


```ballerina
import ballerina/io;

public function main() returns error? {
    transaction {
        check update();
        check commit;
    }
    return;
}

transactional function update() returns error? {
    check updateDatabase();
    // Registers a commit handler to be invoked when `commit` is executed.
    transaction:onCommit(sendEmail);
    transaction:onRollback(logError);
}

function updateDatabase() returns error? {
    io:println("Database updated");
    return;
}

isolated function sendEmail('transaction:Info info) {
    io:println("Email sent.");
}

isolated function logError(transaction:Info info, error? cause, boolean willRetry) {
    io:println("Logged database update failure");
}
```


Output:
$ bal run commit_rollback_handlers.bal
Database updated
Email sent.

