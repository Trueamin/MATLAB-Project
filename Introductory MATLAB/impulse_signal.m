n = -10:10;
d = double(n == 0);   %impuls sigal
stem(n, d)

title('Unit Impulse Signal')
xlabel('n')
ylabel('delta[n]')
grid on 