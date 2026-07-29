function foil = updateFoil_virtualCamberCalc(foil, problemVar, t)
theta = interp1(problemVar.t, problemVar.theta, mod(t, problemVar.T));
%psi = interp1(problemVar.t, problemVar.psi, mod(t, problemVar.T));

xp = problemVar.xp*foil.c;
% reposition points
% edges
x = foil.xc - xp;
y = foil.yc;
% blade pitch
x_ =  x*cos(theta) + y*sin(theta);
y_ = -x*sin(theta) + y*cos(theta);
foil.x_edge = x_;
foil.y_edge = y_ + problemVar.L1; % shift upwards


% recalculate other positions from new edges
foil.n_hat = cell(1,foil.N);
foil.t_hat = cell(1,foil.N);
for i=1:foil.N
    x1 = [foil.x_edge(i), foil.y_edge(i)];
    x2 = [foil.x_edge(i+1), foil.y_edge(i+1)];
    vec = x2-x1;
    foil.t_hat{i} = vec/norm(vec);
    % rotate 90deg anticlockwise
    n = [0, -1;1, 0]*foil.t_hat{i}';
    % % rotate 90deg clockwise
    % n = [0, 1;-1, 0]*foil.t_hat{i}';
    foil.n_hat{i} = n';
    % panel centre
    temp = x1 + 0.5*vec;
    foil.x(i)=temp(1);foil.y(i)=temp(2);
end
end