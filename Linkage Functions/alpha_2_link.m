function alpha_2 = alpha_2_link(psi, phi, Link_Lengths)
    L3 = Link_Lengths(3);
    L4 = Link_Lengths(4);
    a = a_link(psi, phi, Link_Lengths);

    part1 = a.^2 + L4^2 - L3^2;
    part2 = 2 * a * L4;
    alpha_2 = acos(part1./part2);
end