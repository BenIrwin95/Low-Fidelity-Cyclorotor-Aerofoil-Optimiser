function opt = optimise_setup(problemVar)

%% correct kinematics to desired value
problemVar.psi=linspace(0,2*pi,200);
f_theta_max = @(x) max(theta_noClass(problemVar.psi, 0, [problemVar.L1, x(1), x(2), problemVar.L4]));
f_theta_min = @(x) min(theta_noClass(problemVar.psi, 0, [problemVar.L1, x(1), x(2), problemVar.L4]));

target_max = deg2rad(problemVar.blade_pitch_amplitude_deg);
target_min = deg2rad(-problemVar.blade_pitch_amplitude_deg);
f_obj = @(x) norm([target_max, target_min] - [f_theta_max(x), f_theta_min(x)]);
x_opt = fmincon(f_obj, [problemVar.L2, problemVar.L3]);
problemVar.L2=x_opt(1);
problemVar.L3=x_opt(2);




%% setup loss function
function out = obj_function(x, problemVar)
xc=linspace(0,1,200);
eta_s_LE=x(1);
beta_LE = x(2);
eta_s_TE=x(3);
beta_TE = x(4);
[~,~, yc] = getFoilShapeandCamberline(xc, 0.15, eta_s_LE, beta_LE, eta_s_TE, beta_TE);
out = evaluate_camberline(problemVar, xc, yc,problemVar.blade_pitch_amplitude_deg);
end
%% define bounds and optimise
lb = [0.1,deg2rad(-30),0.5,deg2rad(-30)];
ub = [0.5,deg2rad(30),0.9,deg2rad(30)];
x0 = 0.5 * (lb+ub);
opt = fmincon(@(x) obj_function(x, problemVar), x0,[],[],[],[],lb,ub);


end