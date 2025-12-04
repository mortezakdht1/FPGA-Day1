README – Advent of Code 2025 Day 1 (FPGA Version)

This project is my hardware (VHDL) solution for Advent of Code 2025 – Day 1 “Secret Entrance.”
The idea of the puzzle is very simple: there is a safe dial with numbers 0 to 99, and the dial starts at 50. The input is a list of rotations like L68, R48, etc.

	L means rotate to the left (numbers go down)=0

	R means rotate to the right (numbers go up)=1

	The dial wraps around, so left from 0 goes to 99, and right from 99 goes to 0

	The actual result we need is the number of times the dial becomes exactly 0 during the whole sequence of rotations.

What my VHDL module does:

	The main file is dial_rotator.vhd.
	This module:

		keeps track of the dial position (integer 0 to 99)

		applies one rotation every time valid = '1'

		uses dir_in as 0 = Left, 1 = Right

		step_in is the number of steps to rotate

		updates the position with modulo-100 wraparound

		counts how many times the new position is 0

		outputs:

		position_out → 7-bit unsigned (0–99 encoded in binary)

		hit_count → number of times we landed on 0

I used a variable inside the clocked process to compute the new position (new_position) so I can use the new value immediately inside the same clock cycle, which is not possible if I used only signals.

Testbench

	The testbench file is tb_dial_rotator.vhd.

	It simulates the exact example from the Advent of Code problem using 10 commands.
	I encoded the directions as:

	'0' = Left

	'1' = Right

	The testbench feeds each rotation into the design one clock cycle at a time.
	At the end, it prints the total number of times the dial hit position 0.

	With the example input, the expected result is:

		Hits at zero = 3


	The testbench produces exactly this output.!
