import ballerina/io;
import ballerina/regex;

public type MBPPData record {
    string text;
    string code;
    string[] test_list;
};

public type OutputDataset record {
    string prompt;
};

public function main()returns error? {
    json fileReadJson = check io:fileReadJson("mbpp.json");
    MBPPData[] data = check fileReadJson.cloneWithType();
    OutputDataset[] outputData = [];
    foreach int i in 300..< data.length() {
        string originalPrompt = data[i].text;
        // replace python word with ballerina
        string modifiedPrompt = regex:replaceAll(originalPrompt, "python", "ballerina");
        modifiedPrompt = regex:replaceAll(modifiedPrompt, "Python", "Ballerina");
        
        OutputDataset out = {
            prompt: modifiedPrompt
        };
        outputData.push(out);
    }

    check io:fileWriteJson("rl_data.json", outputData.toJson());
}
