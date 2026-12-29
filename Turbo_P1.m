% Converted from MATLAB Live Script (Turbo_P1.mlx) to plain .m for readability on GitHub.
% Centrifugal Pump Impeller Theoretical Design
% Based on the project values from the uploaded report
% Unit system: SI

clear; clc; close all;

%% 1) Given design point (from the report)
N_rpm   = 1450;          % rotational speed [rpm]
Q_m3h   = 285;           % flow rate at BEP [m^3/h]
H_m     = 26;            % head [m]
eta_bep = 0.815;         % hydraulic/overall efficiency at BEP [-]
rho     = 997;           % water density [kg/m^3]
g       = 9.81;          % gravity [m/s^2]

% Convert flow rate to m^3/s
Q = Q_m3h/3600;
%% 2) Dimensionless design assumptions / chart read-off values
% These are the values read from the paper's charts / design rules
psi   = 0.45;    % head coefficient
phi   = 0.16;    % meridional flow coefficient at outlet
mu    = 0.73;    % slip factor ratio used in the report
beta2 = 22.5;    % assumed outlet blade angle [deg]

% Inlet design assumptions
R1_over_R2 = 0.62;
Km1 = 0.22;      % inlet meridional velocity coefficient
z = 6;           % number of blades
b_over_D = 0.05; % blade thickness ratio (5%)

e = 3e-3;       % blade thickness at outlet [m] (3 mm, as used in the report)

%% 3) Basic kinematics
omega = 2*pi*N_rpm/60;     % angular speed [rad/s]
Ns = N_rpm*sqrt(Q)/(H_m^(3/4));   % specific speed (metric form)
Omega_s = Ns/52.9;         % non-dimensional specific speed used in the report

U2 = sqrt(g*H_m/psi);      % outlet peripheral speed [m/s]
R2 = U2/omega;             % outlet radius [m]
D2 = 2*R2;                 % outlet diameter [m]

%% 4) Outlet velocity triangle
Cm2 = phi*U2;                          % meridional velocity at outlet [m/s]
Cu2_inf = U2 - Cm2/tand(beta2);        % ideal tangential component [m/s]
Cu2 = mu*Cu2_inf;                      % actual tangential component [m/s]
C2 = sqrt(Cm2^2 + Cu2^2);              % absolute velocity magnitude [m/s]
alpha2 = atand(Cm2/Cu2);               % absolute flow angle [deg]
beta2_check = atand(Cm2/(U2-Cu2));     % relative flow angle [deg]

%% 5) Outlet width and discharge thickness correction
K2 = 1 - (z*e)/(2*pi*R2*sind(beta2));   % blockage/slip area correction
Qprime = 1.05*Q_m3h;                    % corrected flow rate as in the report [m^3/h]
b2 = (Qprime/3600)/(2*pi*R2*K2*Cm2);    % outlet blade width [m]

%% 6) Inlet geometry
R1 = R1_over_R2*R2;                    % inlet radius [m]
D1 = 2*R1;                              % inlet diameter [m]
U1 = R1*omega;                          % inlet peripheral speed [m/s]
Cm1 = Km1*sqrt(2*g*H_m);                % inlet meridional velocity [m/s]
beta1 = atand(Cm1/U1);                 % inlet relative blade angle [deg]
beta1_prime = 25;                       % adopted inlet blade angle [deg]
K1 = 1 - (z*e)/(2*pi*R1*sind(beta1_prime));
b1 = (Qprime/3600)/(2*pi*R1*K1*Cm1);    % inlet blade width [m]

%% 7) Eye diameter estimate
C0 = 0.9*Cm1;                           % mean inlet eye velocity [m/s]
D0 = sqrt((4*Q)/(pi*C0));               % eye diameter [m]

%% 8) Hydraulic power and shaft power
Ph = rho*g*Q*H_m;                       % hydraulic power [W]
Ps = Ph/eta_bep;                        % estimated shaft/input power [W]
Torque = Ps/omega;                      % shaft torque [N.m]

%% 9) Blade passage / wrap angle summary
% Simple geometric estimate for blade wrap angle, used as a design indicator
wrap_angle = 115;  % adopted from the report's CFturbo setup [deg]

%% 10) Display results
fprintf('================ CENTRIFUGAL PUMP THEORETICAL DESIGN ================\n');
fprintf('Design point: N = %.0f rpm, Q = %.3f m^3/h, H = %.2f m, eta = %.1f %%\n', N_rpm, Q_m3h, H_m, 100*eta_bep);
fprintf('---------------------------------------------------------------------\n');
fprintf('Specific speed Ns           = %.3f\n', Ns);
fprintf('Non-dimensional Omega_s     = %.4f\n', Omega_s);
fprintf('Outlet speed U2             = %.3f m/s\n', U2);
fprintf('Outlet radius R2            = %.3f m  (%.1f mm)\n', R2, 1000*R2);
fprintf('Outlet diameter D2          = %.3f m  (%.1f mm)\n', D2, 1000*D2);
fprintf('Outlet Cm2                  = %.3f m/s\n', Cm2);
fprintf('Outlet Cu2 (actual)         = %.3f m/s\n', Cu2);
fprintf('Outlet |C2|                 = %.3f m/s\n', C2);
fprintf('Outlet alpha2               = %.2f deg\n', alpha2);
fprintf('Outlet beta2 (check)        = %.2f deg\n', beta2_check);
fprintf('Outlet width b2             = %.3f m  (%.2f mm)\n', b2, 1000*b2);
fprintf('Inlet radius R1             = %.3f m  (%.1f mm)\n', R1, 1000*R1);
fprintf('Inlet diameter D1           = %.3f m  (%.1f mm)\n', D1, 1000*D1);
fprintf('Inlet U1                    = %.3f m/s\n', U1);
fprintf('Inlet Cm1                   = %.3f m/s\n', Cm1);
fprintf('Inlet beta1                 = %.2f deg\n', beta1);
fprintf('Inlet width b1              = %.3f m  (%.2f mm)\n', b1, 1000*b1);
fprintf('Eye diameter D0             = %.3f m  (%.2f mm)\n', D0, 1000*D0);
fprintf('Hydraulic power Ph          = %.2f kW\n', Ph/1000);
fprintf('Estimated shaft power Ps    = %.2f kW\n', Ps/1000);
fprintf('Estimated torque            = %.2f N.m\n', Torque);
fprintf('Blade count z               = %d\n', z);
fprintf('Adopted wrap angle          = %.1f deg\n', wrap_angle);
fprintf('=====================================================================\n');
