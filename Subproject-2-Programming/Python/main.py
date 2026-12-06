# Student average calculator (Python version)
name = input("Enter student name: ")

mark1 = float(input("Enter mark 1: "))
mark2 = float(input("Enter mark 2: "))
mark3 = float(input("Enter mark 3: "))

average = (mark1 + mark2 + mark3) / 3

if average >= 50:
    result = "PASS"
else:
    result = "FAIL"

print()
print("Student:", name)
print("Marks:", mark1, mark2, mark3)
print("Average:", round(average, 2))
print("Result:", result)
