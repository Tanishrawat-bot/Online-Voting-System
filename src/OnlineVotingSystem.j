// =====================================================
// Name       : Tanish Rawat
// Intern ID  : CITS4033
// Project    : Online Voting System
// Internship : Java Programming
// Organization: Codtech IT Solutions Private Limited
// =====================================================

import java.util.Scanner;

public class Main {

    static Scanner sc = new Scanner(System.in);

    // Candidate names
    static String[] candidates = {
        "Candidate A",
        "Candidate B",
        "Candidate C"
    };

    // Stores votes for each candidate
    static int[] votes = {0, 0, 0};

    // Stores registered voter IDs
    static String[] voterIDs = new String[100];

    // Stores whether a voter has already voted
    static boolean[] hasVoted = new boolean[100];

    static int voterCount = 0;

    // Register a voter
    static void registerVoter() {
        System.out.print("Enter Voter ID: ");
        String id = sc.next();

        for (int i = 0; i < voterCount; i++) {
            if (voterIDs[i].equals(id)) {
                System.out.println("Voter ID already registered!");
                return;
            }
        }

        voterIDs[voterCount] = id;
        hasVoted[voterCount] = false;
        voterCount++;

        System.out.println("Voter registered successfully!");
    }

    // Cast a vote
    static void vote() {
        if (voterCount == 0) {
            System.out.println("Please register a voter first.");
            return;
        }

        System.out.print("Enter Voter ID: ");
        String id = sc.next();

        int voterIndex = -1;

        for (int i = 0; i < voterCount; i++) {
            if (voterIDs[i].equals(id)) {
                voterIndex = i;
                break;
            }
        }

        if (voterIndex == -1) {
            System.out.println("Voter not found. Please register first.");
            return;
        }

        if (hasVoted[voterIndex]) {
            System.out.println("You have already voted!");
            return;
        }

        System.out.println("\n----- Candidates -----");

        for (int i = 0; i < candidates.length; i++) {
            System.out.println((i + 1) + ". " + candidates[i]);
        }

        System.out.print("Enter your choice: ");
        int choice = sc.nextInt();

        if (choice >= 1 && choice <= candidates.length) {
            votes[choice - 1]++;
            hasVoted[voterIndex] = true;

            System.out.println("Vote submitted successfully!");
        } else {
            System.out.println("Invalid candidate choice!");
        }
    }

    // Display results
    static void showResults() {
        System.out.println("\n========== VOTING RESULTS ==========");

        int highestVotes = -1;
        String winner = "";

        for (int i = 0; i < candidates.length; i++) {
            System.out.println(
                candidates[i] + " : " + votes[i] + " votes"
            );

            if (votes[i] > highestVotes) {
                highestVotes = votes[i];
                winner = candidates[i];
            }
        }

        if (highestVotes == 0) {
            System.out.println("No votes have been recorded yet.");
        } else {
            System.out.println("------------------------------------");
            System.out.println("Winner: " + winner);
        }
    }

    // Display candidates
    static void showCandidates() {
        System.out.println("\n========== CANDIDATES ==========");

        for (int i = 0; i < candidates.length; i++) {
            System.out.println((i + 1) + ". " + candidates[i]);
        }
    }

    // Main program
    public static void main(String[] args) {

        int choice;

        do {
            System.out.println("\n====================================");
            System.out.println("       ONLINE VOTING SYSTEM");
            System.out.println("====================================");
            System.out.println("1. Register Voter");
            System.out.println("2. View Candidates");
            System.out.println("3. Cast Vote");
            System.out.println("4. View Results");
            System.out.println("5. Exit");
            System.out.println("====================================");

            System.out.print("Enter your choice: ");
            choice = sc.nextInt();

            switch (choice) {

                case 1:
                    registerVoter();
                    break;

                case 2:
                    showCandidates();
                    break;

                case 3:
                    vote();
                    break;

                case 4:
                    showResults();
                    break;

                case 5:
                    System.out.println(
                        "Thank you for using the Online Voting System!"
                    );
                    break;

                default:
                    System.out.println(
                        "Invalid choice! Please try again."
                    );
            }

        } while (choice != 5);

        sc.close();
    }
}
