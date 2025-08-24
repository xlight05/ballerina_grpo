# RegExp type

`RegExp` is a built-in type in Ballerina that represents a regular expression. Regular expressions are commonly used for tasks such as validating input, searching and replacing text, and parsing data.

The `RegExp` type is defined in the `lang.regexp` module, and can also be referenced using the type alias named the same in the `lang.string` module. The `RegExp` type conforms to a subset of the ECMAScript specification for regular expressions.

A `RegExp` value can be created by using the regexp template expression or calling the [`fromString` method of the lang.regexp](https://lib.ballerina.io/ballerina/lang.regexp/latest#fromString) module. 


```ballerina
import ballerina/io;
import ballerina/lang.regexp;

public function main() returns error? {
    
    // Declare a `RegExp` value using a regular expression literal.
    regexp:RegExp alphanumericPattern = re `[a-zA-Z0-9]`;
    // Matches any string that is a single alphanumeric character.
    io:println("Pattern `[a-zA-Z0-9]` matches `a`: ", alphanumericPattern.isFullMatch("a"));

    // `string:RegExp` is an alias for `regexp:RegExp`.
    string:RegExp alphanumericPattern2 = re `[a-zA-Z0-9]`;
    io:println("Pattern `[a-zA-Z0-9]` matches `a1`: ", alphanumericPattern2.isFullMatch("a1"));

    // Construct a `RegExp` value from a string using the `fromString` langlib function.
    string:RegExp pattern = check regexp:fromString("HELLO*");
    // Matches any string that starts with "HELLO" and ends with zero or more characters.
    io:println("Pattern `HELLO*` matches `HELLO`: ", pattern.isFullMatch("HELLO"));

    // Matches any string that contains one or more consecutive "a" characters.
    boolean result = re `a+`.isFullMatch("aaa");
    io:println("Pattern `a+` matches `aaa`: ", result);

    // Interpolations can be used to construct the pattern dynamically.
    string literal = "xyz";
    string:RegExp pattern2 = re `abc|${literal}`;
    // Matches any string that starts with "abc" or "XYZ".
    io:println("Pattern `abc|${\"xyz\"}` matches `xyz`: ", pattern2.isFullMatch("xyz"));

    // The `RegExp` type supports Unicode general category patterns.
    // Characters are matched based on their Unicode properties.
    string:RegExp pattern3 = re `\p{Ll}`;
    io:println("Pattern `\\p{Ll}` matches `a`: ", "a".matches(pattern3));

    // The `\P` escape sequence is used to get the negation of the pattern.
    // Matches every non-puncutation character.
    string:RegExp pattern4 = re `\P{P}`;
    io:println("Pattern `\\p{P}` matches `0`: ", "0".matches(pattern4));

    // The `RegExp` type supports matching characters according to the script using Unicode script patterns.
    string:RegExp pattern5 = re `\p{sc=Latin}`;
    regexp:Span? findResult = pattern5.find("aεЛ");
    // The `find` function returns nil if no match is found. Since we know a 
    // match is found here, use the `ensureType` function to narrow the type down to `regexp:Span`.
    regexp:Span latinValue = check findResult.ensureType();
    io:println("Pattern `\\p{sc=Latin}` matches `aεЛ`: ", latinValue.substring());

    // The `RegExp` type supports non-capturing groups to control the behavior of regular expression patterns.
    // The `i` flag will ignore the case of the pattern.
    string:RegExp pattern6 = re `(?i:BalleRINA)`;
    io:println("Pattern `(?i:BalleRINA)` matches `Ballerina`: ", "Ballerina".matches(pattern6));
}
```


Output:
$ bal run regexp_type.bal
Pattern `[a-zA-Z0-9]` matches `a`: true
Pattern `[a-zA-Z0-9]` matches `a1`: false
Pattern `HELLO*` matches `HELLO`: true
Pattern `a+` matches `aaa`: true
Pattern `abc|${"xyz"}` matches `xyz`: true
Pattern `\p{Ll}` matches `a`: true
Pattern `\p{P}` matches `0`: true
Pattern `\p{sc=Latin}` matches `aεЛ`: a
Pattern `(?i:BalleRINA)` matches `Ballerina`: true

## Related links
- [Ballerina regular expression grammar](https://ballerina.io/spec/lang/master/#section_10.1)
- [RegExp langlib functions overview](/learn/by-example/regexp-operations-overview)
- [RegExp API Docs](https://lib.ballerina.io/ballerina/lang.regexp)
- [string API Docs](https://lib.ballerina.io/ballerina/lang.string)


# RegExp operations

The ``RegExp`` type supports a set of langlib functions to search and manipulate string values.


```ballerina
import ballerina/lang.regexp;
import ballerina/io;

