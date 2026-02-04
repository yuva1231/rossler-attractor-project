function y = Rossler(t, x)

    % Constant parameters
    a = .2;
    b = .2;
    c = 5;

    % Output vector
    y = [
        -x(2) - x(3);
        x(1) + a.*x(2);
        b + x(3).*(x(1) - c)
    ];

endfunction
