import ballerina/io;
import ballerina/regex;

type Dataset record {
    string prompt;
    string answer;
    string testCode;
};

type OutputDataset record {
    string prompt;
    string answer;
};

public function main() returns error? {
    // check testTrans();
    json fileReadJson = check io:fileReadJson("../datasets/verified_data_fixed.json");
    Dataset[] originalDataset = check fileReadJson.cloneWithType();
    OutputDataset[] dataset = from Dataset data in originalDataset
    let OutputDataset outputData = {
        prompt: data.prompt,
        answer: transformAnswerToTdd(data.answer, data.testCode)
    }
    select outputData;

    // Define the split ratio (0.8 means 80% for training, 20% for testing)
    float trainRatio = 0.8;
    
    // Calculate split index
    int totalSize = dataset.length();
    int trainSize = <int>(totalSize * trainRatio);
    
    // Split the dataset
    OutputDataset[] trainDataset = dataset.slice(0, trainSize);
    OutputDataset[] testDataset = dataset.slice(trainSize);
    
    // Write train dataset to file
    check io:fileWriteJson("../datasets/train_dataset.json", trainDataset.toJson());
    io:println(string `Train dataset size: ${trainDataset.length()}`);
    
    // Write test dataset to file
    check io:fileWriteJson("../datasets/test_dataset.json", testDataset.toJson());
    io:println(string `Test dataset size: ${testDataset.length()}`);
    
    io:println(string `Total dataset size: ${totalSize}`);
    io:println(string `Train ratio: ${trainRatio * 100}%`);
    io:println(string `Test ratio: ${(1.0 - trainRatio) * 100}%`);

    OutputDataset[] bbeDataset = check transformBBEData();
    check io:fileWriteJson("../datasets/bbe_dataset.json", bbeDataset.toJson());
    io:println(string `BBE dataset size: ${bbeDataset.length()}`);
    io:println(bbeDataset[0].answer);
}

function transformBBEData() returns OutputDataset[]|error{
    json fileReadJson = check io:fileReadJson("../bbe_data.json");
    OutputDataset[] originalDataset = check fileReadJson.cloneWithType();
    OutputDataset[] dataset = from OutputDataset data in originalDataset
    let OutputDataset outputData = {
        prompt: data.prompt,
        answer: transformAnswerToTdd(data.answer, ())
    }
    select outputData;
    return dataset;
}


function transformAnswerToTdd(string answer, string? testCode) returns string {
    // The answer contains ballerina code blocks in the middle. 
    // Add <CODE>\n right before ```ballerina block. 
    // Add \n</CODE> right after finishing triple backticks.

    // Replace ```ballerina with <CODE>\n```ballerina
    string transformedAnswer = regex:replaceAll(answer, "```ballerina", "<CODE>\n```ballerina");
    
    // Replace closing ``` that come after ballerina code blocks with ```\n</CODE>
    // Split by newlines and process line by line
    string[] lines = regex:split(transformedAnswer, "\n");
    string[] resultLines = [];
    boolean inCodeBlock = false;
    
    foreach string line in lines {
        if line.trim() == "<CODE>" {
            inCodeBlock = true;
            resultLines.push(line);
        } else if inCodeBlock && line.trim() == "```" {
            resultLines.push("```");
            resultLines.push("</CODE>");
            inCodeBlock = false;
        } else {
            resultLines.push(line);
        }
    }

    
    string finalAnswer = string:'join("\n", ...resultLines);
    if testCode is string{
        // Add the tests to the end. 
        // <TESTS>\n```ballerina\n<<testCode>>\n```\n</TESTS>
        finalAnswer += "\n\n<TESTS>\n```ballerina\n" + testCode + "\n```\n</TESTS>";
    }

    return finalAnswer;
}
