t = 0:0.01:2*pi;             %time vector
y = square(2*pi*1*t);        %Square wave with frequency l Hz
stem(t, y)

title('Square Wave')
xlabel('t')
ylabel('Square(t)')
grid on 