clear; clc; close all;

k = 167;
h = 33;
D = 0.0075;
L = 0.074;
Tb_C = 75;
Tinf_C = 20;

Tb = Tb_C + 273.15;
Tinf = Tinf_C + 273.15;

Ac = pi * D^2 / 4;
P = pi * D;
m = sqrt((h * P) / (k * Ac));

T_L_analit = Tinf + (Tb - Tinf) / cosh(m * L);
T_L_C = T_L_analit - 273.15;
Q_analit = sqrt(h * P * k * Ac) * (Tb - Tinf) * tanh(m * L);

x_fine = linspace(0, L, 400);
x_fine_mm = x_fine * 1000;
T_fine_C = Tinf_C + (Tb_C - Tinf_C) * cosh(m * (L - x_fine)) ./ cosh(m * L);

col_navy = [0, 0.18, 0.38];
col_red = [0.65, 0, 0];
col_cyan = [0, 0.6, 0.85];
col_orange = [0.8, 0.35, 0];
col_green = [0, 0.45, 0.15];

figure(1);
plot(x_fine_mm, T_fine_C, '-', 'Color', col_navy, 'LineWidth', 1.8);
hold on;
plot([0, 80], [Tb_C, Tb_C], '--', 'Color', col_red, 'LineWidth', 1.3);
plot([0, 80], [Tinf_C, Tinf_C], '--', 'Color', col_cyan, 'LineWidth', 1.3);
plot(L * 1000, T_L_C, 'ko', 'MarkerFaceColor', 'k', 'MarkerSize', 6, 'HandleVisibility', 'off');
text(L * 1000 - 2, T_L_C + 3.5, sprintf('$T(L) = %.1f\\ ^\\circ\\mathrm{C}$', T_L_C), ...
    'Interpreter', 'latex', 'FontSize', 11, 'HorizontalAlignment', 'right');
plot([77, 77], [Tinf_C + 0.8, Tb_C - 0.8], '-', 'Color', [0.45, 0.45, 0.45], 'LineWidth', 1, 'HandleVisibility', 'off');
plot(77, Tb_C - 0.8, '^', 'Color', [0.45, 0.45, 0.45], 'MarkerFaceColor', [0.45, 0.45, 0.45], 'MarkerSize', 4, 'HandleVisibility', 'off');
plot(77, Tinf_C + 0.8, 'v', 'Color', [0.45, 0.45, 0.45], 'MarkerFaceColor', [0.45, 0.45, 0.45], 'MarkerSize', 4, 'HandleVisibility', 'off');
text(78, (Tb_C + Tinf_C) / 2, '$\theta_b$', 'Interpreter', 'latex', 'FontSize', 11, 'Color', [0.35, 0.35, 0.35]);
grid on;
box on;
xlim([0, 80]);
ylim([15, 85]);
xlabel('$x\ [\mathrm{mm}]$', 'Interpreter', 'latex', 'FontSize', 12);
ylabel('$T\ [^\circ\mathrm{C}]$', 'Interpreter', 'latex', 'FontSize', 12);
legend({'$T(x)$ analiti\v{c}ki', '$T_b$', '$T_\infty$'}, 'Interpreter', 'latex', 'Location', 'southwest', 'FontSize', 10);

N4 = 4;
dx4 = L / N4;
c4 = m^2 * dx4^2;
A4 = diag((2 + c4) * ones(N4, 1)) + diag(-ones(N4 - 1, 1), 1) + diag(-ones(N4 - 1, 1), -1);
A4(N4, N4 - 1) = -2;
d4 = c4 * Tinf * ones(N4, 1);
d4(1) = Tb + c4 * Tinf;
T4_vec = A4 \ d4;

x4_mm = (0:N4) * dx4 * 1000;
T4_all_C = [Tb; T4_vec] - 273.15;

figure(2);
plot(x_fine_mm, T_fine_C, '-', 'Color', col_navy, 'LineWidth', 1.8);
hold on;
plot(x4_mm, T4_all_C, 's', 'Color', col_orange, 'MarkerFaceColor', col_orange, 'MarkerSize', 7);
grid on;
box on;
xlim([0, 78]);
ylim([59, 77]);
xlabel('$x\ [\mathrm{mm}]$', 'Interpreter', 'latex', 'FontSize', 12);
ylabel('$T\ [^\circ\mathrm{C}]$', 'Interpreter', 'latex', 'FontSize', 12);
legend({'analiti\v{c}ko re\v{s}enje', 'MKR $N = 4$'}, 'Interpreter', 'latex', 'Location', 'northeast', 'FontSize', 10);

x_zoom = linspace(0, 0.040, 200);
x_zoom_mm = x_zoom * 1000;
T_zoom_C = Tinf_C + (Tb_C - Tinf_C) * cosh(m * (L - x_zoom)) ./ cosh(m * L);

x_tan = linspace(0, 0.020, 50);
x_tan_mm = x_tan * 1000;

dTdx_exact = -m * (Tb_C - Tinf_C) * tanh(m * L);
dTdx_Q1 = (T4_all_C(2) - T4_all_C(1)) / dx4;
dTdx_Q2 = (-3 * T4_all_C(1) + 4 * T4_all_C(2) - T4_all_C(3)) / (2 * dx4);

y_exact_tan = Tb_C + dTdx_exact * x_tan;
y_Q1_tan = Tb_C + dTdx_Q1 * x_tan;
y_Q2_tan = Tb_C + dTdx_Q2 * x_tan;

