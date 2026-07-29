function alpha_eff = determineVirtualCamber(problemVar, foil)
alpha_eff = zeros(size(problemVar.t));
for iter=1:problemVar.N
    foil = updateFoil_virtualCamberCalc(foil, problemVar,problemVar.t(iter));
    R_prime=zeros(size(foil.x)); % length of line connecting rotation centre to point eta on chord
    beta=zeros(size(foil.x)); % angle between panels and velocity vector
    for i=1:foil.N
        % point we are evaluating at
        pos = [foil.x(i), foil.y(i)];
        R_prime(i) = norm(pos);
        temp = [0,-1;1,0]*pos'; % rotate anticlockwise to get direction of velocity
        temp=temp/norm(temp);
        signVal = sign(dot(foil.n_hat{i}, temp)); % modifier needed to get sign of beta
        beta(i) = signVal*acos(dot(temp, -foil.t_hat{i})); % get angle between panel an velocity direction
    end
    
    U = problemVar.omega*R_prime;
    Un = U.*sin(beta);
    Uc = U.*cos(beta);

    % effective angle of attack along chord
    alpha_x = atan2(Un, Uc);

    X=zeros(size(foil.x));
    Y=zeros(size(foil.x));
    %d_xc = xc(2)-xc(1);
    %dl = norm([foil.x(2), foil.y(2)]-[foil.x(1), foil.y(1)]);
    for i=2:length(X)
        X(i) = X(i-1) + foil.dl(i-1)*cos(alpha_x(i-1));
        Y(i) = Y(i-1) + foil.dl(i-1)*sin(alpha_x(i-1));
    end
    chord_vector = [X(end), Y(end)];
    virtual_pitch = atan2(-chord_vector(2), chord_vector(1)); % AoA of virtual chordline
    % transform coordinates onto ref frame in-line with virtual chord
    Xp = X.*cos(virtual_pitch) - Y.*sin(virtual_pitch);
    Yp = X.*sin(virtual_pitch) + Y.*cos(virtual_pitch);

    DY_DX = zeros(size(Xp));
    DY_DX(1) = (Yp(2)-Yp(1))/(Xp(2)-Xp(1));
    DY_DX(end) = (Yp(end)-Yp(end-1))/(Xp(end)-Xp(end-1));
    DY_DX(2:end-1) = (Yp(3:end) - Yp(1:end-2)) ./ (Xp(3:end) - Xp(1:end-2));
    % determine integration points
    eta = acos(1-(2*Xp/Xp(end)));
    integrand = DY_DX.*(1-cos(eta));
    alpha0 = (1/pi)*trapz(eta, integrand);
    alpha_eff(iter) = virtual_pitch - alpha0;
end
end