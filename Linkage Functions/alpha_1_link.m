function alpha_1 = alpha_1_link(psi, phi, Link_Lengths)
    a = a_link(psi, phi, Link_Lengths);
    L2 = Link_Lengths(2);
    part1 = L2*sin(psi - phi + (pi/2));
    alpha_1 = asin(part1./a);
end