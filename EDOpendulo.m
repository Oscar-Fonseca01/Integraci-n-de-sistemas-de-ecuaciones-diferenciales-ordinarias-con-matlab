function dxdt = EDOpendulo(t, x)
    
    Ip = 0.0079;
    Mc = 0.7031;
    lp = 0.3302;
    Mp = 0.23;
    F_c = 0; 
    B_eq = 4.3;  
    g = 9.81; 
    B_p = 0.0024;

    % Variables
    PosicionX = x(1);
    dPosicionX = x(2);
    Angulo = x(3);
    dAngulo = x(4);

    denominador = (Mc + Mp)*Ip + Mc*Mp*lp^2 + Mp^2*lp^2*sin(Angulo)^2;

    ddPosicionX = ((Ip + Mp*lp^2)*F_c + Mp^2*lp^2*g*cos(Angulo)*sin(Angulo) ...
            - (Ip + Mp*lp^2)*B_eq*dPosicionX ...
            - (Ip*Mp*lp - Mp^2*lp^3)*dAngulo^2*sin(Angulo) ...
            - Mp*lp*dAngulo*cos(Angulo)*B_p) / denominador;

    ddAngulo = ((Mc + Mp)*Mp*g*lp*sin(Angulo) ...
               - (Mc + Mp)*B_p*dAngulo ...
               + F_c*Mp*lp*cos(Angulo) ...
               - Mp^2*lp^2*dAngulo^2*sin(Angulo)*cos(Angulo) ...
               - B_eq*Mp*lp*dPosicionX*cos(Angulo)) / denominador;

    % Sistema de primer orden
    dxdt = [dPosicionX; ddPosicionX; dAngulo; ddAngulo];
end