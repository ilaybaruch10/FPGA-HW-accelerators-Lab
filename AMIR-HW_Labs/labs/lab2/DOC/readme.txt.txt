# LAB2 - VHDL part 2 Sequential code and Behavioral modeling

In this lab, we continue developing basic skills in the world of parallel hardware using the VHDL language. This time we focus on sequential code. We aim to implement a synchronous counter that increments every clock cycle until it reaches the `UpperBound`, then either restarts the counting process or stops—based on a new input signal called `repeat`.

The system contains two counters: a **fast counter** and a **slow counter**. The fast counter increments at the system clock rate (as long as reset is low). The slow counter increments only when both counters are equal and the clock is rising, effectively creating a slower counting behavior.

## System Module - `top.vhd`

**Inputs:**
- `UpperBound_i`: n-bit input signal.
- `clk_i`: system clock.
- `rst_i`: reset signal.
- `repeat_i`: control signal—when high, the counters restart after reaching `UpperBound`; when low, counting stops.

**Outputs:**
- `Count_o`: n-bit output signal representing the slow counter.

The system includes:
- A **fast counter** that runs freely until it matches the slow counter.
- A **slow counter** that only increments when lower than upperBound and equals to fast counter.
- An repeat signal that determine if the counter countinue or stops when reaching to upperBound.

### Fast Counter

**Inputs:**
- `clk_i`
- `rst_i`
- `control_w`

**Output:**
- `cnt_fast_q`

**Description:**
A simple synchronous counter that counts up to the value of `cnt_slow`. It resets to zero when `rst`.

### Slow Counter

**Inputs:**
- `clk_i`
- `rst_i`
- `control_w`
- `UpperBound_i`

**Output:**
- `cnt_slow_q`

**Description:**
A synchronous counter that increments only when equals to `cnt_fast_q`. It counts up to `UpperBound`. When `cnt_slow` reaches `UpperBound`, it either resets or holds based on the value of `repeat`. It also resets to zero when `rst` is high.

### control

**Inputs:**
- `cnt_slow_q`
- `cnt_fast_q`
- `repeat_i`
- `UpperBound_i`

**Output:**
- `control_w`
- `busy_o`

**Description:**
The combinational logic part in the VHDL code generates the signals `control_w` and `busy_o`, which control the behavior of the fast and slow counters. The `control_w(1)` signal enables the slow counter when the fast counter equals the slow counter, while `control_w(0)` determines whether the fast counter continues or resets based on the state of both counters, the upper bound, and the `repeat_i` signal. The `busy_o` signal indicates whether the system is active, being low only when both counters are equal, the slow counter has reached the upper bound, and `repeat_i` is off.


## Package (`aux_package.vhd`)

This file contains all components needed for this lab. No additional components are required.

