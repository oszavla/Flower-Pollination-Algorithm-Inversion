function L=levy(gam)
%% The function levy(gam) 
% generates Lévy-distributed steps: Uses a fast approximation (Mantegna's algorithm) 
% to generate Lévy-distributed steps without explicitly computing 
% the probability density function (PDF) of the Lévy distribution.:

global pop nvar beta sigma
    u = randn(pop, nvar) * sigma;   % Gaussian random numbers
    v = randn(pop, nvar);           % Gaussian random numbers
    step = u ./ (abs(v)).^(1/beta); % Mantegna's approximation as levy step
    L = gam * step;                 % Scale by gam = γ

end