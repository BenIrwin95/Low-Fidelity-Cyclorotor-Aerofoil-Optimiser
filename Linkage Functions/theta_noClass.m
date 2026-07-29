function theta = theta_noClass(psi, phi, Link_lengths)
    %psi is the position on circumference (radians)
    %when psi = pi/2 the maximum positive pitch as achieved
    %phi is the pitching phase angle
    theta = (pi/2) - alpha_1_link(psi, phi, Link_lengths) - alpha_2_link(psi, phi, Link_lengths);
end