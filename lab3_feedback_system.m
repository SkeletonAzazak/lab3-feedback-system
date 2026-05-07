clc;
clear;
close all;

% Передавальна функція прямого зв’язку
num1 = [3 1 2];
den1 = [8 6 3 1];

Wp = tf(num1, den1);

% Передавальна функція зворотного зв’язку
k = 1;
Wz = tf([1], [20 0]);

H = k + Wz;

% Замкнена система
Wclosed = feedback(Wp, H);

disp('Передавальна функція замкненої системи:');
Wclosed

% Перехідна характеристика
figure;
step(Wclosed);
grid on;
title('Перехідна характеристика системи');

% Частотні характеристики
figure;
nyquist(Wclosed);
grid on;
title('АФЧХ системи');

figure;
bode(Wclosed);
grid on;
title('Частотні характеристики системи');