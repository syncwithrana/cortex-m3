int add(int a, int b)   {
    return a + b;
}

int calculate(int a, int b, int c)  {
    int x = a + b;
    int y = x * c;

    return add(y, 10);
}

int factorial(int n)
{
    if (n <= 1)
        return 1;

    return n * factorial(n - 1);
}