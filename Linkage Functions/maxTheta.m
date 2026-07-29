function maxTheta = maxTheta(Link_lengths)
    psi = fminsearch(@(x) -theta_noClass(x, 0, Link_lengths), 0);
    maxTheta = theta_noClass(psi, 0, Link_lengths);
end