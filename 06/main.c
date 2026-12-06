#include <stdio.h>

int add_asm(int a, int b);
long sum_array(const long *arr, long n);

int main(void) {
    long data[] = {10, 20, 30, 40, 50};

    printf("%d\n", add_asm(30, 12));
    printf("%ld\n", sum_array(data, 5));
    printf("%ld\n", sum_array(data, 0));
    return 0;
}
