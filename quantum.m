clear; clc;

duration = input('Measurement duration in seconds: ');

angles = [
    45   22.5
    45  112.5
    135  22.5
    135 112.5
    45   67.5
    45  157.5
    135  67.5
    135 157.5
    0    22.5
    0   112.5
    90   22.5
    90  112.5
    0    67.5
    0   157.5
    90   67.5
    90  157.5
];

labels = {
    'N(45,22.5)'
    'N(45,112.5)'
    'N(135,22.5)'
    'N(135,112.5)'
    'N(45,67.5)'
    'N(45,157.5)'
    'N(135,67.5)'
    'N(135,157.5)'
    'N(0,22.5)'
    'N(0,112.5)'
    'N(90,22.5)'
    'N(90,112.5)'
    'N(0,67.5)'
    'N(0,157.5)'
    'N(90,67.5)'
    'N(90,157.5)'
};

N = zeros(16,1);

for i = 1:16
    fprintf('Set polarizers to alpha = %.1f deg, beta = %.1f deg\n', angles(i,1), angles(i,2));
    N(i) = input(['Enter coincidences for ' labels{i} ': ']);
end

E1 = @(x) (x(9)  + x(12) - x(10) - x(11)) / (x(9)  + x(12) + x(10) + x(11));
E2 = @(x) (x(13) + x(16) - x(14) - x(15)) / (x(13) + x(16) + x(14) + x(15));
E3 = @(x) (x(1)  + x(4)  - x(2)  - x(3))  / (x(1)  + x(4)  + x(2)  + x(3));
E4 = @(x) (x(5)  + x(8)  - x(6)  - x(7))  / (x(5)  + x(8)  + x(6)  + x(7));

Sfun = @(x) E1(x) - E2(x) + E3(x) + E4(x);

E_0_22_5   = E1(N);
E_0_67_5   = E2(N);
E_45_22_5  = E3(N);
E_45_67_5  = E4(N);
S = Sfun(N);

dS = zeros(16,1);
hbase = 1e-6;

for i = 1:16
    h = hbase * max(1, abs(N(i)));
    Np = N;
    Nm = N;
    Np(i) = Np(i) + h;
    Nm(i) = max(Nm(i) - h, eps);
    dS(i) = (Sfun(Np) - Sfun(Nm)) / (Np(i) - Nm(i));
end

sigmaS = sqrt(sum((dS.^2) .* N));

results = table((1:16).', angles(:,1), angles(:,2), N, ...
    'VariableNames', {'Index','Alpha_deg','Beta_deg','Coincidences'});

disp(results)
fprintf('\nMeasurement duration: %.2f s\n', duration);
fprintf('E(0,22.5)   = %.6f\n', E_0_22_5);
fprintf('E(0,67.5)   = %.6f\n', E_0_67_5);
fprintf('E(45,22.5)  = %.6f\n', E_45_22_5);
fprintf('E(45,67.5)  = %.6f\n', E_45_67_5);
fprintf('S           = %.6f\n', S);
fprintf('sigma_S     = %.6f\n', sigmaS);
fprintf('S ± sigma_S = %.6f ± %.6f\n', S, sigmaS);

if S > 2
    fprintf('Bell inequality violated.\n');
else
    fprintf('No Bell inequality violation.\n');
end
