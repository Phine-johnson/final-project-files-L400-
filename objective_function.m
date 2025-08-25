function cost = objective_function(params)
    % Extract PI gains
    Kp1 = params(1); Ki1 = params(2);
    Kp2 = params(3); Ki2 = params(4);
    Kp3 = params(5); Ki3 = params(6);

    % Desired performance points
    overshoot = (abs(Kp1 - 1510) + abs(Kp2 - 10300) + abs(Kp3 - 9950)) / 3;
    settling_time = (abs(Ki1 - 42) + abs(Ki2 - 26) + abs(Ki3 - 26)) / 3;
    steady_state_error = abs((Kp1 + Kp2 + Kp3) / 3 - 7000);

    % Weighted cost
    cost = 0.6 * overshoot + 0.3 * settling_time + 0.1 * steady_state_error;
end
