x = 0:0.1:10;

y1 = sin(x);
y2 = cos(x);

plot(x, y1, 'b', x, y2, 'r--')
legend('y1', 'y2')

figure
plot(x, y1)

figure
plot(x, y2)