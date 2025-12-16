function X=fpa_move(X,Xnew,best,gam)
%% fpa_move function 
% The fpa_move function in the MATLAB code implements 
% the core movement mechanism of the Flower Pollination Algorithm (FPA), 
% combining global pollination (via Lévy flights) and 
% local pollination (via a differential evolution-like operator). 

%% Input 
% X: Previous population positions.
% Xnew: Current population positions.
% best: Best solution found so far.
% gam: Scaling factor for Lévy steps.

%% For each solution in the population:
% Global pollination: 80% (crossover < 0.8) chance to move toward best with Lévy flights.
% Local pollination: 20% chance to perturb using three random solutions.

%% Output
% Updated population X with new positions.

global pop crossover beta sigma
beta=3/2; 
% beta = 3/2: Controls the "heavy-tailed" property of the Lévy distribution, 
% enabling occasional large jumps.

% sigma: A scaling parameter derived from β to ensure the steps follow a
% Lévy distribution where gamma = Γ is the gamma function.
tmpdiv=gamma((1+beta)/2)*beta*2^((beta-1)/2);
sigma=(gamma(1+beta)*sin(pi*beta/2)/tmpdiv)^(1/beta);

%% generates Lévy-distributed steps
L=levy(gam);

%% Core of The Flower Pollination Algoritm (FPA)

for ii=1:pop
    % Global Pollination (Lévy Flights)
        if rand<crossover    % crossover = 0.8, favoring global search 80%
            X(ii,:) = Xnew(ii,:) + L(ii,:).*(Xnew(ii,:)-best);
   
    % Local Pollination (Random Combination)
        else                 % Triggered when rand >= crossover (20% chance by default).
            epsilon=rand;    % Random scaling factor between 0 and 1.
            JK=randperm(pop);% Randomly select three distinct solutions
            X(ii,:)= Xnew(JK(1),:) + epsilon*(Xnew(JK(2),:)-Xnew(JK(3),:));
        end
end 