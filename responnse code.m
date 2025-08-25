                       %response times
y=out.out.Data;
t=out.out.Time;
stepinfo(y,t)

ans(1)
info=stepinfo(y,t);
info(1)
info(2)

                    % steady state error
R1 = 477;                                % Reference for output 1
R2 = 477;                                % Reference for output 2

Ess1 = abs(R1 - y(end,1));               % Steady-state error for signal 1
Ess2 = abs(R2 - y(end,2));               % Steady-state error for signal 2

fprintf('Ess1 = %.4f\nEss2 = %.4f\n', Ess1, Ess2);
 
Ess1_percent = (Ess1 / R1) * 100;
Ess2_percent = (Ess2 / R2) * 100;

fprintf('Ess1 = %.4f%%\nEss2 = %.4f%%\n', Ess1_percent, Ess2_percent);

