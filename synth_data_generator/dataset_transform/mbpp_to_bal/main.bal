import ballerina/io;


final string testBBE = check io:fileReadString("test_bbe.txt");
final string coreBal = check io:fileReadString("core.txt");

final boolean append = true;

public type MBPPData record {
    string text;
    string code;
    string[] test_list;
};

public type MBPDataInput record {
    string text;
    string code;
    string test_list;
};

public type GeneratedData record {|
    string prompt;
    string thinking;
    string answer;
    string testCode;
|};

public isolated function generateSyntheticData(MBPDataInput data) returns GeneratedData|error => natural {
Your task is to convert a python code generation dataset into Ballerina code generation dataset.
You will be given a prompt, correct python code for it and a list of test cases.

Follow the syntax strictly from below code when you generate the ballerina code. 
```ballerina
${coreBal}
```

Use the syntax from below test case when you generate the ballerina test cases. 
```ballerina
${testBBE}

```
#prompt
${data.text}

#python code
${data.code}

#test cases
${data.test_list}


Your task is to 
1. Remove the python instructions from Prompt have a language neutral prompt.
3. Think consisely on migrating the given python code to Ballerina syntax and place it in thinking field
2. Generate the answer for the prompt. 
2.1. Answer should begin with the explanation of the code and end with the the Ballerina code(converted from the python code given). 
2.2. The code should be wrapped inside a code block with ```ballerina.
3. convert the test cases array into a set of test cases in a testCode.
3.1 This testCode should test the function you generated in the answer and test the same way as the test cases given in the python code.
3.2 Avoid redeclaring the function in the code in the testCode. Only include the test cases in the testCode.
};

public function main()returns error? {
    json fileReadJson = check io:fileReadJson("mbpp.json");
    MBPPData[] data = check fileReadJson.cloneWithType();
    //Hack to avoid string array in NP
    MBPDataInput[] newData = data.'map(function(MBPPData input) returns MBPDataInput {
        return {
            text: input.text,
            code: input.code,
            test_list: input.test_list.toString()
        };
    });
    GeneratedData[] generatedData = [];
    io:println("Total data: ", newData.length());
    foreach int i in 100..< 200 {
        GeneratedData|error generateSyntheticDataResult = generateSyntheticData(newData[i]);
        if (generateSyntheticDataResult is error) {
            io:println("Error generating data for index ", i, ": ", generateSyntheticDataResult.message());
            GeneratedData newGen = check generateSyntheticData(newData[i]);
            generatedData.push(newGen);
            continue;
        }
        generatedData.push(generateSyntheticDataResult);
    }

    string outputPath = "../build_test_dataset.json";
    
    if (append) {
        // Try to read existing file, if it exists, append to it
        GeneratedData[] existingData = [];
        do {
            json existingJson = check io:fileReadJson(outputPath);
            existingData = check existingJson.cloneWithType();
        } on fail error e {
            // File might not exist or might have invalid format, proceed with empty array
            io:println("Note: Could not read existing data, creating new file: ", e.message());
        }
        
        // Create a map to track existing prompts to avoid duplicates
        map<boolean> existingPrompts = {};
        foreach var item in existingData {
            existingPrompts[item.prompt] = true;
        }
        
        // Track how many new items were added and how many were skipped as duplicates
        int addedCount = 0;
        int skippedCount = 0;
        
        // Append new data to existing data, but only if the prompt doesn't already exist
        foreach var item in generatedData {
            if (!existingPrompts.hasKey(item.prompt)) {
                existingData.push(item);
                existingPrompts[item.prompt] = true;
                addedCount += 1;
            } else {
                skippedCount += 1;
            }
        }
        
        // Write the combined data back to the file
        check io:fileWriteJson(outputPath, existingData);
        io:println("Appended ", addedCount, " items to ", outputPath, " (skipped ", skippedCount, " duplicates)");
    } else {
        // Just replace the file with new data
        check io:fileWriteJson(outputPath, generatedData);
        io:println("Replaced ", outputPath, " with ", generatedData.length(), " items");
    }
}

