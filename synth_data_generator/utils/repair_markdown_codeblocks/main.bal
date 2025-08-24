import ballerina/io;
// import ballerina/file;

public type GeneratedData record {
    string prompt;
    string answer;
    string testCode;
};

public function main() returns error? {
    json jsonData = check io:fileReadJson("../datasets/verified_data.json");
    GeneratedData[] dataArray = check jsonData.cloneWithType();
    
    foreach int i in 0 ..< dataArray.length() {
        GeneratedData item = dataArray[i];
        string originalAnswer = item.answer;
        string fixedAnswer = fixCodeBlocks(originalAnswer, i);
        dataArray[i] = {
            prompt: item.prompt,
            answer: fixedAnswer,
            testCode: item.testCode
        };
    }
    
    check io:fileWriteJson("../datasets/verified_data_fixed.json", dataArray.toJson());
    io:println("Processing complete. Fixed data saved to datasets/verified_data_fixed.json");
}

function fixCodeBlocks(string answer, int index) returns string {
    string fixedAnswer = answer;
    boolean modified = false;
    
    if (answer.includes("```ballerina")) {
        string openPattern = "```ballerina";
        int? startIndex = answer.indexOf(openPattern);
        
        if (startIndex is int) {
            int endIndex = startIndex + openPattern.length();
            
            // Check for newline after opening ```ballerina
            if (endIndex < answer.length() && answer.substring(endIndex, endIndex + 1) != "\n") {
                fixedAnswer = fixedAnswer.substring(0, endIndex) + "\n" + fixedAnswer.substring(endIndex);
                modified = true;
                io:println("Added newline after ```ballerina header for element " + index.toString());
            }
            
            // Find closing triple backticks
            string closePattern = "```";
            int? closeIndex = fixedAnswer.lastIndexOf(closePattern);
            
            if (closeIndex is int && closeIndex > startIndex) {
                // Check for newline before closing ```
                if (closeIndex > 0 && fixedAnswer.substring(closeIndex - 1, closeIndex) != "\n") {
                    fixedAnswer = fixedAnswer.substring(0, closeIndex) + "\n" + fixedAnswer.substring(closeIndex);
                    modified = true;
                    io:println("Added newline before closing ``` for element " + index.toString());
                }
            }
            
            if (!modified) {
                io:println("Element " + index.toString() + " already has correct formatting");
            }
        }
    }
    
    return fixedAnswer;
}
