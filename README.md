AI LAB TEST 1

Introduction

This repository contains the Python implementation of three Artificial Intelligence problems. These programs demonstrate the use of search algorithms, state-space representation, recursion, and backtracking techniques.

Problems Included

1. Water Jug Problem

Description:

The Water Jug Problem is a classic Artificial Intelligence problem in which we have two jugs of different capacities and need to measure a specific amount of water.

Algorithm Used: Breadth-First Search (BFS)

Working:

- The initial state is "(0, 0)", where both jugs are empty.
- The program explores different possible states using BFS.
- Six operations are performed:
  - Fill Jug 1
  - Fill Jug 2
  - Empty Jug 1
  - Empty Jug 2
  - Pour water from Jug 1 to Jug 2
  - Pour water from Jug 2 to Jug 1
- A visited set prevents repeated states.
- The program finds and displays the steps required to reach the target amount.

File: "water_jug.py"

Run Command:

python water_jug.py

---

2. Missionaries and Cannibals Problem

Description:

The Missionaries and Cannibals Problem is a river-crossing problem in which three missionaries and three cannibals must cross a river using a boat.

Rules:

- The boat can carry a maximum of two people.
- Cannibals must never outnumber missionaries on either bank when missionaries are present.
- The boat must be used to cross the river.

Algorithm Used: Breadth-First Search (BFS)

Working:

- The initial state is "(3, 3, 0)".
- Each state represents "(M, C, B)", where:
  - "M" = Number of missionaries on the left bank.
  - "C" = Number of cannibals on the left bank.
  - "B" = Boat position ("0" = Left bank, "1" = Right bank).
- BFS explores the possible states.
- A validity function checks the safety conditions.
- A visited set avoids revisiting states.
- The program finds a valid sequence of river crossings.

File: "missionaries_cannibals.py"

Run Command:

python missionaries_cannibals.py

---

3. Sudoku Solver

Description:

The Sudoku Solver is an Artificial Intelligence program that solves a 9 × 9 Sudoku puzzle by filling empty cells while following Sudoku rules.

Rules:

- Each row must contain numbers from 1 to 9 without repetition.
- Each column must contain numbers from 1 to 9 without repetition.
- Each 3 × 3 box must contain numbers from 1 to 9 without repetition.

Algorithm Used: Recursion and Backtracking

Working:

- The program searches for an empty cell.
- It tries numbers from 1 to 9.
- The "is_valid()" function checks whether a number can be placed in the selected cell.
- If the number is valid, it is placed in the cell.
- If the choice leads to an incorrect solution, the program backtracks and tries another number.
- The process continues until the Sudoku puzzle is solved.

Note: In this program, "-1" represents an empty cell.

File: "sudoku_solver.py"

Run Command:

python sudoku_solver.py

---

Technologies Used

- Python 3
- Breadth-First Search (BFS)
- State-Space Search
- Queue and Set Data Structures
- Recursion
- Backtracking

Repository Structure

AI-LAB-TEST-1/
│
├── README.md
├── water_jug.py
├── missionaries_cannibals.py
└── sudoku_solver.py

How to Run the Programs

1. Install Python 3 on your system.
2. Download or clone this repository.
3. Open the project folder in VS Code.
4. Open the terminal.
5. Run the required Python file using its respective command.
6. Follow the instructions displayed on the screen.

Learning Outcomes

- Understanding basic Artificial Intelligence problems.
- Learning Breadth-First Search (BFS).
- Understanding state-space search.
- Using queues and visited sets.
- Learning recursion and backtracking.
- Developing problem-solving skills using Python.

Author

Suruchi Kumari

AI Lab Test 1

 
