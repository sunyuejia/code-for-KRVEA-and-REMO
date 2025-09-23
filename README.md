Multi-Objective Optimization Framework
This repository provides a flexible MATLAB-based framework for multi-objective problems (MOP), supporting a variety of state-of-the-art algorithms and benchmark problems. It is designed for both quick experimentation and easy extension, allowing users to run existing algorithms on standard test problems or define their own optimization tasks.


📌 Requirements
MATLAB R2023b or later is required to run this code.


▶️ Getting Started
To run the optimization, simply execute the main script:
main.m
You can launch an optimization experiment using the main function with the following syntax:
main('algorithm', @KRVEA, ...
        'problem', @DC1_DTLZ1, ...
        'N', 50, ...
        'maxFE', 20000);
Parameter Descriptions:

'algorithm': The optimization algorithm to use (e.g., @KRVEA).
'problem': The test problem to optimize (e.g., @DC1_DTLZ).
'N': Population size (e.g., 50).
'maxFE': Maximum number of function evaluations (e.g., 20000).
This command runs the KRVEA algorithm on the DC1-DTLZ problem with a population of 50 and up to 20,000 function evaluations.


✅ Customizing Your Own Problem
You can easily define and integrate your own multi-objective optimization problem into the framework.