public function main() returns error? {

    string data = "bob@example.net,alice@example.com,charlie@example.org,david@example.xyz,invalid#@example.n%t";

    // Split the comma-separated email list.
    string[] emails = re `,`.split(data);
    io:println(emails);

    // Define a RegExp pattern to match valid email addresses.
    string:RegExp validEmailPattern = re `([a-zA-Z0-9._%+-]+)@([a-zA-Z0-9.-]+\.[a-zA-Z]{2,})`;

    // Extract usernames and domains from valid email addresses.
    string[] usernames = [];
    string[] domains = [];
    foreach string email in emails {
        // Check if the email is valid.
        if validEmailPattern.isFullMatch(email) { 
            // Extract the username and domain from the email.
            regexp:Groups? emailGroups = validEmailPattern.findGroups(email);
            if emailGroups is regexp:Groups {
                // 0th element contains the entire match
                usernames.push((<regexp:Span>emailGroups[1]).substring());
                domains.push((<regexp:Span>emailGroups[2]).substring());
            }
        }
    }

    io:println(usernames);
    io:println(domains);
}
```


Output:
$ bal run regexp_operations_overview.bal
["bob@example.net","alice@example.com","charlie@example.org","david@example.xyz","invalid#@example.n%t"]
["bob","alice","charlie","david"]
["example.net","example.com","example.org","example.xyz"]

## Related links
- [RegExp type](/learn/by-example/regexp-type)
- [RegExp API Docs](https://lib.ballerina.io/ballerina/lang.regexp)
- [string API Docs](https://lib.ballerina.io/ballerina/lang.string)


# RegExp replace operations

The `RegExp` type supports a set of langlib functions to replace parts of strings that match specific patterns.


```ballerina
import ballerina/io;

public function main() {
    string creditCardNumber = "1234-5678-9876-5432";
    string:RegExp pattern = re `\d{4}-\d{4}-\d{4}`;
    // Replace the first occurrence of the credit card pattern with a masked representation.
    string maskedCardNumber = pattern.replace(creditCardNumber, "****-****-****");
    io:println(maskedCardNumber);

    xml xmlString = 
            xml `<root><!--comment 1 --><e1>value1</e1><e2>value2</e2><!--comment 2-->></root>`;
    
    // Regular expression to match XML comments.
    string:RegExp commentPattern = re `<!--.*?-->`;
    // Replace all occurrences of XML comments with an empty string, effectively removing them.
    string commentsRemovedXml = commentPattern.replaceAll(xmlString.toString(), "");
    io:println("XML string with comments removed: ", commentsRemovedXml);
}
```


Output:
$ bal run regexp_replace_operations.bal
****-****-****-5432
XML string with comments removed: <root><e1>value1</e1><e2>value2</e2>&gt;</root>

## Related links
- [RegExp type](/learn/by-example/regexp-type)
- [RegExp API Docs](https://lib.ballerina.io/ballerina/lang.regexp)
- [string API Docs](https://lib.ballerina.io/ballerina/lang.string)


# RegExp find operations

The `RegExp` type provides a set of langlib functions to find patterns within strings. These functions enable efficient pattern matching, grouping, and extraction based on specific regular expressions.


```ballerina
import ballerina/io;
import ballerina/lang.regexp;

public function main() returns error? {
    string logContent = string `
        2024-09-19 10:02:01 WARN  [UserLogin] - Failed login attempt for user: johndoe
        2024-09-19 10:03:17 ERROR [Database] - Connection to database timed out
        2024-09-19 10:04:05 WARN  [RequestHandler] - Response time exceeded threshold for /api/v1/users
        2024-09-19 10:05:45 INFO  [Scheduler] - Scheduled task started: Data backup
        2024-09-19 10:06:10 ERROR [Scheduler] - Failed to start data backup: Permission denied
        2024-09-19 10:11:55 INFO  [Security] - Security scan completed, no issues found
        2024-09-19 10:12:30 ERROR [RequestHandler] - 404 Not Found: /api/v1/products`;

    // Regular expression to match error logs with three groups:
    // 1. Timestamp (e.g., 2024-09-19 10:03:17).
    // 2. Component (e.g., Database, Scheduler).
    // 3. Log message (e.g., Connection to database timed out).
    string:RegExp errorLogPattern = re `(\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2}) ERROR \[(\w+)\]\s-\s(.*)`;

    // Retrieve the first error log from `logContent`.
    regexp:Span? firstErrorLog = errorLogPattern.find(logContent);
    if firstErrorLog == () {
        io:println("Failed to find a error log");
        return;
    }
    io:println("First error log: ", firstErrorLog.substring());

    // Retrieve all error logs from the `logContent`.
    regexp:Span[] allErrorLogs = errorLogPattern.findAll(logContent);
    io:println("\nAll error logs:");
    foreach regexp:Span errorLog in allErrorLogs {
        io:println(errorLog.substring());
    }

    // Retrieve groups (timestamp, component, message) from the first error log.
    regexp:Groups? firstErrorLogGroups = errorLogPattern.findGroups(logContent);
    if firstErrorLogGroups == () {
        io:println("Failed to find groups in first error log");
        return;
    }
    io:println("\nGroups within first error log:");
    check printGroupsWithinLog(firstErrorLogGroups);

    // Retrieve groups from all error logs.
    regexp:Groups[] allErrorLogGroups = errorLogPattern.findAllGroups(logContent);
    io:println("\nGroups in all error logs");
    foreach regexp:Groups logGroup in allErrorLogGroups {
        check printGroupsWithinLog(logGroup);
    }
}

