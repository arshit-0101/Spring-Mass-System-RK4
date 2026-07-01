# Spring Mass System Simulation using RK4 (MATLAB)

![MATLAB](https://img.shields.io/badge/MATLAB-R2023+-orange)
![Numerical Methods](https://img.shields.io/badge/Numerical%20Method-RK4-blue)
![Engineering](https://img.shields.io/badge/Application-Chemical%20Engineering-success)

## Overview

This project implements the **Fourth-Order Runge-Kutta (RK4)** numerical integration method to simulate the dynamic behavior of a **nonlinear damped spring-mass system**.

The objective is to numerically solve second-order ordinary differential equations (ODEs) representing different spring-damper systems and compare their responses through displacement, velocity, and phase-space plots.

This project was completed as part of the **CH230: Chemical Engineering Simulation Laboratory** at **Indian Institute of Technology Ropar**.

---

## Problem Statement

The nonlinear governing equation is

\[
m\frac{d^2x}{dt^2}+a\left|\frac{dx}{dt}\right|\frac{dx}{dt}+bx^3=0
\]

where

- **Mass (m)** = 2 kg
- **Air damping coefficient (a)** = 5 N/(m/s)²
- **Nonlinear spring constant (b)** = 8 N/m³

Initial Conditions

- Initial displacement = **0.5 m**
- Initial velocity = **1 m/s**

Simulation Time

- **0 – 8 seconds**

Numerical Method

- **Fourth-Order Runge-Kutta (RK4)**

---

# Cases Simulated

### Case A

- Nonlinear Air Damping
- Cubic Spring

\[
m\ddot{x}+a|\dot{x}|\dot{x}+bx^3=0
\]

---

### Case B

- Linear Damping
- Linear Spring

\[
m\ddot{x}+2\dot{x}+5x=0
\]

---

### Case C

- Linear Damping
- Cubic Spring

\[
m\ddot{x}+2\dot{x}+bx^3=0
\]

---

# Numerical Method

The coupled first-order ODEs were solved using the **Fourth-Order Runge-Kutta (RK4)** algorithm.

For every time step,

- Compute k₁
- Compute k₂
- Compute k₃
- Compute k₄
- Update displacement and velocity

The RK4 method provides significantly higher accuracy than Euler's Method while maintaining computational efficiency.

---

# Technologies Used

- MATLAB
- Fourth Order Runge-Kutta (RK4)
- Numerical Methods
- Ordinary Differential Equations (ODEs)
- Scientific Computing
- Engineering Simulation

---

# Project Structure

```
Spring-Mass-System-RK4
│
├── spring_rk4.m
├── README.md
├── displacement_vs_time.png
├── velocity_vs_time.png
├── phase_plot.png
└── assignment.pdf
```

---

# Results

## 1. Displacement vs Time

The displacement response of all three spring-mass systems is compared below.

<p align="center">
<img src="graph1.png" width="700">
</p>

---

## 2. Velocity vs Time

Comparison of velocity profiles for different damping and spring configurations.

<p align="center">
<img src="graph2.png" width="700">
</p>

---

## 3. Phase Plot (Velocity vs Displacement)

The phase portrait illustrates the stability and dynamic characteristics of the three systems.

<p align="center">
<img src="graph3.png" width="700">
</p>

---

# Key Features

- Implemented Fourth-Order Runge-Kutta (RK4) from scratch
- Solved nonlinear second-order differential equations
- Compared three different spring-damper models
- Generated displacement, velocity, and phase-space plots
- Demonstrated numerical solution of engineering dynamic systems
- Modular MATLAB implementation for easy parameter modification

---

# Learning Outcomes

This project strengthened understanding of

- Numerical Integration
- Runge-Kutta Methods
- Dynamic System Modeling
- Ordinary Differential Equations
- MATLAB Programming
- Engineering Simulation
- Scientific Computing

---

# Future Improvements

- Adaptive Runge-Kutta Solver
- Energy Analysis
- Animation of Spring-Mass Motion
- GUI using MATLAB App Designer
- Parameter Sensitivity Analysis

---

# Author

**Arshit Goyal**

B.Tech Chemical Engineering  
Indian Institute of Technology Ropar

GitHub: https://github.com/arshit-0101

---

## License

This project is intended for academic and educational purposes.