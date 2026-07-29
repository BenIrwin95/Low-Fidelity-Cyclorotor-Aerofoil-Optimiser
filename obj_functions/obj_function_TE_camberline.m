% function out = obj_function_TE_camberline(xc,yc,blade_pitch_amplitude_deg,R, c, U, U_downwash)
%     camberline = cat(2,xc', yc');
%     camberline = camberline + repmat([-0.25*c, 0],size(camberline,1),1);
%     angle=-blade_pitch_amplitude_deg;
%     camberline = ([cosd(angle) -sind(angle);sind(angle) cosd(angle)] * camberline')';
%     camberline = camberline + repmat([0, -R],size(camberline,1),1);
% 
%     N = size(camberline,1);
%     N_TE = round(3*N/4);
%     out = 0;
%     for i=N_TE:N
%         pos = camberline(i,:);
%         theta_flow = atan2(pos(2), pos(1))+pi/2;
%         flow_vector = [cos(theta_flow), sin(theta_flow)] * (U * norm(pos)/R);
%         %flow_vector = flow_vector + [0 -U_downwash];
%         flow_vector = flow_vector/norm(flow_vector);
% 
%         t_hat = camberline(end,:)-camberline(end-1,:);
%         t_hat = t_hat/norm(t_hat);
%         out = out + abs((acos(dot(flow_vector, t_hat)))-pi/2);
%     end
%     out = out/N_TE;
% end


function out = obj_function_TE_camberline(xc,yc,blade_pitch_amplitude_deg,R, c, U, U_downwash)
    camberline = cat(2,xc', yc');
    camberline = camberline + repmat([-0.25*c, 0],size(camberline,1),1);
    angle=-blade_pitch_amplitude_deg;
    camberline = ([cosd(angle) -sind(angle);sind(angle) cosd(angle)] * camberline')';
    camberline = camberline + repmat([0, -R],size(camberline,1),1);

    pos = camberline(end,:);
    theta_flow = atan2(pos(2), pos(1))+pi/2;
    flow_vector = [cos(theta_flow), sin(theta_flow)] * (U * norm(pos)/R);
    %flow_vector = flow_vector + [0 -U_downwash];
    flow_vector = flow_vector/norm(flow_vector);

    t_hat = camberline(end,:)-camberline(end-1,:);
    t_hat = t_hat/norm(t_hat);
    out = abs((acos(dot(flow_vector, t_hat)))-pi/2);
end