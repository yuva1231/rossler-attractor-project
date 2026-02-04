# Rössler Attractor: Numerical Methods Analysis

A MATLAB/Octave implementation comparing various numerical integration methods for solving the Rössler system, a set of three non-linear ordinary differential equations that exhibit chaotic behavior.

## What is the Rössler Attractor?

The Rössler attractor is a system of three coupled ordinary differential equations discovered by Otto Rössler in 1976. It's one of the simplest continuous dynamical systems that exhibits chaotic behavior:

```
dx/dt = -y - z
dy/dt = x + ay
dz/dt = b + z(x - c)
```

Where `a`, `b`, and `c` are parameters. In this implementation:
- `a = 0.2`
- `b = 0.2`
- `c = 5.0`

These values produce a characteristic chaotic attractor with a distinctive spiral shape in phase space.

## Project Overview

This project implements and compares **7 different numerical methods** for solving the Rössler system:

1. **Euler's Method** - Basic first-order method
2. **Improved Euler (Heun's Method)** - Second-order predictor-corrector
3. **Implicit Euler** - First-order implicit method (stable for stiff systems)
4. **Improved Implicit Euler** - Implicit predictor-corrector
5. **Runge-Kutta 4th Order (RK4)** - Classic explicit fourth-order method
6. **Runge-Kutta-Fehlberg (RKF45)** - Adaptive 4th/5th order with error control
7. **Dormand-Prince (DP45)** - Adaptive 4th/5th order (used in MATLAB's ode45)

## How to Run

### Prerequisites
- MATLAB R2016a or later, OR
- GNU Octave 4.0 or later

### Quick Start

1. **Run the main driver:**
   ```matlab
   Driver
   ```

2. **Or plot with a specific method:**
   ```matlab
   plotWith("DP45", 0, 1000)
   ```

### Using Individual Methods

**Fixed step-size methods:**
```matlab
% Euler's method
[xout tout] = Euler(@Rossler, 0, [0; -0.5; 0.5], 100, 0.01);

% RK4
[xout tout] = RK4(@Rossler, 0, [0; -0.5; 0.5], 100, 0.01);
```

**Adaptive methods:**
```matlab
% RKF45
tolmin = 1e-10;
tolmax = 1e-8;
hmin = 1e-4;
hmax = 1e-1;
[xout tout flag] = RKF45(@Rossler, 0, [0; -0.5; 0.5], 100, tolmin, tolmax, hmin, hmax);

% DP45
[xout tout flag] = DP45(@Rossler, 0, [0; -0.5; 0.5], 100, tolmin, tolmax, hmin, hmax);
```
