type SourceFile record {
    string content;
    string fileName;
};

type ProjectSource record {
    SourceFile[] sourceFiles;
    SourceFile[] testFiles?;
};

type TestResults record {
    int total;
    int passed;
    int failed;
};

type CodeServerResponse record {
    string[] diagnostics;
    TestResults test;
};

type GenerateResponse record {
    string response;
};

type TestCase record {
    string prompt;
    string mainCode;
    string testCode;
};