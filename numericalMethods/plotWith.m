function plotWith(method, t0, T, h)

  set(0, "defaulttextfontsize", 30)  % title
  set(0, "defaultaxesfontsize", 23)  % axes labels
  tolmin = 10^(-10);
  tolmax = 10^(-8);
  hmin = 10^(-4);
  hmax = 10^(-1);

  figNum = 0;
  endTime = 0;

  if(strcmp(method, "Euler") == 1);
    disp("Euler")
    tic();
    [xout tout] = Euler(@Rossler, t0, [0; -1/2; 1/2], T, h);
    endTime = toc();
    figNum = 10;

  elseif(strcmp(method, "EulerImproved") == 1);
    disp("EulerImproved")
    tic();
    [xout tout] = EulerImproved(@Rossler, t0, [0; -1/2; 1/2], T, h);
    endTime = toc();
    figNum = 20;

  elseif(strcmp(method, "EulerImplicit") == 1);
    disp("EulerImplicit")
    tic();
    [xout tout] = EulerImplicit(@Rossler, t0, [0; -1/2; 1/2], T, h);
    endTime = toc();
    figNum = 30;

  elseif(strcmp(method, "EulerImprovedImplicit") == 1);
    disp("EulerImproved")
    tic();
    [xout tout] = EulerImprovedImplicit(@Rossler, t0, [0; -1/2; 1/2], T, h);
    endTime = toc();
    figNum = 40;

  elseif(strcmp(method, "RK4") == 1);
    disp("rk4")
    tic();
    [xout tout] = RK4(@Rossler, t0, [0; -1/2; 1/2], T, h);
    endTime = toc();
    figNum = 50;

  elseif(strcmp(method, "RKF45") == 1);
    disp("rkf45")
    tic();
    [xout tout flag] = RKF45(@Rossler, t0, [0; -1/2; 1/2], T, tolmin, tolmax, hmin, hmax );
    endTime = toc();
    figNum = 60;

  elseif(strcmp(method, "DP45") == 1);
    disp("dp45")
    tic();
    [xout tout flag] = DP45(@Rossler, t0, [0; -1/2; 1/2], T, tolmin, tolmax, hmin, hmax);
    endTime = toc();
    figNum = 70;

  else
    disp("Error with method inputted, check spelling??")
    return;
  endif

  figure(figNum);


  hold  on
  subplot(1,3,1);
  plot(xout(1,:), xout(2,:))
  axis("square")
  xlabel("x(t)"); ylabel("y(t)");

  subplot(1,3,2);
  plot(xout(1,:), xout(3,:))
  axis("square")
  xlabel("x(t)"); ylabel("z(t)");

  subplot(1,3,3);
  plot(xout(2,:), xout(3,:))
  axis("square")
  xlabel("y(t)"); ylabel("z(t)");
  S  = axes( 'visible', 'off', 'title', 'Projections Onto xy,xz & yz Planes' );
  hold off



  figure(figNum + 1)

  plot3(xout(1,:),xout(2,:),xout(3,:))
  axis("square")
  xlabel("x(t)"); ylabel("y(t)"); zlabel("z(t)");
  title("Solution Plot")

  figure(figNum + 2)

  subplot(3, 1, 1);
  plot(tout, xout(1,:))
  xlabel("t"); ylabel("x(t)");

  subplot(3, 1, 2);
  plot(tout, xout(2,:))
  xlabel("t"); ylabel("y(t)");

  subplot(3, 1, 3);
  plot(tout, xout(3,:))
  xlabel("t"); ylabel("z(t)");

  printf("The number of steps was %d and computation time was %d seconds\n", length(tout)-1, endTime)


endfunction
