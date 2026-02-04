function [xout tout] = RK4(f, t0, x0, T, h)

# How many steps will be taken?
n = floor((T - t0)/h);

# Define the output vectors for t and x
tout = t0:h:(t0 + n*h);
xout = zeros(length(x0), n+1);

# Assign the initial condition x0 into the output vector xout
xout(:, 1) = x0;

# Working variables
t = t0;
x = x0;

# Euler's method until we reach T
for i = 1:n
  x = RK4_step(f, t, x, h);
  xout(:, i+1) = x;
  t = tout(i+1);
end

# Add one more step just in case T wasn't reached (due to round-off errors)
if (t < T)
  h = T - t;
  x = RK4_step(f, t, x, h);
  tout = [tout T];
  xout = [xout x];
end

if (nargout == 0)
  plot(tout, xout, "b")
end

endfunction


function xnew = RK4_step(f, t, x, h)
    k1 = f(t, x);
    k2 = f(t + h/2, x + h/2 * k1);
    k3 = f(t + h/2, x + h/2 * k2);
    k4 = f(t + h, x + h*k3);
  xnew = x + (h/6)*(k1+2*k2+ 2*k3 + k4);
endfunction