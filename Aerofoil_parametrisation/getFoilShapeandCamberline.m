function [x,y, yc] = getFoilShapeandCamberline(eta, thk, eta_s_LE, beta_LE, eta_s_TE, beta_TE)

% convert angles into deflection amounts
w_TE = (1 - eta_s_TE) * tan(beta_TE);
w_LE = eta_s_LE * tan(beta_LE);

% determine thickness along chord
yt = NACA00XX_thk(eta,thk);
% camberline for LE and TE camber
[yc_TE, theta_TE] = TE_camberline(eta, eta_s_TE, w_TE);
[yc_LE, theta_LE] = LE_camberline(eta, eta_s_LE, w_LE);
% combine
yc= yc_LE+yc_TE;
theta= theta_LE+theta_TE;

% determine boundary coords
[xu, yu, xl, yl] = thickenCamberline(eta, yc, theta, yt);

% combine and exclude duplicate
x = cat(2, flip(xu), xl(2:end));
y = cat(2, flip(yu), yl(2:end));

end