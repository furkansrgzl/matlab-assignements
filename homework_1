h = input('Enter a height (m): ');
g = 9.8;
x = 0.5;
n = sqrt(2*h/g);
t = linspace(0, n, 200);
v = g * t;
h2 = h - 0.5 * g * t.^2;


figure;
for tt = 0:0.1:n
    h1 = h - 0.5 * g * tt^2;
    plot(x, h1, 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 12);
    xlim([0 1]);
    ylim([0 h]);
    grid on;
    pause(0.05);
end


figure;
plot(t, v, 'r-', 'LineWidth', 2);
xlabel('Time (s)');
ylabel('Velocity (m/s)');
title('Velocity vs Time for Free Fall');
grid on;
xlim([0 n]);
ylim([0 max(v)]);


figure;
plot(t, h2, 'b-', 'LineWidth', 2);
xlabel('Time (s)');
ylabel('Height (m)');
title('Position vs Time for Free Fall');
grid on;
xlim([0 n]);
ylim([0 h]);
