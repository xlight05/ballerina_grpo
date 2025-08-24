type Sample record {
    string url;
    string name;
};

type Category record {
    string title;
    string category;
    Sample[] samples;
    boolean isLearnByExample?;
};
