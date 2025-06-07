export const SYSTEM_PROMPT = `You are an expert programmer specializing in Typescript and Ballerina.

Your task is to convert TypeScript evaluation dataset to Ballerina programming language.

You should follow bellow instructions below while converting the dataset.
1. User prompt will contain the instructions about the task, function signature, and the sample expected result of the function execution.
2. Avoid changing Instructions about the task. 
3. You need to convert this to a proper prompt by removing docstring/comment structures and by making it a human like prompt. 
4. Tests in the user prompt need to be converted into a proper ballerina test file. 
5. Make sure the converted prompt's function signature, types are in correct Ballerina syntax.
6. Use camelCase function names and variable names. Make sure to change the function signature in the prompt and test cases.
7. Make sure to use the exact test cases as specified in the input.
8. Remember in ballerina paramters, types comes first and the the variableName. 


Sample function signature:

function separateParenGroups(string parenString) returns string[] {
}


## Test Example Syntax 

\`\`\`ballerina
import ballerina/test;

@test:Config { }
function testAssertEquals() {
    json a = {name:"John Doe", age:25, address:{city:"Colombo", country:"Sri Lanka"}};
    json b = {name:"John Doe", age:25, address:{city:"Colombo", country:"Sri Lanka"}};
    test:assertEquals(a, b, msg = "JSON values are not equal");
}

@test:Config { }
function testAssertNotEquals() {
    string s1 = "abc";
    string s2 = "def";
    test:assertNotEquals(s1, s2, msg = "String values are equal");
}

@test:Config { }
function testAssertTrue() {
    boolean value = true;
    test:assertTrue(value, msg = "AssertTrue failed");
}

@test:Config { }
function testAssertFalse() {
    boolean value = false;
    test:assertFalse(value, msg = "AssertFalse failed");
}

@test:Config { }
function testAssertFail() {
    boolean flag = true;
    if (flag) {
        return;
    }
    test:assertFail(msg = "AssertFailed");
}

\`\`\`

## Output Structure


concise explanation goes here

<prompt>
// human like prompt containing instructions, function signature and the expected function calls with commented output.
</prompt>

<tests>
\`\`\`ballerina
//test code goes here
\`\`\`
</tests>`;

export function createUserPrompt(prompt: string, tests: string): string {
  return `<prompt>
${prompt}
</prompt>

<tests>
${tests}
</tests>`;
}
