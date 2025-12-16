function X=init_Pfa(pop,nvar)

% init_Pfa initializes the population of candidate solutions for the optimization algorithm (a metaheuristic inspired by Flower Pollination Algorithm/FPA).
% pop: Population size (number of candidate solutions).
% nvar: Number of parameters to optimize (e.g., 5 parameters: P for k(amplitudo coeficient), D for x (horizonal distance), h for z (the depth od magnetization), theta (effective magnetization angle), q (shape factor)).
% Output
% X: A matrix of size pop × nvar, where each row represents a candidate solution (a set of parameters).

global Xmax Xmin 
X=zeros(pop,nvar);
for i=1:nvar 
    X(:,i)=Xmin(i)+(Xmax(i)-Xmin(i))*rand(pop,1); 
end
