% Script para simular
x0    = [0; 0; deg2rad(1); 0];   % [PosicionX, dPosicionX, Angulo, dAngulo]
tspan = [0 10];

[t, x] = ode45(@EDOpendulo, tspan, x0);
figure;
subplot(2,1,1); plot(t, x(:,1)); grid on; ylabel('x_c (m)');
subplot(2,1,2); plot(t, deg2rad(x(:,3))); grid on; ylabel('\alpha (deg)'); xlabel('t (s)');