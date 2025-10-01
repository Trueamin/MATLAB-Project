% Points given
x = [0, 1/6, 1/2];
y = [sin(pi * x(1)), sin(pi * x(2)), sin(pi * x(3))];

% Calculate the value at x = 1/3
X = 1/3;
P_X = lagrange_interpolation(x, y, X);

% Result
disp(['P(1/3) = ', num2str(P_X)]);

% Lagrange function
function P = lagrange_interpolation(x, y, X)
    n = length(x);
    P = 0;
    for i = 1:n
        L = 1;
        for j = 1:n
            if i ~= j
                L = L * (X - x(j)) / (x(i) - x(j));
            end
        end
        P = P + y(i) * L;
    end
end