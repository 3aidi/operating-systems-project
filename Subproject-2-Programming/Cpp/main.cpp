#include <iostream>
#include <string>
using namespace std;

int main() {
    string name;
    double mark1, mark2, mark3;

    cout << "Enter student name: ";
    getline(cin, name);

    cout << "Enter mark 1: ";
    cin >> mark1;

    cout << "Enter mark 2: ";
    cin >> mark2;

    cout << "Enter mark 3: ";
    cin >> mark3;

    double average = (mark1 + mark2 + mark3) / 3;

    cout << endl;
    cout << "Student: " << name << endl;
    cout << "Marks: " << mark1 << " " << mark2 << " " << mark3 << endl;
    cout << "Average: " << average << endl;

    if (average >= 50)
        cout << "Result: PASS" << endl;
    else
        cout << "Result: FAIL" << endl;

    return 0;
}
