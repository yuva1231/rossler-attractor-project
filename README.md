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