figure(3);
plot(x_zoom_mm, T_zoom_C, '-', 'Color', col_navy, 'LineWidth', 1.8);
hold on;
plot(x_tan_mm, y_exact_tan, '-k', 'LineWidth', 1.1);
plot(x_tan_mm, y_Q1_tan, '--', 'Color', col_orange, 'LineWidth', 1.3);
plot(x_tan_mm, y_Q2_tan, '-.', 'Color', col_green, 'LineWidth', 1.3);
plot(x4_mm(1:3), T4_all_C(1:3), 's', 'Color', col_orange, 'MarkerFaceColor', col_orange, 'MarkerSize', 7, 'HandleVisibility', 'off');
text(x4_mm(1) + 0.6, T4_all_C(1) + 0.4, '$T_0$', 'Interpreter', 'latex', 'FontSize', 11);
text(x4_mm(2) + 0.6, T4_all_C(2) + 0.2, '$T_1$', 'Interpreter', 'latex', 'FontSize', 11);
text(x4_mm(3) + 0.6, T4_all_C(3) + 0.2, '$T_2$', 'Interpreter', 'latex', 'FontSize', 11);
grid on;
box on;
xlim([0, 40]);
ylim([63, 77]);
xlabel('$x\ [\mathrm{mm}]$', 'Interpreter', 'latex', 'FontSize', 12);
ylabel('$T\ [^\circ\mathrm{C}]$', 'Interpreter', 'latex', 'FontSize', 12);
legend({'ta\v{c}no $T(x)$', 'ta\v{c}an nagib u korenu', 'razlika unapred ($Q_1$)', 'formula reda 2 ($Q_2$)'}, ...
    'Interpreter', 'latex', 'Location', 'northeast', 'FontSize', 10);

N_vals = [4, 8, 16, 32, 64];
n_cases = length(N_vals);
dx_vals = zeros(1, n_cases);
err_T = zeros(1, n_cases);
err_Q1_pct = zeros(1, n_cases);
err_Q2_pct = zeros(1, n_cases);

fprintf('Analiticko resenje: T(L) = %.4f [C] | Q = %.4f [W]\n\n', T_L_C, Q_analit);
fprintf('%4s | %8s | %10s | %15s | %10s | %14s | %10s | %14s\n', ...
    'N', 'dx [mm]', 'T_N [C]', '|T_N-T(L)| [C]', 'Q1 [W]', 'greska Q1 [%]', 'Q2 [W]', 'greska Q2 [%]');
fprintf('----------------------------------------------------------------------------------------------------------\n');

for idx = 1:n_cases
    N = N_vals(idx);
    dx = L / N;
    dx_vals(idx) = dx;
    c = m^2 * dx^2;

    A = diag((2 + c) * ones(N, 1)) + diag(-ones(N - 1, 1), 1) + diag(-ones(N - 1, 1), -1);
    A(N, N - 1) = -2;

    d = c * Tinf * ones(N, 1);
    d(1) = Tb + c * Tinf;

    T = A \ d;

    T_N_C = T(N) - 273.15;
    Q1 = k * Ac * (Tb - T(1)) / dx;
    Q2 = k * Ac * (3 * Tb - 4 * T(1) + T(2)) / (2 * dx);

    err_T(idx) = abs(T(N) - T_L_analit);
    err_Q1_pct(idx) = abs(Q1 - Q_analit) / Q_analit * 100;
    err_Q2_pct(idx) = abs(Q2 - Q_analit) / Q_analit * 100;

    fprintf('%4d | %8.3f | %10.4f | %15.4e | %10.4f | %14.4f | %10.4f | %14.4f\n', ...
        N, dx * 1000, T_N_C, err_T(idx), Q1, err_Q1_pct(idx), Q2, err_Q2_pct(idx));
end

p_T = log2(err_T(end - 1) / err_T(end));
p_Q1 = log2(err_Q1_pct(end - 1) / err_Q1_pct(end));
p_Q2 = log2(err_Q2_pct(end - 1) / err_Q2_pct(end));

fprintf('----------------------------------------------------------------------------------------------------------\n');
fprintf('red tacnosti p (log2(E_32/E_64)): T = %.2f | Q1 = %.2f | Q2 = %.2f\n', p_T, p_Q1, p_Q2);

dx_mm = dx_vals * 1000;

figure(4);
loglog(dx_mm, err_T, '-o', 'Color', col_navy, 'LineWidth', 1.4, 'MarkerSize', 6);
hold on;
loglog(dx_mm, err_Q1_pct, '-s', 'Color', col_orange, 'LineWidth', 1.4, 'MarkerSize', 6);
loglog(dx_mm, err_Q2_pct, '-d', 'Color', col_green, 'LineWidth', 1.4, 'MarkerSize', 6);
grid on;
box on;
xlabel('$\Delta x\ [\mathrm{mm}]$', 'Interpreter', 'latex', 'FontSize', 12);
ylabel('gre\v{s}ka', 'Interpreter', 'latex', 'FontSize', 12);
legend({'$|T_N - T(L)|\ [^\circ\mathrm{C}]$', '$Q_1$ unapred $[\%]$', '$Q_2$ red 2 $[\%]$'}, ...
    'Interpreter', 'latex', 'Location', 'eastoutside', 'FontSize', 10);