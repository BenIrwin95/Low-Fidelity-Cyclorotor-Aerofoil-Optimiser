clear
close all
addpath(genpath('.'))
%%
problemVar.L1 = 150 * 1e-3;
problemVar.L2 = 17.21 * 1e-3;
problemVar.L3 = 151.01 * 1e-3;
problemVar.L4 = 24.5 * 1e-3;

problemVar.Nb = 4;

problemVar.c=0.08;
problemVar.span=0.2;
problemVar.xp=0.25;

problemVar.rho=1000;

problemVar.RPM = 24;

problemVar.blade_pitch_amplitude_deg = 45;

opt = optimise_setup(problemVar);
disp(opt)
%%
xc=linspace(0,1,200);
eta_s_LE=opt(1);
beta_LE = opt(2);
eta_s_TE=opt(3);
beta_TE = opt(4);
[xb,yb, yc] = getFoilShapeandCamberline(xc, 0.15, eta_s_LE, beta_LE, eta_s_TE, beta_TE);
figure
hold on
plot(xc,yc)
plot(xb,yb)
hold off
axis equal
vars=opt;
save("./outputs/baseline_case.mat", 'vars', 'xc', 'yc', 'xb', 'yb')