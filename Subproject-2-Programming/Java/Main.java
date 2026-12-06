import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);

        System.out.print("Enter student name: ");
        String name = sc.nextLine();

        System.out.print("Enter mark 1: ");
        double mark1 = sc.nextDouble();

        System.out.print("Enter mark 2: ");
        double mark2 = sc.nextDouble();

        System.out.print("Enter mark 3: ");
        double mark3 = sc.nextDouble();

        double average = (mark1 + mark2 + mark3) / 3;

        System.out.println();
        System.out.println("Student: " + name);
        System.out.println("Marks: " + mark1 + " " + mark2 + " " + mark3);
        System.out.printf("Average: %.2f%n", average);

        if (average >= 50)
            System.out.println("Result: PASS");
        else
            System.out.println("Result: FAIL");

        sc.close();
    }
}
