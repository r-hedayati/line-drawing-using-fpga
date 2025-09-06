# Line Drawing Using FPGA

## Introduction

This document explains the implementation of line drawing algorithms on FPGA hardware. The main focus is on two algorithms: Bresenham's algorithm and the Digital Differential Analyzer (DDA) algorithm. The implementation details, configuration, and results are discussed.

## Algorithms

### Bresenham's Algorithm

Bresenham's algorithm is an efficient method for drawing straight lines on raster displays. It uses integer arithmetic to determine the closest pixel to the theoretical line at each step, minimizing computational complexity.

### DDA Algorithm

The Digital Differential Analyzer (DDA) algorithm is another technique for line drawing. It incrementally plots points along the line by calculating intermediate positions using floating-point arithmetic.

## FPGA Implementation

The algorithms were implemented using VHDL and tested on an FPGA board. The configuration files and VHDL code are provided in the project directory. The implementation includes modules for line drawing, control, multiplexing, and VGA output.

## Results

The output images and waveforms demonstrate the successful implementation of both algorithms. The results show accurate line rendering on the FPGA, with visual comparisons between Bresenham and DDA methods.

## Files and Resources

-   VHDL source code for Bresenham and DDA algorithms
-   Test bench files for simulation
-   Configuration files for FPGA
-   Output images and documentation

## Conclusion

Implementing line drawing algorithms on FPGA provides a practical approach to understanding digital graphics and hardware design. The project showcases the differences between Bresenham and DDA algorithms and their hardware realization.