function printGroupsWithinLog(regexp:Groups logGroup) returns error? {
    // The first element in the `logGroup` is the entire matched string.
    // The subsequent elements in `logGroup` represent the captured groups 
    // (timestamp, component, message).
    string timestamp = (check logGroup[1].ensureType(regexp:Span)).substring();
    string component = (check logGroup[2].ensureType(regexp:Span)).substring();
    string logMessage = (check logGroup[3].ensureType(regexp:Span)).substring();

    io:println("Timestamp: ", timestamp);
    io:println("Component: ", component);
    io:println("Message: ", logMessage);
}
```


Output:
$ bal run regexp_find_operations.bal
First error log: 2024-09-19 10:03:17 ERROR [Database] - Connection to database timed out

All error logs:
2024-09-19 10:03:17 ERROR [Database] - Connection to database timed out
2024-09-19 10:06:10 ERROR [Scheduler] - Failed to start data backup: Permission denied
2024-09-19 10:12:30 ERROR [RequestHandler] - 404 Not Found: /api/v1/products

Groups within first error log:
Timestamp: 2024-09-19 10:03:17
Component: Database
Message: Connection to database timed out

Groups in all error logs
Timestamp: 2024-09-19 10:03:17
Component: Database
Message: Connection to database timed out
Timestamp: 2024-09-19 10:06:10
Component: Scheduler
Message: Failed to start data backup: Permission denied
Timestamp: 2024-09-19 10:12:30
Component: RequestHandler
Message: 404 Not Found: /api/v1/products

## Related links
- [RegExp type](/learn/by-example/regexp-type)
- [RegExp API Docs](https://lib.ballerina.io/ballerina/lang.regexp)
- [string API Docs](https://lib.ballerina.io/ballerina/lang.string)


# RegExp match operations

The `RegExp` type supports a set of langlib functions to match patterns in strings and enable operations such as finding, validating, grouping, and extracting data based on regular expressions.


```ballerina
import ballerina/io;
import ballerina/lang.regexp;

public function main() returns error? {
    string[] productCodes = ["ELEC-1234", "FURN-5678", "CLOT-1111", "FOOD-3333", "BAR-123"];

    // Regular expression to match and validate product codes.
    // Format: [PRODUCT_TYPE]-[UNIQUE_ID]
    string:RegExp productCodePattern = re `^([A-Z]{4})-(\d{4})$`;

    foreach string productCode in productCodes {
        // Check if the product code fully matches the expected format.
        boolean isValidProductCode = productCodePattern.isFullMatch(productCode);
        io:println(string `Product Code: ${productCode}, Valid: ${isValidProductCode}`);

        // If the product code is invalid, skip further processing.
        if !isValidProductCode {
            continue;
        }

        // For a valid product code, extract the product type and unique ID from the match groups.
        regexp:Groups? matchGroups = productCodePattern.fullMatchGroups(productCode);
        if matchGroups is regexp:Groups {
            // The first member in the `matchGroups` tuple is the entire matched string.
            // The subsequent members represent the captured groups
            // corresponding to product type and unique ID respectively.
            io:println("Product Type: ",
                    (check matchGroups[1].ensureType(regexp:Span)).substring());
            io:println("Unique ID: ",
                    (check matchGroups[2].ensureType(regexp:Span)).substring());
        }
    }

    // Match product code from a specific starting index in the string.
    regexp:Span? productCode = productCodePattern.matchAt(
            "Product code: FURN-5678, Product code: CLOT-1234", 39);
    if productCode is regexp:Span {
        io:println("Matched product: ", productCode.substring());
    }

    // Regular expression to extract the time in the format `HH:MM` from a log string.
    string:RegExp timePattern = re `([01][0-9]|2[0-3]):([0-5][0-9])`;

    // Find groups of the matching string from a specified starting index.
    regexp:Groups? timeMatchGroups = timePattern.matchGroupsAt(
            "Production time: 14:35, Production time: 16:15", 41);
    if timeMatchGroups is regexp:Groups {
        string hour = (check timeMatchGroups[1].ensureType(regexp:Span)).substring();
        string minutes = (check timeMatchGroups[2].ensureType(regexp:Span)).substring();
        io:println("Production hour: ", hour);
        io:println("Production minutes: ", minutes);
    }
}
```


Output:
$ bal run regexp_match_operations.bal
Product Code: ELEC-1234, Valid: true
Product Type: ELEC
Unique ID: 1234
Product Code: FURN-5678, Valid: true
Product Type: FURN
Unique ID: 5678
Product Code: CLOT-1111, Valid: true
Product Type: CLOT
Unique ID: 1111
Product Code: FOOD-3333, Valid: true
Product Type: FOOD
Unique ID: 3333
Product Code: BAR-123, Valid: false
Matched product: CLOT-1234
Production hour: 16
Production minutes: 15

## Related links
- [RegExp type](/learn/by-example/regexp-type)
- [RegExp API Docs](https://lib.ballerina.io/ballerina/lang.regexp)
- [string API Docs](https://lib.ballerina.io/ballerina/lang.string)

