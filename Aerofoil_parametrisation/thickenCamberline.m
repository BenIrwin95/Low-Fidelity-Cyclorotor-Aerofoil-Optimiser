function [xu, yu, xl, yl] = thickenCamberline(eta, yc, theta, yt)
xu = eta - yt.*sin(theta);
xl = eta + yt.*sin(theta);
yu = yc + yt.*cos(theta);
yl = yc - yt.*cos(theta);
end