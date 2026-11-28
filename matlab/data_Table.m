clear; clc;

N = 2018;
g = 2025;

g = mod(g, 10);
K = 10*N + g;

r7  = mod(K, 7);
r9  = mod(K, 9);
r11 = mod(K, 11);
r13 = mod(K, 13);
r17 = mod(K, 17);
r19 = mod(K, 19);

D     = 4 + 0.5 * r9;
L     = 50 + 6 * r7;
h     = 15 + 2 * r13;
Tb    = 60 + 2.5 * r17;
T_inf = 20;

Tabela_Provodljivosti = table( ...
    (0:10)', ...
    { ...
    'Aluminijum 6061'; ...
    'Aluminijum 2024'; ...
    'Bakar'; ...
    'Mesing'; ...
    'Čelik AISI 1010'; ...
    'Čelik AISI 1040'; ...
    'Magnezijum'; ...
    'Cink'; ...
    'Nikl'; ...
    'Volfram'; ...
    'Gvožđe (čisto)' ...
    }, ...
    [167; 121; 401; 110; 64; 52; 156; 116; 91; 174; 80], ...
    'VariableNames', {'r11', 'Materijal', 'k'} ...
    );

materijal = Tabela_Provodljivosti.Materijal{r11 + 1};
k = Tabela_Provodljivosti.k(r11 + 1);

a     = 1.0 + 0.1 * r9;
b     = 0.8 + 0.1 * r11;
h_res = 1.0 + 0.2 * r7;
Fx    = 2 + 0.5 * r13;
Fy    = 1 + 0.5 * r17;
Fz    = 10 + r19;
A     = 300 + 50 * r7;
E     = 210;

Velicina = {
    'Zadatak 1: rebro za hlađenje';
    'Materijal, k';
    'Prečnik D';
    'Dužina L';
    'Koef. prelaza toplote h';
    'Temperatura korena Tb';
    'Temperatura okoline T_inf';
    'Zadatak 2: prostorna rešetka';
    'Osnova a';
    'Osnova b';
    'Visina h';
    'Sila Fx';
    'Sila Fy';
    'Sila Fz (naniže)';
    'Presek A';
    'Modul elastičnosti E'
    };

Pravilo = {
    '';
    'tabela, red r11';
    '4 + 0,5 r9 [mm]';
    '50 + 6 r7 [mm]';
    '15 + 2 r13 [W/(m^2 K)]';
    '60 + 2,5 r17 [°C]';
    'zadato';
    '';
    '1,0 + 0,1 r9 [m]';
    '0,8 + 0,1 r11 [m]';
    '1,0 + 0,2 r7 [m]';
    '2 + 0,5 r13 [kN]';
    '1 + 0,5 r17 [kN]';
    '10 + r19 [kN]';
    '300 + 50 r7 [mm^2]';
    'zadato'
    };

Zamena = {
    '';
    sprintf('r11 = %d', r11);
    sprintf('4 + 0,5 * %d', r9);
    sprintf('50 + 6 * %d', r7);
    sprintf('15 + 2 * %d', r13);
    sprintf('60 + 2,5 * %d', r17);
    '';
    '';
    sprintf('1,0 + 0,1 * %d', r9);
    sprintf('0,8 + 0,1 * %d', r11);
    sprintf('1,0 + 0,2 * %d', r7);
    sprintf('2 + 0,5 * %d', r13);
    sprintf('1 + 0,5 * %d', r17);
    sprintf('10 + %d', r19);
    sprintf('300 + 50 * %d', r7);
    ''
    };

Vrednost = {
    '';
    sprintf('%s, k = %d W/(m K)', materijal, k);
    strrep(sprintf('%.1f mm', D), '.', ',');
    sprintf('%d mm', L);
    sprintf('%d W/(m^2 K)', h);
    strrep(sprintf('%.1f °C', Tb), '.', ',');
    sprintf('%d °C', T_inf);
    '';
    strrep(sprintf('%.1f m', a), '.', ',');
    strrep(sprintf('%.1f m', b), '.', ',');
    strrep(sprintf('%.1f m', h_res), '.', ',');
    strrep(sprintf('%.1f kN', Fx), '.', ',');
    strrep(sprintf('%.1f kN', Fy), '.', ',');
    sprintf('%d kN', Fz);
    sprintf('%d mm^2', A);
    sprintf('%d GPa', E)
    };

T_izvestaj = table(Velicina, Pravilo, Zamena, Vrednost);

fprintf('Tabela za izveštaj (indeks %d/%d):\n\n', N, 2020 + g);
disp(T_izvestaj)

k_SI     = k;
D_SI     = D * 1e-3;
L_SI     = L * 1e-3;
h_SI     = h;
Tb_SI    = Tb + 273.15;
T_inf_SI = T_inf + 273.15;

T1_SI = table( ...
    Velicina(2:7), ...
    {'k_SI'; 'D_SI'; 'L_SI'; 'h_SI'; 'Tb_SI'; 'T_inf_SI'}, ...
    [k_SI; D_SI; L_SI; h_SI; Tb_SI; T_inf_SI], ...
    {'W/(m K)'; 'm'; 'm'; 'W/(m^2 K)'; 'K'; 'K'}, ...
    'VariableNames', {'Velicina', 'Promenljiva', 'Vrednost_SI', 'Jedinica_SI'});

a_SI     = a;
b_SI     = b;
h_res_SI = h_res;
Fx_SI    = Fx * 1e3;
Fy_SI    = Fy * 1e3;
Fz_SI    = Fz * 1e3;
A_SI     = A * 1e-6;
E_SI     = E * 1e9;

T2_SI = table( ...
    Velicina(9:16), ...
    {'a_SI'; 'b_SI'; 'h_res_SI'; 'Fx_SI'; 'Fy_SI'; 'Fz_SI'; 'A_SI'; 'E_SI'}, ...
    [a_SI; b_SI; h_res_SI; Fx_SI; Fy_SI; Fz_SI; A_SI; E_SI], ...
    {'m'; 'm'; 'm'; 'N'; 'N'; 'N'; 'm^2'; 'Pa'}, ...
    'VariableNames', {'Velicina', 'Promenljiva', 'Vrednost_SI', 'Jedinica_SI'});

fprintf('Zadatak 1: ulazni podaci u SI jedinicama\n\n');
disp(T1_SI)

fprintf('Zadatak 2: ulazni podaci u SI jedinicama\n\n');
disp(T2_SI)