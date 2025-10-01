% Continous-time Signal
t = 0:0.001:1;           % High-resolation time axis continous-like
y = sin(2*pi*5*t);       % Continous sine wave with frequency 5 Hz

% Plot continous signal
figure;
plot(t, y, 'b', 'LineWidth', 1.5); 
title('Continous-time Signal');
xlabel('Time(s)');
ylabel('Amplitude');
grid on;


% Sampling with Fs = 20 Hz
Fs1 = 20;                    % Sampling frequency
Ts1 = 1/Fs1;                 % Sampling period
n1 = 0:Ts1:1;                % Sampling time samples
x1 = sin(2*pi*5*n1);         % Sampling signal

% Sampling with Fs = 10 Hz
figure;
stem(n1, x1, 'filled');
title('Sampled Signal (Fs = 20 Hz)');
xlabel('Time(s)');
ylabel('Amplitude');
grid on;

Fs2 = 10;
Ts2 = 1/Fs2;
n2 = 0:Ts2:1;
x2 = sin(2*pi*5*n2);           

figure;
stem(n2, x2, 'filled');
title('Sampled Signal (Fs = 10 Hz)');
xlabel('Time(s)');
ylabel('Amplitude');
grid on;

% Compare contiouns and sampled on same plot
figure;
plot(t, y, 'b', 'LineWidth', 1.5);  
hold on;                          
stem(n1, x1, 'r', 'filled');
stem(n2, x2, 'g', 'filled');        
title('Comparison of Continous and Sampled Signals');
xlabel('Time(s)');
ylabel('Amplitude');
legend('Continous', 'Fs = 20 Hz', 'Fs = 10 Hz');
grid on;