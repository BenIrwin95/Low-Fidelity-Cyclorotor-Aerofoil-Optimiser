function y_t=NACA00XX_thk(eta, thk)
% for a list of eta vals, returns thickness for foil at each location
y_t = (thk/0.2) * (0.2969*sqrt(eta) - 0.1260*eta - 0.3516*eta.^2 + 0.2843*eta.^3 - 0.1015*eta.^4);
end