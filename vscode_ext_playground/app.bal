public function fibonacci(int n) returns int {
    if n <= 1 {
        return n;
    }
    int a = 0;
    int b = 1;
    int result = 0;
    foreach int i in 2 ... n {
        result = a + b;
        a = b;
        b = result;
    }
    return result;
}

