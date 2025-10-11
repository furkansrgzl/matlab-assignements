clc;
clear;
close all;

g = 9.81; 
name1 = input('Name of the 1st object: ','s');
name2 = input('Name of the 2nd object: ','s');
h = input('Initial height (m): ');
m1 = input([name1 ' mass (kg): ']);
m2 = input([name2 ' mass (kg): ']);
c1 = 0.8;
c2 = 1.2;
t = linspace(0, 5, 200);

y_no = @(t) h - 0.5 * g * t.^2;
v_no = @(t) g * t;

v_air = @(t,m,c) (m*g/c) * (1 - exp(-c*t/m));
y_air = @(t,m,c) h - (m*g/c)*(t - (m/c)*(1 - exp(-c*t/m)));

Vt1 = m1*g/c1;
Vt2 = m2*g/c2;

figure('Position',[100 100 1000 700]);
tiledlayout(2,2,"TileSpacing","compact");


nexttile;
hold on; grid on;
title('Free Fall with Air Resistance');
xlabel('X (m)'); ylabel('Height (m)');
axis([-1 1 0 h]);
ball1_air = plot(-0.2,h,'ro','MarkerFaceColor','r','MarkerSize',12);
ball2_air = plot(0.2,h,'bo','MarkerFaceColor','b','MarkerSize',12);


nexttile;
hold on; grid on;
title('Free Fall without Air Resistance');
xlabel('X (m)'); ylabel('Height (m)');
axis([-1 1 0 h]);
ball1_no = plot(-0.2,h,'ro','MarkerFaceColor','r','MarkerSize',12);
ball2_no = plot(0.2,h,'bo','MarkerFaceColor','b','MarkerSize',12);


nexttile;
hold on; grid on;
title('Velocity - Time');
xlabel('Time (s)'); ylabel('Velocity (m/s)');
plot(t, v_no(t), 'r', 'LineWidth',1.2);
plot(t, v_air(t,m1,c1), 'r--', 'LineWidth',1.2);
plot(t, v_no(t), 'b', 'LineWidth',1.2);
plot(t, v_air(t,m2,c2), 'b--', 'LineWidth',1.2);
yline(Vt1,'r:','Vt1','LineWidth',1.2);
yline(Vt2,'b:','Vt2','LineWidth',1.2);
legend([name1 ' no air resistance'], [name1 ' with air'], ...
       [name2 ' no air resistance'], [name2 ' with air']);
ylim([0 max(Vt1,Vt2)*1.2]);


nexttile;
hold on; grid on;
title('Position - Time');
xlabel('Time (s)'); ylabel('Height (m)');
plot(t, y_no(t), 'r', 'LineWidth',1.2);
plot(t, y_air(t,m1,c1), 'r--', 'LineWidth',1.2);
plot(t, y_no(t), 'b', 'LineWidth',1.2);
plot(t, y_air(t,m2,c2), 'b--', 'LineWidth',1.2);
legend([name1 ' no air resistance'], [name1 ' with air'], ...
       [name2 ' no air resistance'], [name2 ' with air']);
ylim([0 h]);


dt = t(2) - t(1);   
ti = 0;

y1_air = h; y2_air = h; y1_no = h; y2_no = h;

while (y1_air > 0 || y2_air > 0 || y1_no > 0 || y2_no > 0)
    
    y1_air = max(y_air(ti,m1,c1),0);
    y2_air = max(y_air(ti,m2,c2),0);
    y1_no  = max(y_no(ti),0);
    y2_no  = max(y_no(ti),0);

    set(ball1_air, 'YData', y1_air);
    set(ball2_air, 'YData', y2_air);
    set(ball1_no,  'YData', y1_no);
    set(ball2_no,  'YData', y2_no);

    drawnow;
    pause(0.03);

    ti = ti + dt;
end
