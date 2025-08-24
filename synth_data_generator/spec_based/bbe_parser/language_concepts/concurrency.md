# Asynchronous function calls

`start` calls a function asynchronously and the function runs on a separate logical thread (`strand`). It is cooperatively multitasked by default.

The result will be of type `future<T>` and `future` is a separate basic type. Waiting for the same `future` more than once gives an `error`. Use `f.cancel()` to terminate a `future`.


```ballerina
import ballerina/io;

public function main() {
    // `start` calls a function asynchronously.
    future<int> fut = start foo();

    // `wait` for `future<T>` gives `T|error`.
    int|error x = wait fut;

    io:println(x);
}

function foo() returns int {
    return 10;
}
```


Output:
$ bal run asynchronous_function_calls.bal
10


# Named workers

Normally, all of a function's code belongs to the function's default worker,  which has a single logical thread of control. A function can also declare named workers, which run concurrently with the function's default worker and other named workers.

Code before any named workers is executed before named workers start. Variables declared before all named workers and function parameters are accessible in named workers.


```ballerina
import ballerina/io;

public function main() {
    // Code before any named workers are executed before named workers start.
    io:println("Initializing");
    final string greeting = "Hello";

    // A function can declare named workers, which run concurrently with the function's default worker
    // and other named workers.
    worker A {
        // Variables declared before all named workers and function parameters are accessible by named workers.
        io:println(greeting + " from worker A");

    }

    worker B {
        io:println(greeting + " from worker B");
    }

    io:println(greeting + " from function worker");
}
```


Output:
$ bal run named_workers.bal
Initializing
Hello from function worker
Hello from worker B
Hello from worker A


# Sequence diagrams

A function can be viewed as a sequence diagram as shown below.

![Sequence diagrams](/learn/by-example/images/sequence-diagram.png "Sequence Diagram")

