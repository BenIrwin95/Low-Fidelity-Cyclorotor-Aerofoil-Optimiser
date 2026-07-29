function [yc, theta] = LE_camberline(eta, eta_s, w)
% returns camberline for LE cambered foil ending at eta_s and
% deflecting by w
yc = zeros(size(eta));
y_c_prime = zeros(size(eta));
for i=1:length(yc)
    if(eta(i) < eta_s)
        yc(i) = -w/(eta_s^3) * (eta_s - eta(i))^3;
        y_c_prime(i) = 3*w/(eta_s^3) * (eta_s-eta(i))^2;
    end
%     if(eta(i) > eta_s)
%         yc(i) = -w/((1 - eta_s)^3) * (eta(i) - eta_s)^3;
%         y_c_prime(i) = -3*w/((1 - eta_s)^3) * (eta(i) - eta_s)^2;
%     end
end
theta = atan(y_c_prime);
end