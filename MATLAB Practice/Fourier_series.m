k = 1;         
x = linspace(-2*pi, 2*pi, 500); 

f_original = k * sign(x);
f_original(x==0) = 0; 
f_original(x/pi < -1 & x/pi > -2) = k; 
f_original(x/pi < -2) = -k;
f_original(x/pi > 1 & x/pi < 2) = -k;
f_original(x/pi > 2 & x/pi < 3) = k;

f_s1 = zeros(size(x));  
f_s2 = zeros(size(x));  
f_s3 = zeros(size(x));  

Max_terms = 3;  

current_sum = zeros(size(x));
for m = 1:Max_terms
    n = 2*m - 1; 
    b_n = (4*k) / (n*pi);
    
    current_term = b_n * sin(n*x);
    current_sum = current_sum + current_term;
    
    if m == 1
        f_s1 = current_sum;
    elseif m == 2
        f_s2 = current_sum;
    elseif m == 3
        f_s3 = current_sum;
    end
end

figure('Position', [100, 100, 800, 800]);

subplot(4, 1, 1);
plot(x/pi, f_original, 'k:', 'LineWidth', 1, 'DisplayName', 'Original Function');
ylim([-k-0.5, k+0.5]);
title('Original Function f(x)');
xlabel('x / \pi'); ylabel('f(x)'); grid on;

subplot(4, 1, 2);
plot(x/pi, f_s1, 'r', 'LineWidth', 2);
hold on;
plot(x/pi, f_original, 'k:', 'LineWidth', 1);
ylim([-k-0.5, k+0.5]);
title('S1: \sin(x)');
xlabel('x / \pi'); ylabel('S_1(x)'); grid on;

subplot(4, 1, 3);
plot(x/pi, f_s2, 'b', 'LineWidth', 2);
hold on;
plot(x/pi, f_original, 'k:', 'LineWidth', 1);
ylim([-k-0.5, k+0.5]);
title('S2: \sin(x) + \frac{1}{3}\sin(3x)');
xlabel('x / \pi'); ylabel('S_2(x)'); grid on;

subplot(4, 1, 4);
plot(x/pi, f_s3, 'm', 'LineWidth', 2);
hold on;
plot(x/pi, f_original, 'k:', 'LineWidth', 1);
ylim([-k-0.5, k+0.5]);
title('S3: \sin(x) + \frac{1}{3}\sin(3x) + \frac{1}{5}\sin(5x)');
xlabel('x / \pi'); ylabel('S_3(x)'); grid on;

sgtitle(['Fourier Series Approximation of Square Wave with k = ', num2str(k)]);