The diagram has a lifeline (vertical line) for each worker (both named worker and function's default worker). The diagram also has a lifeline for each client object parameter or variable in the initialization section, representing the remote system to which the client object is sending messages. Each remote method call on a client object is represented as a horizontal line between the lifeline of the worker making the call and the remote system.


```ballerina
import ballerina/http;
import ballerina/io;

// A function can be viewed as a sequence diagram.
// The diagram has a lifeline (vertical line) for each worker (both named worker and function's default worker).
public function main() returns error? {
    // The diagram also has a lifeline for each client object parameter or variable in 
    // the initialization section, representing the remote system to which the client object is sending messages.
    http:Client cl = check new ("https://run.mocky.io");

    // Each remote method call on a client object is represented as a horizontal line
    // between the lifeline of the worker making the call and the remote system.
    string payload = check cl->get("/v3/55cf043f-f5d4-4005-af3c-cce4a955afc7/");

    io:println(payload);
    return;
}
```


Output:
$ bal run sequence_diagrams.bal
Hello World


# Waiting for workers

Named workers can continue to execute after the function's default worker terminates and the function returns. 

A worker (function or named) can use `wait` to wait for a named worker.


```ballerina
import ballerina/io;

public function main() {
    io:println("Initializing");

    worker A {
        io:println("In worker A");
    }

    io:println("In function worker");

    // A worker (function or named) can use `wait` to wait for a named worker.
    wait A;

    io:println("After wait A");
}
```


Output:
$ bal run waiting_for_workers.bal
Initializing
In function worker
In worker A
After wait A


# Strands

By default, named workers are multitasked cooperatively, not preemptively. Each named worker has a "strand" (logical thread of control) and execution switches between strands only at specific "yield" points such as doing a wait or when a library function invokes a system call that would block.


```ballerina
import ballerina/io;

function userSpeakerService(string userName) {
    string messagePrefix = userName + " speaking : ";
    foreach int i in 0...9 {
       io:println(messagePrefix, i);
    }
}

public function main() {

    io:println("In function worker");

    // By default, named workers are multitasked cooperatively, not preemptively.
    // Each named worker has a strand (a logical thread of control) and
    // the execution switches between strands only at specific `yield` points.
    worker A {
        io:println("In worker A");
        userSpeakerService("Worker A");
        io:println("Worker A end");
    }

    worker B {
        io:println("In worker B");
        future<()> _ = start userSpeakerService("Worker B");
        io:println("Worker B end");
    }

    // Explicitly wait for named workers to complete.
    // This guarantees that the Ballerina program will not terminate till 
    // the workers have completed their execution.
    wait A;
    wait B;
}
```


Output:
$ bal run strands.bal
In function worker
In worker B
Worker B end
In worker A
Worker A speaking : 0
Worker A speaking : 1
Worker B speaking : 0
Worker A speaking : 2
Worker A speaking : 3
Worker A speaking : 4
Worker B speaking : 1
Worker A speaking : 5
Worker B speaking : 2
Worker B speaking : 3
Worker A speaking : 6
Worker B speaking : 4
Worker A speaking : 7
Worker B speaking : 5
Worker A speaking : 8
Worker B speaking : 6
Worker A speaking : 9
Worker B speaking : 7
Worker A end
Worker B speaking : 8
Worker B speaking : 9


# Named worker return values

Named workers have a return type, which defaults to nil. A `return` statement in a named worker terminates the worker, not the function. 

Similarly, when `check` is used and the expression evaluates to an `error`, the `error` value is returned terminating the worker. Waiting on a named worker will give its return value.


```ballerina
import ballerina/io;

function demo(string s) returns int|error {
    // Named workers have a return type, which defaults to nil if not specified.
    worker A returns int|error {
        // A return statement in a named worker terminates the worker, not the function.
        // Similarly, when `check` is used and the expression evaluates to an `error`,
        // the `error` value is returned terminating only the worker.
        int x = check int:fromString(s);
        return x + 1;
    }

    io:println("In function worker");

    // Waiting on a named worker will give its return value.
    int y = check wait A;

    return y + 1;
}

public function main() returns error? {
    int res = check demo("50");
    io:println(res);

    res = check demo("50m");
    io:println(res);
}
```


Output:
$ bal run named_worker_return_values.bal
In function worker
52
In function worker
error: {ballerina/lang.int}NumberParsingError {"message":"'string' value '50m' cannot be converted to 'int'"}


# Alternate wait

The `wait` action can be used to wait for one of several workers.


```ballerina
import ballerina/http;
import ballerina/io;

// Fetch from A or B.
function altFetch(string urlA, string urlB) returns string|error {

    worker A returns string|error {
        return fetch(urlA);
    }

    worker B returns string|error {
        return fetch(urlB);
    }

    // The `wait` action can be used to wait for one of several workers.
    // This function will return as soon as the return value of either
    // `A` or `B` is available.
    return wait A | B;

}

public function main() returns error? {
    string res = 
        check altFetch("https://postman-echo.com/get?lang=ballerina",
                       "https://postman-echo.com/get?greeting=hello");
    io:println(res);
}

function fetch(string url) returns string|error {
    http:Client cl = check new (url);
    map<json> payload = check cl->get("");
    return payload["args"].toString();
}
```


Output:
$ bal run alternate_wait.bal
{"lang":"ballerina"}


# Multiple wait

The `wait` action can be used to wait for multiple named workers. Works with futures also.


```ballerina
import ballerina/http;
import ballerina/io;

type Result record {
    string|error a;
    string|error b;
};

function multiFetch(string urlA, string urlB) returns Result {
    worker WA returns string|error {
        return fetch(urlA);
    }
    worker WB returns string|error {
        return fetch(urlB);
    }

    // The `wait` action can be used to wait for multiple named workers.
    return wait {a: WA, b: WB};
}

public function main() returns error? {
    Result res = multiFetch("https://postman-echo.com/get?lang=ballerina",
                            "https://postman-echo.com/get?greeting=hello");
    io:println(res);
    return;
}

function fetch(string url) returns string|error {
    http:Client cl = check new (url);
    map<json> payload = check cl->get("");
    return payload["args"].toString();
}
```


Output:
$ bal run multiple_wait.bal
{"a":"{"lang":"ballerina"}","b":"{"greeting":"hello"}"}


# Named workers and futures

Futures and workers are the same thing. A reference to a named worker can be implicitly converted into a `future`. `start` is sugar for calling a function with a named worker and returning the named worker as a `future`.

Cancellation of futures only happens at yield points.


```ballerina
import ballerina/io;

function demo() returns future<int> {
    worker A returns int {
        return 42;
    }

    // A reference to a named worker can be implicitly converted into a `future`.
    return A;
}

type FuncInt function () returns int;

function startInt(FuncInt f) returns future<int> {
    // `start` is sugar for calling a function with a named worker and returning the named worker as a `future`.
    return start f();
}

public function main() returns error? {
    future<int> a = demo();
    int b = check wait a;
    io:println(b);

    future<int> c = startInt(() => 100);
    int d = check wait c;
    io:println(d);
}
```


Output:
$ bal run named_workers_and_futures.bal
42
100


# Inter-worker message passing

Use `-> W` or `<- W` to send a message to or receive a message from worker `W` (use `function` to refer to the function's default worker). The messages are copied using `clone()`. It implies immutable values are passed without a copy.

Message sends and receives are paired up at compile-time. Each pair turns into a horizontal line in the sequence diagram. Easy to use and safe, but limited expressiveness.


```ballerina
import ballerina/io;

public function main() {

    worker A {
        // Use `-> W` to send a message to worker `W`.
        1 -> B;
        2 -> C;
    }

    worker B {
        // Use `<- W` to receive a message from worker `W`.
        int x1 = <- A;

        // Use `function` to refer to the function's default worker.
        x1 -> function;
    }

    worker C {
        int x2 = <- A;
        x2 -> function;
    }

    int y1 = <- B;
    int y2 = <- C;

    io:println(y1 + y2);
}
```


Output:
$ bal run inter_worker_message_passing.bal
3


# Alternate receive

The alternate receive action can be used to receive one of multiple values corresponding to multiple send actions. It operates by waiting until it receives a non-error message, a panic termination status on a closed channel, or the closure of all channels. The alternative receive action sets the first non-error value it receives as the result. If all the channels return errors, it sets the last received error as the result.


```ballerina
import ballerina/http;
import ballerina/io;
import ballerina/lang.runtime;

type Response record {
    record {
        string 'worker;
    } args;
};

// Concurrently fetch content from two URLs using workers and
// return the first non-error value received.
function getFirstFetched(string url1, string url2) returns string? {
    // Workers `w1` and `w2` fetch content from `url1` and `url2` respectively.
    worker w1 {
        string|error result = fetch(url1);
        result -> w3;
    }

    worker w2 {
        runtime:sleep(3);
        string|error result = fetch(url2);
        result -> w3;
    }

    // Worker `w3` waits until one of the workers sends a non-error value. 
    worker w3 returns string? {
        // The value of the variable `result` is set as soon as
        // a non-error message is received from either worker `w1` or `w2`.
        string|error result = <- w1 | w2;
        return result is error ? () : result;
    }

    // The value returned from worker `w3` is set to the variable `w3Result`.
    string? w3Result = wait w3;
    return w3Result;
}

function fetch(string url) returns string|error {
    http:Client cl = check new (url);
    Response response = check cl->get("");
    return response.args.'worker;
}

public function main() {
    // Both arguments passed to the `getFirstFetched` function are valid URLs.
    // Thus, the alternate receive action in worker `w3` sets the
    // first value it receives from a worker as the result.
    string? firstFetched = getFirstFetched("https://postman-echo.com/get?worker=w1",
            "https://postman-echo.com/get?worker=w2");
    io:println(firstFetched);

    // The first argument passed to the `getFirstFetched` function is an invalid URL.
    // Therefore, the worker `w1` in the `getFirstFetched` function returns an error.
    // Thus, the alternate receive action in worker `w3` waits further
    // and sets the value that is received from `w2` as the result.
    firstFetched = getFirstFetched("https://postman-echo.com/ge?worker=w4",
            "https://postman-echo.com/get?worker=w5");
    io:println(firstFetched);
}
```


Output:
$ bal run alternate_receive.bal
w1
w5


# Multiple receive

The multiple receive action can be used to receive values corresponding to multiple send actions. It operates by waiting for the receipt of values from all the send actions, subsequently constructing a mapping value containing those values.


```ballerina
import ballerina/http;
import ballerina/io;
import ballerina/lang.runtime;

type Response record {
    record {
        string 'worker;
    } args;
};

type Result record {
    string|error a;
    string|error b;
};

function fetch(string workerParam) returns string|error {
    http:Client cl = check new ("https://postman-echo.com");
    Response response = check cl->/get('worker = workerParam);
    return response.args.'worker;
}

public function main() {
    // Workers `w1` and `w2` call the `fetch` function to retrieve content. The workers 
    // send the result of calling the `fetch` function to the default worker.
    worker w1 {
        fetch("w1") -> function;
    }

    worker w2 {
        runtime:sleep(2);
        fetch("w2") -> function;
    }

    // The multiple receive action is used to receive values from both workers.
    Result result = <- {a: w1, b: w2};
    io:println(result);
}
```


Output:
$ bal run multiple_receive.bal
{"a":"w1","b":"w2"}


# Conditional send

The send action in workers can be used in a conditional context, allowing for more flexible and dynamic inter-worker communication based on specific conditions. The receiver side in a conditional send might not always receive a message. Thus, to handle such scenarios, the static type of the receive action includes the `error:NoMessage` type.


```ballerina
import ballerina/io;

public function main() {
    boolean isDataReady = true;

    worker w1 {
        // A send action can be used in a conditional context.
        if isDataReady {
            10 -> function;
        }
    }
    worker w2 {
        if isDataReady {
            1 -> function;
        } else {
            0 -> function;
        }
    }

    // The send action corresponding to this receive action is conditionally executed.
    // Thus, there is a possibility that the send action may not get executed.
    // Therefore, the static type of the receive includes the `error:NoMessage` type
    // indicating the absence of a message in such cases.
    int|error:NoMessage w1Message = <- w1;
    io:println(w1Message);

    // Two different conditional send actions exist within the worker `w3`.
    // Therefore, an alternate receive action can be used to receive them.
    int|error:NoMessage w2Message = <- w2 | w2;
    io:println(w2Message);
}
```


Output:
$ bal run conditional_send.bal
10
1


# Inter-worker failure propagation

Workers may need to call functions that can return an `error`. Pairing up of sends and receives guarantees that each send will be received, and vice-versa, provided neither sending nor receiving worker  has failed. Send to or receive from failed worker will propagate the failure.


```ballerina
import ballerina/io;

int counter = 0;

function demo() returns int|error {
    worker A returns error? {
        // Workers may need to call functions that can return an `error`. 
        // Pairing up of sends and receives guarantees that each send will be received and vice-versa
        // provided that the worker has failed on both sending and receiving.
        error? res = foo();
        if res is error {
            return res;
        }
        42 -> function;
    }

    // Send to or receive from failed worker will propagate the failure.
    int x = check <- A;

    return x;
}

function foo() returns error? {
    if counter == 1 {
        return error("maximum count exceeded");
    }

    counter += 1;
}

public function main() returns error? {
    int a = check demo();
    io:println(a);

    int b = check demo();
    io:println(b);
}
```


Output:
$ bal run inter_worker_failure_propagation.bal
42
error: maximum count exceeded


# Named worker with on fail clause

The `on fail` clause can be used with a named worker, to handle any errors that occur within the worker's body.


```ballerina
import ballerina/io;

public function main() {
    int[] values = [2, 3, 4, 5];
    int value = 0;

    worker w1 {
        int index = check getIndex(values, value);
        index -> function;
    } on fail {
        // Handle the error thrown in the worker body.
        -1 -> function;
    }

    int|error:NoMessage result = <- w1 | w1;
    io:println(result);
}

function getIndex(int[] values, int value) returns int|error =>
    let int? index = values.indexOf(value) in index ?: error("value not found");
```


Output:
$ bal run named_worker_with_on_fail_clause.bal
-1


# Synchronize message passing

Use `->> W` to send a message synchronously to the `W` worker. These messages should be of the `anydata` type. Unlike asynchronous send, synchronous send will wait until the message is delivered. If the transmission fails with an `error` or a `panic`, then, the error will be propagated to the waiting strand. Otherwise, it will return `nil`.


```ballerina
import ballerina/io;

public function main() {
    worker A {
        int msg = 10;

        // Send a message synchronously to the `B` worker.
        // The 'A' worker will wait until 'B' receives the message.
        error? res = msg ->> B;
        io:println(res ?: "Transmission to B is successful");

        // This transmission will not happen because the previous tranmission returns an error`.
        res = "Hello" ->> B;
        io:println(res ?: "Transmission to B is successful");
    }

    worker B returns error? {
        int value;

        value = <- A;
        io:println(string `Received ${value} from the A worker.`);

        if value == 10 {
            return error("Error in the B worker.");
        }

        string text = <- A;
        io:println(string `Received ${text} from the A worker.`);
    }
}
```


Output:
$ bal run sync_send.bal
Received 10 from the A worker.
Transmission to B is successful
error("Error in the B worker.")


# Asynchronize message passing

Use `-> W` to send a message asynchronously to a `W` worker.  These messages should be of the `anydata` type. The sending worker will send all messages even though the receiving worker panics or returns an error.


```ballerina
import ballerina/io;

