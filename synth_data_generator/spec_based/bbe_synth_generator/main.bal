import ballerina/io;
import ballerina/file;

public type Context record {|
    string mdContent;
|};

type GeneratedData record {|
    string prompt;
    "easy"|"medium"|"hard" difficulty;
    string answer;
|};

public isolated function generateSyntheticData(Context ctx) returns GeneratedData[]|error => natural {
You are an expert in generating synthetic data to fine tune LLM for Ballerina Programming language code generation tasks. 
You will be given a documentation guide which covers a section of ballerina.

# Documentaiton
${ctx.mdContent}

You need to generate 6 pairs of prompt and answer in which answer uses the cocepts covered in the documentation.

Make sure the response follows readme format and include wrap the ballerina code inside triple quotes ```ballerina
Avoid including output in the answer.

Start with easy pairs and gradually move towards hard scenarios.
};

public function main() returns error? {
    file:MetaData[] & readonly readDir = check file:readDir("/Users/wso2/train_ballerina/bbe_parser/language_concepts");
    GeneratedData[] generatedData = [];
    foreach file:MetaData item in readDir {
        string fileReadString = check io:fileReadString(item.absPath);
        Context ctx = {
            mdContent: fileReadString
        };
        generatedData.push(... check generateSyntheticData(ctx));
    }
    check io:fileWriteJson("../bbe_data.json",generatedData.toJson());
}
