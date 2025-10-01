x = [5, 6, 8, 9];
y = [0.69897, 0.78815, 0.90309, 0.95424];

n = length(x);
div_diff = zeros(n, n);
div_diff(:,1) = y';

for j = 2:n
    for i = 1:n-j+1
        div_diff(i,j) = (div_diff(i+1,j-1) - div_diff(i,j-1)) / (x(i+j-1) - x(i));
    end
end

x_val = 7;
newton_poly = div_diff(1,1);
product_term = 1;

for k = 2:n
    product_term = product_term * (x_val - x(k-1));
    newton_poly = newton_poly + div_diff(1,k) * product_term;
end

fprintf('log7 ≈ %.5f\n', newton_poly);