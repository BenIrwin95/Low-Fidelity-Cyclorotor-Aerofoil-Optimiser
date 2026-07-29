function a = a_link(psi, phi,Link_Lengths)
    L1 = Link_Lengths(1);
    L2 = Link_Lengths(2);
    a2 = L2^2 + L1^2 - 2*L2*L1*cos(psi - phi + (pi/2));
    a = sqrt(a2);
end