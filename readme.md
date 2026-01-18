# GROUP-BASED UNSIGNED REVERSE CONVERTER FOR MODULI (2 <sup>n</sup>+1, 2<sup>n</sup>, 2<sup>n</sup>-1)


## TABLE OF CONTENTS
- [Overview](#overview)
- [How it works](#how_it_works)
- [Screenshot](#screenshot)
- [Built with](#built_with)
- [Compilation instructions](#compilation_instruction)

## OVERVIEW
RNS processors are made of three main units: A forward conversion unit converts a weighted number to a set of residues by performing a modulo operation using a set of moduli. The next unit of the RNS processor is the arithmetic unit; this unit performs operations similar to decimal addition, multiplication, and subtraction, but on the residues in parallel. The reverse conversion unit of the RNS processor has to convert the values back to the original weighted number N, and this is the most tedious of the operations of the processor

Well known techniques such as the CRT and MRC are not ideal, as they are hardware intensive and slow.

This is an implementation of the group-based unsigned reverse conversion unit which is faster and requires less hardware as compared to the popular techniques

The approach is that during forward conversion, residues might have being adjusted to keep them in the ranges permited by their moduli, making them fall between one of the seven groups, and we reverse the adjustment during reverse conversion to get the weighted number back

## HOW IT WORKS
Residues are computed in the arithmetic units A and B, and the results are then compared against the ranges of the seven distinct groups shown below

- *Group 0* 
    - 0 ≤ R<sub>-1</sub> + R<sub>1</sub> - 2R<sub>0</sub> ≤ 2(2<sup>n</sup>-1)
    - 0 ≤ R<sub>-1</sub> - R<sub>1</sub> ≤ 2(2<sup>n</sup>-1)
- *Group 1*
    - -(2<sup>n</sup>-1) ≤ R <sub>-1</sub> + R<sub>1</sub> - 2R<sub>0</sub> ≤ (2<sup>n</sup>-1)
    - -(2<sup>n</sup>-1) ≤ R</sub>-1 - R<sub>1</sub> < (2<sup>n</sup>-2) or -(2<sup>n</sup>-1) ≤ R<sub>-1</sub> - R<sub>1</sub> ≤ (2<sup>n</sup>-3)
- *Group 2*
    - -2(2<sup>n</sup>-1)  ≤ R <sub>-1</sub> + R<sub>1</sub> - 2R<sub>0</sub> ≤ 0
    - -2<sup>n</sup> ≤ R<sub>-1</sub> - R<sub>1</sub> ≤ 0
- *Group 3*
    - 2<sup>n</sup>+1  ≤ R <sub>-1</sub> + R<sub>1</sub> - 2R<sub>0</sub> ≤ (2<sup>n</sup>+2)+2<sup>n</sup>
    - -2(2<sup>n</sup>-1) ≤ R<sub>-1</sub> - R<sub>1</sub> ≤ 2<sup>n</sup>+3
- *Group 4*
    - 2 ≤ R <sub>-1</sub> + R<sub>1</sub> - 2R<sub>0</sub> ≤ (2<sup>n</sup>-2)+2<sup>n</sup>
    - -2<sup>n</sup> ≤ R<sub>-1</sub> - R<sub>1</sub> ≤ -2
- *Group 5*
    - -2(2<sup>n</sup>-1)  ≤ R <sub>-1</sub> + R<sub>1</sub> - 2R<sub>0</sub> ≤ -2
    - 2 ≤ R<sub>-1</sub> - R<sub>1</sub> ≤ 2<sup>n</sup>-2
- *Group 6*
    - -2(2<sup>n</sup>-1)  ≤ R <sub>-1</sub> + R<sub>1</sub> - 2R<sub>0</sub> ≤ -(2<sup>n</sup>+1)
    - 2-(2<sup>n</sup>-1) ≤ R<sub>-1</sub> - R<sub>1</sub> ≤ 2<sup>n</sup>-2

We then undo the changes once we know the groups residues belong to by adding constants to the results from units A and B to get 2N<sub>2</sub> and 2N<sub>1</sub>, these are also shifted once to the right to give N<sub>2</sub> and N<sub>1</sub>, we the get N by concatenating N<sub>2</sub>, N<sub>1</sub> and N<sub>0</sub> which is same as R<sub>0</sub> together



## SCREENSHOTS
### HARDWARE DESIGN

- Hardware design
![Hardware design](Images/UnsignedReverseConverter.drawio.png)

### SIMULATION RESULTS
- Simulation results
![Simulation results](Images/sim.gif)

### BUILT WITH
    - The whole project was implemented using Verilog, iverilog simulator and the gtkwave waveform viewer

### COMPILATION INSTRUCTION
To run the code, 
- First download this repo
- Then on your system with iverilog and gtkwave installed, run
```
  make
  gtkwave top.vcd
```