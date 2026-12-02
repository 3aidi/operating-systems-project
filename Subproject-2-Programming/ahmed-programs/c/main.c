#include <stdio.h>

int main() {
    char name[100];
    float mark1, mark2, mark3, average;

    printf("Enter student name: ");
    scanf(" %[^\n]", name);

    printf("Enter mark 1: ");
    scanf("%f", &mark1);

    printf("Enter mark 2: ");
    scanf("%f", &mark2);

    printf("Enter mark 3: ");
    scanf("%f", &mark3);

    average = (mark1 + mark2 + mark3) / 3;

    printf("\nStudent: %s\n", name);
    printf("Marks: %.0f %.0f %.0f\n", mark1, mark2, mark3);
    printf("Average: %.2f\n", average);

    if (average >= 50)
        printf("Result: PASS\n");
    else
        printf("Result: FAIL\n");

    return 0;
}
