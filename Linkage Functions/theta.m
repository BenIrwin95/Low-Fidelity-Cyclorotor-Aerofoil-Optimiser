function theta = theta(psi, phi, ProblemVars)
    %this version is for anit-clockwise rotation
    %psi is the position on circumference (radians)
    %when psi = pi/2 the maximum positive pitch as achieved
    %phi is the pitching phase angle
    Link_lengths = [ProblemVars.L1, ProblemVars.L2, ProblemVars.L3, ProblemVars.L4];
    theta = (pi/2) - alpha_1_link(psi, phi, Link_lengths) - alpha_2_link(psi, phi, Link_lengths);
end