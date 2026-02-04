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

### Parameters Explained

- `t0`: Initial time (typically 0)
- `x0`: Initial condition vector `[x(0); y(0); z(0)]` (typically `[0; -0.5; 0.5]`)
- `T`: Final time (simulation duration)
- `h`: Step size (fixed-step methods only)
- `tolmin`/`tolmax`: Error tolerance bounds (adaptive methods)
- `hmin`/`hmax`: Step size bounds (adaptive methods)

## Visualizations

The `plotWith` function generates three types of plots:

1. **Phase Space Projections** - 2D projections onto xy, xz, and yz planes
2. **3D Trajectory** - Full 3D spiral attractor visualization
3. **Time Series** - x(t), y(t), z(t) plotted against time

Each method is assigned specific figure numbers:
- Euler: Figures 10-12
- Improved Euler: Figures 20-22
- Implicit Euler: Figures 30-32
- Improved Implicit Euler: Figures 40-42
- RK4: Figures 50-52
- RKF45: Figures 60-62
- DP45: Figures 70-72

## Performance Comparison

The code measures and displays:
- **Number of steps** taken to reach time T
- **Computation time** in seconds

Adaptive methods (RKF45, DP45) typically use fewer steps than fixed-step methods while maintaining accuracy through automatic error control.

## Key Insights

**Stability:** Implicit methods are more stable for stiff systems but require solving nonlinear equations at each step (using `fsolve`).

**Efficiency:** Adaptive methods automatically adjust step size based on local error, balancing accuracy and computational cost.

**Accuracy:** Higher-order methods (RK4, RKF45, DP45) capture the chaotic dynamics more accurately than simple Euler methods.

**Chaos:** The Rössler system is sensitive to initial conditions - small changes in `x0` lead to drastically different trajectories over time.

## Customization

### Changing Parameters

Modify the Rössler system parameters in `Rossler.m`:
```matlab
a = .2;
b = .2;
c = 5;
```

Different parameter values produce different attractor behaviors:
- Classic chaotic: `a=0.2, b=0.2, c=5.7`
- Period-doubled: `a=0.1, b=0.1, c=14`

### Adjusting Initial Conditions

Change the initial condition vector in any method call:
```matlab
x0 = [1; 0; 0];  % Different starting point
```

### Time Range

Increase simulation time to see long-term chaotic behavior:
```matlab
plotWith("DP45", 0, 1000)  % Simulate for 1000 time units
```

