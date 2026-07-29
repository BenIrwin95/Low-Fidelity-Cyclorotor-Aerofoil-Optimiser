function out = obj_function_LE_camberline(xc, yc,blade_pitch_amplitude_deg,R, c, U, U_downwash)
    camberline = cat(2,xc', yc');
    camberline = camberline + repmat([-0.25*c, 0],size(camberline,1),1);
    angle=-blade_pitch_amplitude_deg;
    camberline = ([cosd(angle) -sind(angle);sind(angle) cosd(angle)] * camberline')';
    camberline = camberline + repmat([0, -R],size(camberline,1),1);
    
    % looking at average angle
    N = size(camberline,1);
    N_LE = round(N/4);
    out = 0;
    for i=1:N_LE
        pos = camberline(i,:);
        theta_flow = atan2(pos(2), pos(1))+pi/2;
        flow_vector = [cos(theta_flow), sin(theta_flow)] * (U * norm(pos)/R);
        flow_vector = flow_vector + [0 -U_downwash];
        flow_vector = flow_vector/norm(flow_vector);

        t_hat = camberline(i+1,:)-camberline(i,:);
        t_hat = t_hat/norm(t_hat);
        out = out + acos(dot(flow_vector, t_hat));
    end
    out=out/N_LE;
end