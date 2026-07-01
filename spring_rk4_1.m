function spring_rk4_1(m,a,b,x0,v0,h,tf)

t0 = 0;
t = t0:h:tf;
N = length(t);

xA = zeros(1,N); 
vA = zeros(1,N);
xB = zeros(1,N); 
vB = zeros(1,N);
xC = zeros(1,N); 
vC = zeros(1,N);

xA(1)=x0; 
vA(1)=v0;
xB(1)=x0; 
vB(1)=v0;
xC(1)=x0; 
vC(1)=v0;

for i = 2:N

    % Case A 
    k1x = vA(i-1);
    k1v = (-a*abs(vA(i-1))*vA(i-1) - b*(xA(i-1)^3)) / m;

    xx = xA(i-1) + (h/2)*k1x;
    vv = vA(i-1) + (h/2)*k1v;
    k2x = vv;
    k2v = (-a*abs(vv)*vv - b*(xx^3)) / m;

    xx = xA(i-1) + (h/2)*k2x;
    vv = vA(i-1) + (h/2)*k2v;
    k3x = vv;
    k3v = (-a*abs(vv)*vv - b*(xx^3)) / m;

    xx = xA(i-1) + h*k3x;
    vv = vA(i-1) + h*k3v;
    k4x = vv;
    k4v = (-a*abs(vv)*vv - b*(xx^3)) / m;

    xA(i) = xA(i-1) + (h/6)*(k1x + 2*k2x + 2*k3x + k4x);
    vA(i) = vA(i-1) + (h/6)*(k1v + 2*k2v + 2*k3v + k4v);


    % Case B
    aL = 2;
    bL = 5;

    k1x = vB(i-1);
    k1v = (-aL*vB(i-1) - bL*xB(i-1)) / m;

    xx = xB(i-1) + (h/2)*k1x;
    vv = vB(i-1) + (h/2)*k1v;
    k2x = vv;
    k2v = (-aL*vv - bL*xx) / m;

    xx = xB(i-1) + (h/2)*k2x;
    vv = vB(i-1) + (h/2)*k2v;
    k3x = vv;
    k3v = (-aL*vv - bL*xx) / m;

    xx = xB(i-1) + h*k3x;
    vv = vB(i-1) + h*k3v;
    k4x = vv;
    k4v = (-aL*vv - bL*xx) / m;

    xB(i) = xB(i-1) + (h/6)*(k1x+2*k2x+2*k3x+k4x);
    vB(i) = vB(i-1) + (h/6)*(k1v+2*k2v+2*k3v+k4v);

    % Case C
    aC = 2;
    bC = b;

    k1x = vC(i-1);
    k1v = (-aC*vC(i-1) - bC*(xC(i-1)^3)) / m;

    xx = xC(i-1) + (h/2)*k1x;
    vv = vC(i-1) + (h/2)*k1v;
    k2x = vv;
    k2v = (-aC*vv - bC*(xx^3)) / m;

    xx = xC(i-1) + (h/2)*k2x;
    vv = vC(i-1) + (h/2)*k2v;
    k3x = vv;
    k3v = (-aC*vv - bC*(xx^3)) / m;

    xx = xC(i-1) + h*k3x;
    vv = vC(i-1) + h*k3v;
    k4x = vv;
    k4v = (-aC*vv - bC*(xx^3)) / m;

    xC(i) = xC(i-1) + (h/6)*(k1x+2*k2x+2*k3x+k4x);
    vC(i) = vC(i-1) + (h/6)*(k1v+2*k2v+2*k3v+k4v);

end

% graph1 
figure;
plot(t,xA,'r','LineWidth',2); 
hold on;
plot(t,xB,'b','LineWidth',2);
plot(t,xC,'g','LineWidth',2);
grid on;
xlabel('time'); ylabel('x(t)');
title('Displacement vs Time');

% graph2
figure;
plot(t,vA,'r','LineWidth',2); 
hold on;
plot(t,vB,'b','LineWidth',2);
plot(t,vC,'g','LineWidth',2);
grid on;
xlabel('time'); ylabel('v(t)');
title('Velocity vs Time');

% graph3 
figure;
plot(xA,vA,'r','LineWidth',2); 
hold on;
plot(xB,vB,'b','LineWidth',2);
plot(xC,vC,'g','LineWidth',2);
grid on;
xlabel('x'); ylabel('v');
title('Phase Plot  (v vs x)');

end
