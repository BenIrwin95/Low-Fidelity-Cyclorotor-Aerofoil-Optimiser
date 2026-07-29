function [alpha_mod, U_local] = single_streamtube(problemVar, Thrust, beta)
downwash = 0.5*sqrt(Thrust/(problemVar.rho*problemVar.L1*problemVar.span));
downwash_radial = downwash*sin(problemVar.psi-beta);
U_local = problemVar.U - downwash*cos(problemVar.psi-beta);
alpha_mod = atan2(downwash_radial,U_local);
end