public function main() {
    worker A {
        int num = 10;

        // Sends the `10` integer value to the `B` worker asynchronously.
        num -> B;
        
        // Receives the `Hello` string from the `B` worker.
        string msg = <- B;
        io:println(string `Received string "${msg}" from worker B`);
    }

    worker B {
        int num;

        // Receives the `10` integer value from the `A` worker.
        num = <- A;
        io:println(string `Received integer "${num}" from worker A`);

        // Sends the `Hello` string to the `A` worker asynchronously.
        string msg = "Hello";
        msg -> A;
    }
}
```


Output:
$ bal run async_send.bal
Received integer "10" from worker A
Received string "Hello" from worker B


# Flush

The `flush` action is used by the workers to check whether all the messages sent to a given worker are successfully recovered or not. If the transmission fails with an `error` or a `panic`, then, the error will be propagated to the waiting strand. Otherwise, it will return `nil`.


```ballerina
import ballerina/io;

public function main() {
    worker A {
        10 -> B;

        // This transmission will not happen.
        "Hello" -> B;
        
        // Flush all messages sent to worker 'B'. 
        // Worker 'A' will stop here until all messages are sent or until a failure occurs in 'B'.
        error? result = trap flush B;
        
        // This will return the `panic` error.
        io:println("Result from worker B : ", result ?: "nil");
    }

    worker B {
        int value = <- A;
        io:println(string `Received integer ${value} from worker A`);

        if value == 10 {
            panic error("Error in worker B");
        }

        string text = <- A;
        io:println(string `Received string "${text}" from worker A`);
    }
}
```


Output:
$ bal run flush.bal
Received integer 10 from worker A
Result from worker B : error("Error in worker B")


# Fork

The fork statement starts one or more named workers, which run in parallel with each other, each in its own new strand. Variables and parameters in scope for the fork statement remain in scope within the workers. Message passing can be done only between the workers created within the fork statement and cannot be done with the enclosing function's default worker and its named workers. Unlike named workers outside a fork statement, with a fork statement, workers can be defined anywhere within the function body (e.g., within a conditional block).


```ballerina
import ballerina/io;

public function main(int? userInput) {
    if userInput is int {
        int num = userInput;
        fork {
            worker A {
                num -> B;
                string value = <- B;
                io:println(string `Received string '${value}' from worker B`);
            }

            worker B {
                int value = <- A;
                io:println(string `Received int '${value}' from worker A`);
                "a" -> A;
            }
        }
    } else {
        io:println("Not forked");
    }
}
```


Output:
$ bal run fork.bal -- 5
Received int '5' from worker A
Received string 'a' from worker B

