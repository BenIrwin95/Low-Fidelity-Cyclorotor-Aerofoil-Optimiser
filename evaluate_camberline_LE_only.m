function out = evaluate_camberline_LE_only(problemVar, xc, yc,blade_pitch_amplitude_deg)
%% derive a few setup quantities
problemVar.omega = problemVar.RPM * (2*pi/60);
problemVar.T = 2*pi/problemVar.omega;
problemVar.U = problemVar.omega * problemVar.L1;


problemVar.N=500;
problemVar.psi = linspace(0,2*pi,problemVar.N);
problemVar.t = linspace(0,problemVar.T,problemVar.N);
problemVar.dt = problemVar.t(2) - problemVar.t(1);
problemVar.t_T = problemVar.t/problemVar.T;

problemVar.theta = theta(problemVar.psi+pi, 0, problemVar);
problemVar.theta_dot = gradient(problemVar.theta, problemVar.dt);

%% foil definition
foil=struct;
foil.c = problemVar.c;
foil.N=length(xc)-1;
foil.xc = xc*foil.c;
foil.yc = yc*foil.c;
foil.dl = zeros(1,foil.N);
for i=1:foil.N
    p1 = [foil.xc(i),foil.yc(i)];
    p2 = [foil.xc(i+1),foil.yc(i+1)];
    foil.dl(i) = norm(p2-p1);
end


%% adjust kinematics for foil shape
problemVar.alpha = determineVirtualCamber(problemVar,foil);
problemVar.alpha_qs = problemVar.alpha + problemVar.c*(0.75-problemVar.xp)*problemVar.theta_dot;
%% SST
alpha_mod = zeros(size(problemVar.alpha));
U_local = ones(size(problemVar.alpha)) * problemVar.U;
for i=1:200
    alpha = problemVar.alpha_qs + alpha_mod;
    Cn = (2*pi)*alpha;
    Cs = zeros(size(alpha));
    Cl = Cn.*cos(problemVar.theta) + Cs.*sin(problemVar.theta);
    Cd = Cn.*sin(problemVar.theta) - Cs.*cos(problemVar.theta);
    qS = 0.5*problemVar.rho*U_local.^2 * (problemVar.c*problemVar.span);

    problemVar.Fy = (-Cl.*qS.*sin(problemVar.psi) + Cd.*qS.*cos(problemVar.psi)) * problemVar.Nb;
    problemVar.Fx = (Cl.*qS.*cos(problemVar.psi) + Cd.*qS.*sin(problemVar.psi)) * problemVar.Nb;
    problemVar.Torque = Cd.*qS*problemVar.L1 * problemVar.Nb;
    problemVar.Thrust = sqrt(mean(problemVar.Fx)^2 + mean(problemVar.Fy)^2);
    beta = atan2(mean(problemVar.Fx),mean(problemVar.Fy));
    [temp1,temp2] = single_streamtube(problemVar,problemVar.Thrust,beta);
    relax=0.25;
    alpha_mod = alpha_mod + relax*(temp1 - alpha_mod);
    U_local = U_local + relax*(temp2 - U_local);
end
U_downwash = 0.5*sqrt(problemVar.Thrust/(problemVar.rho*problemVar.L1*problemVar.span));
%% now analyze the angles when the blade is at max angle
% blade_pitch_amplitude_deg = 45;
obj_LE = obj_function_LE_camberline(foil.xc, foil.yc,blade_pitch_amplitude_deg,problemVar.L1, problemVar.c, problemVar.U, U_downwash);
%obj_TE = obj_function_TE_camberline(foil.xc, foil.yc,blade_pitch_amplitude_deg,problemVar.L1, problemVar.c, problemVar.U, U_downwash);


%out = norm([obj_LE, obj_TE]);
out = obj_LE;

end