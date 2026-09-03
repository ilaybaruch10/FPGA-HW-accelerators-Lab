DUT Files - Functional Description
===================================

Adder.vhd
---------
Generic n-bit Ripple Carry Adder.
Inputs : a, b (n-bit operands), cin (carry-in).
Outputs: s (n-bit sum), cout (carry-out).
Architecture: RTL modeling using a FOR loop to calculate sum and carry-out bits.
Used as a structural building block in the Top-Level for subtraction logic.


top.vhd
-------
Top-level Synchronous System for sequence detection.
Generics: n (bus width), m (sequence length), k (log2(m+1)).
Inputs : clk, rst, ena, x (n-bit data), DetectionCode (2-bit code).
Output : detector (status flag).

Process 1: Two-sample shift register to store x[j-1] and x[j-2].
Process 2: Single Adder-based subtraction (x[j-1] - x[j-2]) using 2's complement logic.
Condition Logic: Validates if (x[j-1] - x[j-2]) equals DetectionCode + 1.
Process 3: Synchronous counter that tracks 'm' consecutive valid samples.
Logic: detector='1' when 'm' valid elements are detected in a row, else '0'.


aux_package.vhd
---------------
Shared component package.
Declares components for 'top' and 'Adder' with their respective generics and ports.
Enables structural connectivity across the design using "USE work.aux_package.all".