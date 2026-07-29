function minTheta = minTheta(Link_lengths)
    psi = fminsearch(@(x) theta_noClass(x, 0, Link_lengths), 0);
    minTheta = theta_noClass(psi, 0, Link_lengths);
end